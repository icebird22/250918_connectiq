// Direct Email Import Script for Microsoft Graph
const https = require('https');
const fs = require('fs');
const path = require('path');

// Read token from .dev.vars
const envContent = fs.readFileSync('.dev.vars', 'utf-8');
const tokenMatch = envContent.match(/MICROSOFT_TOKEN=(.*?)(\r?\n|$)/);
const TOKEN = tokenMatch ? tokenMatch[1] : null;

if (!TOKEN) {
    console.error('❌ No token found in .dev.vars');
    process.exit(1);
}

// Parse token to check validity
try {
    const payload = JSON.parse(Buffer.from(TOKEN.split('.')[1], 'base64').toString());
    const expiry = new Date(payload.exp * 1000);
    const now = new Date();
    
    console.log('Token Info:');
    console.log('- User:', payload.name);
    console.log('- Email:', payload.upn);
    console.log('- Expiry:', expiry.toISOString());
    console.log('- Valid:', expiry > now ? '✅ YES' : '❌ NO');
    
    if (expiry <= now) {
        console.error('❌ Token has expired! Please get a new one.');
        process.exit(1);
    }
} catch (e) {
    console.error('❌ Invalid token format:', e.message);
    process.exit(1);
}

// Function to make Graph API request
function makeGraphRequest(path, callback) {
    const options = {
        hostname: 'graph.microsoft.com',
        path: `/v1.0${path}`,
        method: 'GET',
        headers: {
            'Authorization': `Bearer ${TOKEN}`,
            'Content-Type': 'application/json'
        }
    };

    const req = https.request(options, (res) => {
        let data = '';
        res.on('data', chunk => data += chunk);
        res.on('end', () => {
            try {
                callback(null, res.statusCode, JSON.parse(data));
            } catch (e) {
                callback(e, res.statusCode, data);
            }
        });
    });

    req.on('error', callback);
    req.end();
}

// Test the token first
console.log('\n📧 Testing Microsoft Graph API access...');
makeGraphRequest('/me', (err, status, data) => {
    if (err || status !== 200) {
        console.error('❌ API test failed:', err || data);
        console.error('\n🔑 Please follow these steps:');
        console.error('1. Go to https://developer.microsoft.com/en-us/graph/graph-explorer');
        console.error('2. Sign in with your Microsoft account');
        console.error('3. Click on "Access token" tab');
        console.error('4. Copy the ENTIRE token (it\'s very long!)');
        console.error('5. Make sure you have Mail.Read permission');
        process.exit(1);
    }

    console.log('✅ API access confirmed for:', data.userPrincipalName);
    console.log('\n📥 Fetching emails...');
    
    // Fetch emails with extended properties (URL encoded)
    const emailQuery = '/me/messages?' + new URLSearchParams({
        '$top': '100',
        '$select': 'id,conversationId,subject,bodyPreview,body,from,toRecipients,ccRecipients,bccRecipients,receivedDateTime,sentDateTime,hasAttachments,importance,isRead,isDraft,categories,parentFolderId',
        '$orderby': 'receivedDateTime desc'
    }).toString();
    
    makeGraphRequest(emailQuery, (err, status, emailData) => {
        if (err || status !== 200) {
            console.error('❌ Failed to fetch emails:', err || emailData);
            process.exit(1);
        }

        const emails = emailData.value || [];
        console.log(`✅ Fetched ${emails.length} emails`);

        if (emails.length === 0) {
            console.log('⚠️ No emails found. The mailbox might be empty or permissions might be insufficient.');
            process.exit(0);
        }

        // Generate SQL for import
        console.log('\n💾 Generating SQL import file...');
        
        const sqlStatements = [];
        
        emails.forEach((email, index) => {
            const fromEmail = email.from?.emailAddress?.address || '';
            const fromName = email.from?.emailAddress?.name || '';
            const toRecipients = (email.toRecipients || [])
                .map(r => `${r.emailAddress.name || ''} <${r.emailAddress.address}>`)
                .join(', ');
            const ccRecipients = (email.ccRecipients || [])
                .map(r => `${r.emailAddress.name || ''} <${r.emailAddress.address}>`)
                .join(', ');
            
            const bodyContent = email.body?.content || '';
            const bodyType = email.body?.contentType || 'text';
            
            // Escape single quotes for SQL
            const escape = (str) => (str || '').replace(/'/g, "''");
            
            const sql = `INSERT OR IGNORE INTO emails (
    id, thread_id, subject, body_preview, body_html, body_text,
    from_email, from_name, to_emails, cc_emails,
    received_datetime, sent_datetime, has_attachments, importance,
    is_read, is_draft, categories_json, folder,
    created_at, updated_at
) VALUES (
    '${escape(email.id)}',
    '${escape(email.conversationId)}',
    '${escape(email.subject)}',
    '${escape(email.bodyPreview)}',
    '${escape(bodyContent)}',
    '${escape(email.bodyPreview)}',
    '${escape(fromEmail)}',
    '${escape(fromName)}',
    '${escape(toRecipients)}',
    '${escape(ccRecipients)}',
    '${email.receivedDateTime}',
    '${email.sentDateTime || email.receivedDateTime}',
    ${email.hasAttachments ? 1 : 0},
    '${email.importance || 'normal'}',
    ${email.isRead ? 1 : 0},
    ${email.isDraft ? 1 : 0},
    '${escape(JSON.stringify(email.categories || []))}',
    'Inbox',
    datetime('now'),
    datetime('now')
);`;
            
            sqlStatements.push(sql);
        });

        // Write to file
        const outputFile = 'real-emails-import.sql';
        fs.writeFileSync(outputFile, sqlStatements.join('\n\n'));
        
        console.log(`✅ SQL file created: ${outputFile}`);
        console.log(`📊 Total emails to import: ${emails.length}`);
        console.log('\n🚀 Next step: Run this command to import emails into database:');
        console.log(`   npx wrangler d1 execute connectiq-production --local --file=${outputFile}`);
    });
});