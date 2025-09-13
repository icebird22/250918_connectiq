import { Hono } from 'hono';
import { cors } from 'hono/cors';
import { serveStatic } from 'hono/cloudflare-workers';
import { Bindings, ImportRequest, SearchRequest } from './types';
import { MicrosoftGraphService } from './services/microsoft-graph';
import { EmailProcessor } from './services/email-processor';
import { SearchEngine } from './services/search-engine';
import { emailApiRoutes } from './api-endpoints';

const app = new Hono<{ Bindings: Bindings }>();

// In-Memory Import Progress Counter
let currentImportProgress = {
  processed: 0,
  total: 0,
  status: 'idle', // idle, importing, completed, error
  lastUpdate: new Date().toISOString()
};

// Enable CORS with permissive settings for CustomGPT
app.use('/api/*', cors({
  origin: '*', // Allow all origins including ChatGPT
  allowMethods: ['GET', 'POST', 'PUT', 'DELETE', 'OPTIONS'],
  allowHeaders: ['Content-Type', 'Authorization', 'X-Requested-With'],
  exposeHeaders: ['Content-Length', 'X-Total-Count'],
  maxAge: 86400,
  credentials: false // Important for cross-origin requests without credentials
}));

// Serve static files
app.use('/static/*', serveStatic({ root: './public' }));

// Mount email API routes
app.route('/api/emails', emailApiRoutes);

// Health check endpoint
app.get('/api/health', async (c) => {
  const { env } = c;
  
  try {
    // Test database connection
    const result = await env.DB.prepare('SELECT 1').first();
    
    return c.json({
      status: 'healthy',
      database: 'connected',
      timestamp: new Date().toISOString()
    });
  } catch (error) {
    return c.json({
      status: 'unhealthy',
      error: error.message
    }, 500);
  }
});

// Get mail folders endpoint
app.get('/api/folders', async (c) => {
  const { env } = c;
  
  try {
    // Get token from header or environment
    const token = c.req.header('Authorization')?.replace('Bearer ', '') || env.MICROSOFT_TOKEN;
    
    if (!token) {
      return c.json({ error: 'No token provided' }, 401);
    }
    
    const graphService = new MicrosoftGraphService(token);
    const folders = await graphService.getMailFolders();
    
    return c.json({ folders });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

// Import progress endpoint
app.get('/api/import-progress', (c) => {
  return c.json(currentImportProgress);
});

// Token validation endpoint
app.post('/api/auth/validate', async (c) => {
  const { env } = c;
  const { token } = await c.req.json();
  
  const graphService = new MicrosoftGraphService(token || env.MICROSOFT_TOKEN || '');
  const isValid = await graphService.validateToken();
  
  if (isValid) {
    const userInfo = await graphService.getUserInfo();
    return c.json({ valid: true, user: userInfo });
  }
  
  return c.json({ valid: false }, 401);
});

// Import emails endpoint
app.post('/api/emails/import', async (c) => {
  const { env } = c;
  const request: ImportRequest = await c.req.json();
  
  // Reset progress counter for new import
  currentImportProgress = {
    processed: 0,
    total: 0,
    status: 'importing',
    lastUpdate: new Date().toISOString()
  };
  
  try {
    // Get token from request or environment
    const token = c.req.header('Authorization')?.replace('Bearer ', '') || env.MICROSOFT_TOKEN;
    
    if (!token) {
      currentImportProgress.status = 'error';
      return c.json({ error: 'No token provided' }, 401);
    }
    
    // Initialize services
    const graphService = new MicrosoftGraphService(token);
    const processor = new EmailProcessor(env.DB);
    
    // Get folders to import from (support both single and multi-folder)
    const foldersToImport = request.folders || (request.folder ? [request.folder] : ['Inbox']);
    
    // Import emails in batches from all selected folders
    let totalImported = 0;
    let totalDuplicates = 0;
    let totalProcessed = 0;
    
    const allErrors = [];
    const startTime = Date.now();
    const maxEmailsPerFolder = Math.floor(1000 / foldersToImport.length); // Distribute limit across folders
    
    // Process each selected folder
    for (const folder of foldersToImport) {
      let folderImported = 0;
      let nextLink = null;  // Start fresh for each folder
      let hasMore = true;
      
      console.log(`Importing from folder: ${folder}`);
      
      while (hasMore && folderImported < maxEmailsPerFolder) {
        try {
          const { emails, nextLink: newNextLink } = await graphService.importEmails({
            ...request,
            folder: folder,  // Override with current folder
            limit: Math.min(50, maxEmailsPerFolder - folderImported),
            skipToken: nextLink
          });
          
          if (emails.length === 0) {
            hasMore = false;
            break;
          }
          
          // Save emails to database
          const { saved, duplicates } = await processor.saveEmails(emails);
          
          totalImported += saved;
          totalDuplicates += duplicates;
          folderImported += saved;
          totalProcessed += saved + duplicates;
          nextLink = newNextLink;
          
          // Update progress counter
          currentImportProgress.processed = totalProcessed;
          currentImportProgress.total = currentImportProgress.processed;
          currentImportProgress.lastUpdate = new Date().toISOString();
          
          if (!nextLink) {
            hasMore = false;
          }
          
        } catch (error) {
          console.error(`Batch import error in folder ${folder}:`, error);
          allErrors.push(`${folder}: ${error.message}`);
          hasMore = false; // Stop this folder on error, but continue with others
        }
      }
    }
    
    const duration = Date.now() - startTime;
    
    // Try to update final progress status in DB (ignore if table doesn't exist)
    try {
      await env.DB.prepare(`
        UPDATE import_progress 
        SET status = 'completed', 
            processed = ?, 
            imported = ?, 
            duplicates = ?,
            completed_at = datetime('now')
        WHERE id = (SELECT MAX(id) FROM import_progress)
      `).bind(totalProcessed, totalImported, totalDuplicates).run();
    } catch (e) {
      console.log('Import progress table not available');
    }
    
    // Try to save import history (ignore if table doesn't exist)
    try {
      await env.DB.prepare(`
        INSERT INTO import_history (import_type, folder, status, imported_emails, duplicates, errors, completed_at, error_log)
        VALUES ('on-demand', ?, ?, ?, ?, ?, CURRENT_TIMESTAMP, ?)
      `).bind(
        foldersToImport.join(', '),
        allErrors.length > 0 ? 'completed_with_errors' : 'completed',
        totalImported,
        totalDuplicates,
        allErrors.length,
        JSON.stringify(allErrors)
      ).run();
    } catch (e) {
      // Ignore if import_history table doesn't exist
      console.log('Import history table not available');
    }
    
    // Mark import as completed
    currentImportProgress.status = 'completed';
    currentImportProgress.lastUpdate = new Date().toISOString();
    
    return c.json({
      status: 'completed',
      imported: totalImported,
      duplicates: totalDuplicates,
      processed: totalProcessed,
      errors: allErrors.length,
      errorMessages: allErrors,
      folders: foldersToImport,
      duration: `${duration}ms`
    });
    
  } catch (error) {
    console.error('Import error:', error);
    currentImportProgress.status = 'error';
    currentImportProgress.lastUpdate = new Date().toISOString();
    return c.json({ error: error.message }, 500);
  }
});

// Search emails endpoint
app.post('/api/emails/search', async (c) => {
  const { env } = c;
  const request: SearchRequest = await c.req.json();
  
  try {
    const searchEngine = new SearchEngine(env.DB);
    const results = await searchEngine.search(request);
    
    return c.json(results);
  } catch (error) {
    console.error('Search error:', error);
    return c.json({ error: error.message }, 500);
  }
});

// Natural language query endpoint
app.post('/api/emails/query', async (c) => {
  const { env } = c;
  const { query } = await c.req.json();
  
  try {
    const searchEngine = new SearchEngine(env.DB);
    
    // Parse natural language query
    const searchRequest = await searchEngine.parseNaturalQuery(query);
    
    // Execute search
    const results = await searchEngine.search(searchRequest);
    
    return c.json({
      query,
      parsedRequest: searchRequest,
      results
    });
  } catch (error) {
    console.error('Query error:', error);
    return c.json({ error: error.message }, 500);
  }
});

// Direct stats endpoint for CustomGPT (no auth required)
app.get('/api/stats', async (c) => {
  const { env } = c;
  
  try {
    // Get total email count
    const totalResult = await env.DB.prepare('SELECT COUNT(*) as total FROM emails').first();
    
    // Get basic statistics
    const stats = await env.DB.prepare(`
      SELECT 
        COUNT(*) as total_emails,
        SUM(CASE WHEN is_read = 0 THEN 1 ELSE 0 END) as unread_emails,
        SUM(CASE WHEN has_attachments = 1 THEN 1 ELSE 0 END) as emails_with_attachments,
        SUM(CASE WHEN importance = 'high' THEN 1 ELSE 0 END) as high_importance,
        COUNT(DISTINCT from_email) as unique_senders,
        COUNT(DISTINCT folder) as folder_count
      FROM emails
    `).first();
    
    // Get top senders
    const topSenders = await env.DB.prepare(`
      SELECT 
        from_email as email,
        from_name as name,
        COUNT(*) as count
      FROM emails
      GROUP BY from_email, from_name
      ORDER BY count DESC
      LIMIT 5
    `).all();
    
    // Get emails by folder
    const byFolder = await env.DB.prepare(`
      SELECT 
        folder,
        COUNT(*) as count
      FROM emails
      GROUP BY folder
      ORDER BY count DESC
    `).all();
    
    return c.json({
      total_emails: stats?.total_emails || 0,
      unread_emails: stats?.unread_emails || 0,
      emails_with_attachments: stats?.emails_with_attachments || 0,
      high_importance: stats?.high_importance || 0,
      unique_senders: stats?.unique_senders || 0,
      folder_count: stats?.folder_count || 0,
      top_senders: topSenders?.results || [],
      by_folder: byFolder?.results || [],
      last_updated: new Date().toISOString()
    });
  } catch (error) {
    console.error('Stats error:', error);
    return c.json({ error: error.message }, 500);
  }
});

// Get analytics endpoint
app.get('/api/analytics', async (c) => {
  const { env } = c;
  
  try {
    const processor = new EmailProcessor(env.DB);
    const analytics = await processor.getAnalytics();
    
    return c.json(analytics);
  } catch (error) {
    console.error('Analytics error:', error);
    return c.json({ error: error.message }, 500);
  }
});

// Get import history
app.get('/api/imports', async (c) => {
  const { env } = c;
  
  try {
    const imports = await env.DB.prepare(`
      SELECT * FROM import_history
      ORDER BY started_at DESC
      LIMIT 10
    `).all();
    
    return c.json(imports.results || []);
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

// Dashboard HTML
app.get('/', (c) => {
  return c.html(`
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ConnectIQ Email Analytics Platform</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.4.0/css/all.min.css" rel="stylesheet">
</head>
<body class="bg-gray-50">
    <div class="min-h-screen">
        <!-- Header -->
        <header class="bg-white shadow-sm border-b">
            <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4">
                <div class="flex items-center justify-between">
                    <div class="flex items-center">
                        <i class="fas fa-envelope-open-text text-blue-600 text-2xl mr-3"></i>
                        <h1 class="text-2xl font-bold text-gray-900">ConnectIQ Email Platform</h1>
                    </div>
                    <div class="flex items-center space-x-4">
                        <span id="statusBadge" class="px-3 py-1 rounded-full text-sm font-medium bg-gray-100 text-gray-700">
                            <i class="fas fa-circle text-gray-400 mr-1"></i> Not Connected
                        </span>
                    </div>
                </div>
            </div>
        </header>

        <!-- Main Content -->
        <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
            <!-- Token Configuration -->
            <div class="bg-white rounded-lg shadow p-6 mb-6">
                <h2 class="text-lg font-semibold mb-4">
                    <i class="fas fa-key text-blue-600 mr-2"></i>
                    Microsoft Graph API Configuration
                </h2>
                <div class="flex gap-4">
                    <input type="password" id="tokenInput" placeholder="Enter Microsoft Graph API Token..." 
                           class="flex-1 px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                    <button onclick="validateToken()" class="px-6 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition">
                        <i class="fas fa-check mr-2"></i>Validate Token
                    </button>
                </div>
                <div id="userInfo" class="mt-4 hidden">
                    <div class="bg-green-50 border border-green-200 rounded-lg p-3">
                        <p class="text-green-800"><i class="fas fa-user-check mr-2"></i><span id="userName"></span></p>
                    </div>
                </div>
            </div>

            <!-- Import Controls -->
            <div class="bg-white rounded-lg shadow p-6 mb-6">
                <h2 class="text-lg font-semibold mb-4">
                    <i class="fas fa-download text-blue-600 mr-2"></i>
                    Email Import
                </h2>
                <div class="space-y-4">
                    <!-- Folder Selection -->
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-folder-open mr-1"></i>Select Folders
                        </label>
                        <div class="border rounded-lg p-3 bg-gray-50">
                            <!-- Action Buttons -->
                            <div class="flex gap-2 mb-3">
                                <button onclick="selectAllFolders()" type="button"
                                        class="px-3 py-1 text-sm bg-blue-100 text-blue-700 rounded hover:bg-blue-200 transition">
                                    <i class="fas fa-check-square mr-1"></i>Select All
                                </button>
                                <button onclick="deselectAllFolders()" type="button"
                                        class="px-3 py-1 text-sm bg-gray-100 text-gray-700 rounded hover:bg-gray-200 transition">
                                    <i class="fas fa-square mr-1"></i>Deselect All
                                </button>
                            </div>
                            <!-- Checkbox List -->
                            <div id="folderCheckboxes" class="space-y-2">
                                <label class="flex items-center hover:bg-white p-2 rounded cursor-pointer">
                                    <input type="checkbox" name="folders" value="Inbox" checked
                                           class="mr-3 h-4 w-4 text-blue-600 rounded focus:ring-blue-500">
                                    <span class="flex-1">
                                        <i class="fas fa-inbox text-blue-500 mr-2"></i>Inbox
                                    </span>
                                    <span class="text-xs text-gray-500">(Primary)</span>
                                </label>
                                <label class="flex items-center hover:bg-white p-2 rounded cursor-pointer">
                                    <input type="checkbox" name="folders" value="Archive" checked
                                           class="mr-3 h-4 w-4 text-blue-600 rounded focus:ring-blue-500">
                                    <span class="flex-1">
                                        <i class="fas fa-archive text-green-500 mr-2"></i>Archive
                                    </span>
                                    <span class="text-xs text-gray-500">(Archived)</span>
                                </label>
                                <label class="flex items-center hover:bg-white p-2 rounded cursor-pointer">
                                    <input type="checkbox" name="folders" value="SentItems"
                                           class="mr-3 h-4 w-4 text-blue-600 rounded focus:ring-blue-500">
                                    <span class="flex-1">
                                        <i class="fas fa-paper-plane text-purple-500 mr-2"></i>Sent Items
                                    </span>
                                    <span class="text-xs text-gray-500">(Sent)</span>
                                </label>
                                <label class="flex items-center hover:bg-white p-2 rounded cursor-pointer">
                                    <input type="checkbox" name="folders" value="Drafts"
                                           class="mr-3 h-4 w-4 text-blue-600 rounded focus:ring-blue-500">
                                    <span class="flex-1">
                                        <i class="fas fa-file-alt text-orange-500 mr-2"></i>Drafts
                                    </span>
                                    <span class="text-xs text-gray-500">(Draft)</span>
                                </label>
                                <label class="flex items-center hover:bg-white p-2 rounded cursor-pointer">
                                    <input type="checkbox" name="folders" value="DeletedItems"
                                           class="mr-3 h-4 w-4 text-blue-600 rounded focus:ring-blue-500">
                                    <span class="flex-1">
                                        <i class="fas fa-trash text-red-500 mr-2"></i>Deleted Items
                                    </span>
                                    <span class="text-xs text-gray-500">(Trash)</span>
                                </label>
                                <label class="flex items-center hover:bg-white p-2 rounded cursor-pointer">
                                    <input type="checkbox" name="folders" value="JunkEmail"
                                           class="mr-3 h-4 w-4 text-blue-600 rounded focus:ring-blue-500">
                                    <span class="flex-1">
                                        <i class="fas fa-ban text-gray-500 mr-2"></i>Junk Email
                                    </span>
                                    <span class="text-xs text-gray-500">(Spam)</span>
                                </label>
                            </div>
                            <div class="mt-3 text-xs text-gray-600 italic">
                                <i class="fas fa-info-circle mr-1"></i>
                                Select at least one folder for import
                            </div>
                        </div>
                    </div>
                    
                    <!-- Date Range Filter -->
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-2">From Date</label>
                            <input type="date" id="fromDate" 
                                   class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                        </div>
                        <div>
                            <label class="block text-sm font-medium text-gray-700 mb-2">To Date</label>
                            <input type="date" id="toDate" 
                                   class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                        </div>
                    </div>
                    
                    <!-- Import Button -->
                    <button onclick="importEmails()" id="importBtn" disabled
                            class="w-full px-6 py-3 bg-green-600 text-white rounded-lg hover:bg-green-700 transition disabled:bg-gray-400 font-semibold">
                        <i class="fas fa-cloud-download-alt mr-2"></i>Import Emails
                    </button>
                </div>
                <div id="importProgress" class="mt-4 hidden">
                    <div class="bg-blue-50 border border-blue-200 rounded-lg p-3">
                        <div class="flex items-center">
                            <div class="animate-spin rounded-full h-5 w-5 border-b-2 border-blue-600 mr-3"></div>
                            <span class="text-blue-800">Importing emails...</span>
                        </div>
                    </div>
                </div>
                <div id="importResult" class="mt-4 hidden"></div>
            </div>

            <!-- Search Interface -->
            <div class="bg-white rounded-lg shadow p-6 mb-6">
                <h2 class="text-lg font-semibold mb-4">
                    <i class="fas fa-search text-blue-600 mr-2"></i>
                    Natural Language Search
                </h2>
                <div class="flex gap-4">
                    <input type="text" id="searchInput" placeholder="e.g., 'Leads der letzten 3 Monate von Dieter'" 
                           class="flex-1 px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                    <button onclick="searchEmails()" class="px-6 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition">
                        <i class="fas fa-search mr-2"></i>Search
                    </button>
                </div>
                <div id="searchResults" class="mt-4"></div>
            </div>

            <!-- Analytics Dashboard -->
            <div class="bg-white rounded-lg shadow p-6">
                <h2 class="text-lg font-semibold mb-4">
                    <i class="fas fa-chart-bar text-blue-600 mr-2"></i>
                    Email Analytics
                </h2>
                <div id="analyticsContent" class="grid grid-cols-1 md:grid-cols-3 gap-4">
                    <div class="bg-gray-50 rounded-lg p-4">
                        <div class="text-gray-600 text-sm">Total Emails</div>
                        <div class="text-2xl font-bold text-gray-900">-</div>
                    </div>
                    <div class="bg-gray-50 rounded-lg p-4">
                        <div class="text-gray-600 text-sm">Unique Contacts</div>
                        <div class="text-2xl font-bold text-gray-900">-</div>
                    </div>
                    <div class="bg-gray-50 rounded-lg p-4">
                        <div class="text-gray-600 text-sm">Response Required</div>
                        <div class="text-2xl font-bold text-gray-900">-</div>
                    </div>
                </div>
            </div>
        </main>
    </div>

    <script src="/static/app.js"></script>
</body>
</html>
  `);
});

export default app;