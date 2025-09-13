import { Hono } from 'hono';
import { cors } from 'hono/cors';
import { serveStatic } from 'hono/cloudflare-workers';
import { Bindings, ImportRequest, SearchRequest } from './types';
import { MicrosoftGraphService } from './services/microsoft-graph';
import { EmailProcessor } from './services/email-processor';
import { SearchEngine } from './services/search-engine';

const app = new Hono<{ Bindings: Bindings }>();

// Enable CORS
app.use('/api/*', cors());

// Serve static files
app.use('/static/*', serveStatic({ root: './public' }));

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
  
  try {
    // Get token from request or environment
    const token = c.req.header('Authorization')?.replace('Bearer ', '') || env.MICROSOFT_TOKEN;
    
    if (!token) {
      return c.json({ error: 'No token provided' }, 401);
    }
    
    // Initialize services
    const graphService = new MicrosoftGraphService(token);
    const processor = new EmailProcessor(env.DB);
    
    // Import emails in batches
    let totalImported = 0;
    let totalDuplicates = 0;
    let nextLink = request.skipToken;
    let hasMore = true;
    
    const allErrors = [];
    const startTime = Date.now();
    const maxEmails = 1000; // Maximum emails to import in one operation
    
    while (hasMore && totalImported < maxEmails) {
      try {
        const { emails, nextLink: newNextLink } = await graphService.importEmails({
          ...request,
          limit: Math.min(50, maxEmails - totalImported),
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
        nextLink = newNextLink;
        
        if (!nextLink) {
          hasMore = false;
        }
        
      } catch (error) {
        console.error('Batch import error:', error);
        allErrors.push(error.message);
        hasMore = false; // Stop on error
      }
    }
    
    const duration = Date.now() - startTime;
    
    // Update final progress status
    await env.DB.prepare(`
      UPDATE import_progress 
      SET status = 'completed', 
          processed = ?, 
          imported = ?, 
          duplicates = ?,
          completed_at = datetime('now')
      WHERE id = ?
    `).bind(totalProcessed, totalImported, totalDuplicates, progressId).run();
    
    // Try to save import history (ignore if table doesn't exist)
    try {
      await env.DB.prepare(`
        INSERT INTO import_history (import_type, folder, status, imported_emails, duplicates, errors, completed_at, error_log)
        VALUES ('on-demand', ?, ?, ?, ?, ?, CURRENT_TIMESTAMP, ?)
      `).bind(
        request.folder || 'Inbox',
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
    
    return c.json({
      status: 'completed',
      imported: totalImported,
      duplicates: totalDuplicates,
      processed: totalProcessed,
      errors: allErrors.length,
      errorMessages: allErrors,
      nextLink,
      hasMore,
      duration: `${duration}ms`
    });
    
  } catch (error) {
    console.error('Import error:', error);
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
                        <label class="block text-sm font-medium text-gray-700 mb-2">Select Folder</label>
                        <select id="folderSelect" class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500">
                            <option value="">Loading folders...</option>
                        </select>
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