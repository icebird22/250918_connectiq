#!/usr/bin/env node

// Test script to demonstrate the import counter functionality
const http = require('http');

// Configuration
const API_BASE = 'http://localhost:3000';
const POLL_INTERVAL = 1000; // 1 second

// Colors for console output
const colors = {
    reset: '\x1b[0m',
    green: '\x1b[32m',
    blue: '\x1b[34m',
    yellow: '\x1b[33m',
    red: '\x1b[31m',
    cyan: '\x1b[36m'
};

function log(message, color = 'reset') {
    console.log(`${colors[color]}${message}${colors.reset}`);
}

// Function to make HTTP requests
function makeRequest(path, method = 'GET', data = null) {
    return new Promise((resolve, reject) => {
        const url = new URL(API_BASE + path);
        const options = {
            hostname: url.hostname,
            port: url.port,
            path: url.pathname + url.search,
            method: method,
            headers: {
                'Content-Type': 'application/json'
            }
        };

        const req = http.request(options, (res) => {
            let body = '';
            res.on('data', chunk => body += chunk);
            res.on('end', () => {
                try {
                    resolve({
                        status: res.statusCode,
                        data: JSON.parse(body)
                    });
                } catch (e) {
                    resolve({
                        status: res.statusCode,
                        data: body
                    });
                }
            });
        });

        req.on('error', reject);
        
        if (data) {
            req.write(JSON.stringify(data));
        }
        
        req.end();
    });
}

// Poll for import progress
async function pollProgress() {
    log('\n📊 Starting progress monitoring...', 'cyan');
    log('=' .repeat(50), 'cyan');
    
    let lastCount = 0;
    let pollCount = 0;
    const maxPolls = 30; // Poll for max 30 seconds
    
    const interval = setInterval(async () => {
        try {
            const response = await makeRequest('/api/import-progress');
            
            if (response.status === 200) {
                const data = response.data;
                
                // Only log if count changed or status changed
                if (data.processed !== lastCount || pollCount === 0) {
                    const timestamp = new Date().toLocaleTimeString();
                    const statusIcon = {
                        'idle': '⏸️',
                        'importing': '🔄',
                        'completed': '✅',
                        'error': '❌'
                    }[data.status] || '❓';
                    
                    log(`[${timestamp}] ${statusIcon} Status: ${data.status} | Emails processed: ${data.processed}`, 
                        data.status === 'importing' ? 'yellow' : 
                        data.status === 'completed' ? 'green' : 
                        data.status === 'error' ? 'red' : 'blue'
                    );
                    
                    lastCount = data.processed;
                }
                
                // Stop polling if completed or error
                if (data.status === 'completed' || data.status === 'error') {
                    clearInterval(interval);
                    log('=' .repeat(50), 'cyan');
                    log('Progress monitoring stopped.', 'cyan');
                    
                    if (data.status === 'completed') {
                        log(`\n🎉 Import completed successfully! Total emails processed: ${data.processed}`, 'green');
                    } else {
                        log(`\n❌ Import failed with error status.`, 'red');
                    }
                }
            }
        } catch (error) {
            log(`Error polling progress: ${error.message}`, 'red');
        }
        
        pollCount++;
        
        // Stop after max polls
        if (pollCount >= maxPolls) {
            clearInterval(interval);
            log('=' .repeat(50), 'cyan');
            log('Progress monitoring timed out after 30 seconds.', 'yellow');
        }
    }, POLL_INTERVAL);
}

// Test the counter without actual import
async function simulateImport() {
    log('\n🧪 Testing import counter (simulated)...', 'blue');
    
    // Check initial state
    const initial = await makeRequest('/api/import-progress');
    log(`Initial state: ${JSON.stringify(initial.data)}`, 'blue');
    
    // Note: In a real scenario, we would trigger an actual import here
    // For testing, we're just monitoring the counter
    
    // Start polling
    await pollProgress();
}

// Main test function
async function main() {
    log('\n🚀 ConnectIQ Import Counter Test', 'green');
    log('=' .repeat(50), 'green');
    
    try {
        // Test 1: Check if progress endpoint is available
        log('\nTest 1: Checking progress endpoint...', 'blue');
        const response = await makeRequest('/api/import-progress');
        
        if (response.status === 200) {
            log('✅ Progress endpoint is working!', 'green');
            log(`Current state: ${JSON.stringify(response.data, null, 2)}`, 'cyan');
        } else {
            log('❌ Progress endpoint returned error', 'red');
            return;
        }
        
        // Test 2: Monitor progress (simulated)
        log('\nTest 2: Progress monitoring...', 'blue');
        log('To see the counter in action, trigger an email import from the UI', 'yellow');
        log('The counter will update in real-time below:', 'yellow');
        
        await pollProgress();
        
    } catch (error) {
        log(`\n❌ Test failed: ${error.message}`, 'red');
        console.error(error);
    }
}

// Run the test
main();