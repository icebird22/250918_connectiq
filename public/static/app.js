// ConnectIQ Dashboard JavaScript
let currentToken = null;
let userEmail = null;
let progressInterval = null;

// Check for token in localStorage on load
window.addEventListener('DOMContentLoaded', () => {
    const savedToken = localStorage.getItem('microsoft_token');
    if (savedToken) {
        document.getElementById('tokenInput').value = savedToken;
        validateToken();
    }
    
    // Set default date range (last 7 days)
    const today = new Date();
    const lastWeek = new Date();
    lastWeek.setDate(today.getDate() - 7);
    
    document.getElementById('toDate').value = today.toISOString().split('T')[0];
    document.getElementById('fromDate').value = lastWeek.toISOString().split('T')[0];
    
    // Load analytics on startup
    loadAnalytics();
});

async function validateToken() {
    const tokenInput = document.getElementById('tokenInput');
    const token = tokenInput.value.trim();
    
    if (!token) {
        alert('Please enter a token');
        return;
    }
    
    try {
        const response = await fetch('/api/auth/validate', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ token })
        });
        
        const data = await response.json();
        
        if (data.valid) {
            currentToken = token;
            userEmail = data.user.mail;
            localStorage.setItem('microsoft_token', token);
            
            // Update UI
            document.getElementById('statusBadge').innerHTML = 
                '<i class="fas fa-circle text-green-500 mr-1"></i> Connected';
            document.getElementById('statusBadge').className = 
                'px-3 py-1 rounded-full text-sm font-medium bg-green-100 text-green-800';
            
            document.getElementById('userName').textContent = 
                `${data.user.displayName} (${data.user.mail})`;
            document.getElementById('userInfo').classList.remove('hidden');
            
            document.getElementById('importBtn').disabled = false;
            
            // Load mail folders
            loadMailFolders();
            
            showMessage('Token validated successfully!', 'success');
        } else {
            showMessage('Invalid token', 'error');
        }
    } catch (error) {
        showMessage('Error validating token: ' + error.message, 'error');
    }
}

async function loadMailFolders() {
    if (!currentToken) {
        return;
    }
    
    const folderSelect = document.getElementById('folderSelect');
    folderSelect.innerHTML = '<option value="">Loading folders...</option>';
    
    try {
        const response = await fetch('/api/folders', {
            headers: {
                'Authorization': `Bearer ${currentToken}`
            }
        });
        
        if (response.ok) {
            const data = await response.json();
            
            folderSelect.innerHTML = '';
            
            // Add folders to dropdown
            data.folders.value.forEach(folder => {
                const option = document.createElement('option');
                option.value = folder.id;
                option.textContent = folder.displayName;
                
                // Select Inbox by default
                if (folder.displayName === 'Inbox') {
                    option.selected = true;
                }
                
                folderSelect.appendChild(option);
            });
        } else {
            folderSelect.innerHTML = '<option value="Inbox">Inbox</option>';
            console.error('Failed to load folders');
        }
    } catch (error) {
        console.error('Error loading folders:', error);
        folderSelect.innerHTML = '<option value="Inbox">Inbox</option>';
    }
}

async function importEmails() {
    if (!currentToken) {
        alert('Please validate your token first');
        return;
    }
    
    const folder = document.getElementById('folderSelect').value;
    const fromDate = document.getElementById('fromDate').value;
    const toDate = document.getElementById('toDate').value;
    
    if (!folder) {
        alert('Please select a folder');
        return;
    }
    
    // Validate date range
    if (fromDate && toDate && new Date(fromDate) > new Date(toDate)) {
        alert('From date must be before or equal to To date');
        return;
    }
    
    // Clear any existing progress interval
    if (progressInterval) {
        clearInterval(progressInterval);
    }
    
    document.getElementById('importProgress').classList.remove('hidden');
    document.getElementById('importResult').classList.add('hidden');
    document.getElementById('importBtn').disabled = true;
    
    // Start progress tracking
    let processedCount = 0;
    updateImportProgress(0);
    
    // Poll for progress updates every 500ms
    progressInterval = setInterval(async () => {
        try {
            const response = await fetch('/api/import-progress');
            if (response.ok) {
                const data = await response.json();
                updateImportProgress(data.processed || 0);
                
                // Stop polling if import is completed or errored
                if (data.status === 'completed' || data.status === 'error') {
                    clearInterval(progressInterval);
                    progressInterval = null;
                }
            }
        } catch (error) {
            console.error('Error fetching progress:', error);
        }
    }, 500);
    
    try {
        const response = await fetch('/api/emails/import', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
                'Authorization': `Bearer ${currentToken}`
            },
            body: JSON.stringify({ 
                folder, 
                startDate: fromDate ? new Date(fromDate).toISOString() : undefined,
                endDate: toDate ? new Date(toDate + 'T23:59:59').toISOString() : undefined
            })
        });
        
        const data = await response.json();
        
        if (response.ok) {
            // Update final progress count
            updateImportProgress(data.processed || data.imported || 0);
            
            const resultHtml = `
                <div class="bg-green-50 border border-green-200 rounded-lg p-4">
                    <h3 class="font-semibold text-green-800 mb-2">Import Completed!</h3>
                    <div class="grid grid-cols-2 gap-2 text-sm">
                        <div><span class="text-gray-600">Total Processed:</span> <span class="font-bold">${data.processed || 0}</span></div>
                        <div><span class="text-gray-600">New Emails:</span> <span class="font-bold">${data.imported}</span></div>
                        <div><span class="text-gray-600">Duplicates:</span> <span class="font-bold">${data.duplicates}</span></div>
                        <div><span class="text-gray-600">Errors:</span> <span class="font-bold">${data.errors}</span></div>
                    </div>
                </div>
            `;
            document.getElementById('importResult').innerHTML = resultHtml;
            document.getElementById('importResult').classList.remove('hidden');
            
            // Reload analytics
            loadAnalytics();
        } else {
            throw new Error(data.error || 'Import failed');
        }
    } catch (error) {
        showMessage('Import error: ' + error.message, 'error');
    } finally {
        // Clear progress interval if still running
        if (progressInterval) {
            clearInterval(progressInterval);
            progressInterval = null;
        }
        
        document.getElementById('importProgress').classList.add('hidden');
        document.getElementById('importBtn').disabled = false;
    }
}

function updateImportProgress(count) {
    const progressDiv = document.getElementById('importProgress');
    if (progressDiv) {
        const progressHtml = `
            <div class="bg-blue-50 border border-blue-200 rounded-lg p-3">
                <div class="flex items-center">
                    <div class="animate-spin rounded-full h-5 w-5 border-b-2 border-blue-600 mr-3"></div>
                    <span class="text-blue-800">Importing emails... (${count} processed)</span>
                </div>
            </div>
        `;
        progressDiv.innerHTML = progressHtml;
    }
}

async function searchEmails() {
    const query = document.getElementById('searchInput').value.trim();
    
    if (!query) {
        alert('Please enter a search query');
        return;
    }
    
    try {
        const response = await fetch('/api/emails/query', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ query })
        });
        
        const data = await response.json();
        
        if (response.ok) {
            displaySearchResults(data.results);
        } else {
            throw new Error(data.error || 'Search failed');
        }
    } catch (error) {
        showMessage('Search error: ' + error.message, 'error');
    }
}

function displaySearchResults(results) {
    const container = document.getElementById('searchResults');
    
    if (!results.emails || results.emails.length === 0) {
        container.innerHTML = `
            <div class="bg-yellow-50 border border-yellow-200 rounded-lg p-4">
                <p class="text-yellow-800">No emails found matching your query.</p>
            </div>
        `;
        return;
    }
    
    let html = `
        <div class="border rounded-lg overflow-hidden">
            <div class="bg-gray-50 px-4 py-2 border-b">
                <span class="text-sm text-gray-600">Found ${results.total} emails (showing ${results.emails.length})</span>
            </div>
            <div class="divide-y">
    `;
    
    results.emails.forEach(email => {
        const date = new Date(email.received_datetime).toLocaleDateString();
        const importance = email.importance === 'High' ? 
            '<span class="text-red-600"><i class="fas fa-exclamation-circle"></i></span>' : '';
        const attachments = email.has_attachments ? 
            '<i class="fas fa-paperclip text-gray-400"></i>' : '';
        const responseRequired = email.requires_response ? 
            '<span class="text-orange-600"><i class="fas fa-reply"></i></span>' : '';
        
        html += `
            <div class="p-4 hover:bg-gray-50">
                <div class="flex items-start justify-between">
                    <div class="flex-1">
                        <div class="flex items-center gap-2 mb-1">
                            ${importance}
                            <span class="font-semibold text-gray-900">${escapeHtml(email.from_name || email.from_email)}</span>
                            ${attachments}
                            ${responseRequired}
                            ${email.lead_status ? `<span class="px-2 py-1 text-xs bg-blue-100 text-blue-800 rounded">${email.lead_status}</span>` : ''}
                        </div>
                        <div class="text-gray-900 mb-1">${escapeHtml(email.subject)}</div>
                        <div class="text-sm text-gray-600">${escapeHtml(email.body_preview)}</div>
                    </div>
                    <div class="text-sm text-gray-500 ml-4">${date}</div>
                </div>
            </div>
        `;
    });
    
    html += `
            </div>
        </div>
    `;
    
    container.innerHTML = html;
}

async function loadAnalytics() {
    try {
        const response = await fetch('/api/analytics');
        const data = await response.json();
        
        if (response.ok) {
            const container = document.getElementById('analyticsContent');
            
            container.innerHTML = `
                <div class="bg-blue-50 rounded-lg p-4">
                    <div class="text-gray-600 text-sm">Total Emails</div>
                    <div class="text-2xl font-bold text-blue-900">${data.totalEmails.toLocaleString()}</div>
                </div>
                <div class="bg-green-50 rounded-lg p-4">
                    <div class="text-gray-600 text-sm">Unique Contacts</div>
                    <div class="text-2xl font-bold text-green-900">${data.uniqueContacts.toLocaleString()}</div>
                </div>
                <div class="bg-orange-50 rounded-lg p-4">
                    <div class="text-gray-600 text-sm">Response Required</div>
                    <div class="text-2xl font-bold text-orange-900">${data.responseRequired.toLocaleString()}</div>
                </div>
            `;
            
            // Add top senders if available
            if (data.topSenders && data.topSenders.length > 0) {
                let sendersHtml = '<div class="col-span-3 mt-4"><h3 class="font-semibold mb-2">Top Senders</h3><div class="grid grid-cols-2 gap-2">';
                data.topSenders.slice(0, 6).forEach(sender => {
                    sendersHtml += `
                        <div class="bg-gray-50 rounded p-2">
                            <span class="text-sm text-gray-600">${escapeHtml(sender.name || sender.email)}</span>
                            <span class="text-sm font-bold ml-2">${sender.count}</span>
                        </div>
                    `;
                });
                sendersHtml += '</div></div>';
                container.innerHTML += sendersHtml;
            }
        }
    } catch (error) {
        console.error('Error loading analytics:', error);
    }
}

function showMessage(message, type) {
    const color = type === 'success' ? 'green' : type === 'error' ? 'red' : 'blue';
    const html = `
        <div class="fixed top-4 right-4 bg-${color}-100 border border-${color}-400 text-${color}-700 px-4 py-3 rounded z-50" role="alert">
            <span>${message}</span>
        </div>
    `;
    
    const div = document.createElement('div');
    div.innerHTML = html;
    document.body.appendChild(div.firstElementChild);
    
    setTimeout(() => {
        document.body.removeChild(document.body.lastElementChild);
    }, 3000);
}

function escapeHtml(text) {
    const div = document.createElement('div');
    div.textContent = text || '';
    return div.innerHTML;
}