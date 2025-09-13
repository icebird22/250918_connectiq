// Test script to populate database with mock emails
const API_URL = 'http://localhost:3000';

// Generate mock emails
function generateMockEmails(count) {
  const categories = ['Business Development', 'Lead', 'Projekt', 'Admin', 'Newsletter', 'Sonstiges'];
  const types = ['Kunden', 'Partner', 'Intern', 'Privat', 'Tools'];
  const senders = [
    { email: 'john.doe@customer.com', name: 'John Doe' },
    { email: 'anna.schmidt@partner.de', name: 'Anna Schmidt' },
    { email: 'max.mueller@internal.com', name: 'Max Müller' },
    { email: 'sarah.jones@lead.com', name: 'Sarah Jones' },
    { email: 'newsletter@service.com', name: 'Newsletter Service' }
  ];
  
  const subjects = [
    'Neue Lead-Opportunity für Q1 2025',
    'Projektupdate: Migration abgeschlossen',
    'Meeting-Einladung: Business Development',
    'Wichtig: Vertragsverlängerung',
    'Newsletter: Neue Features',
    'Anfrage bezüglich Zusammenarbeit',
    'Budget-Freigabe für neues Projekt',
    'Lead: Interesse an unseren Services',
    'Admin: Passwort zurücksetzen',
    'Projektabschluss: Erfolgreiche Implementierung'
  ];
  
  const emails = [];
  const now = new Date();
  
  for (let i = 0; i < count; i++) {
    const sender = senders[Math.floor(Math.random() * senders.length)];
    const subject = subjects[Math.floor(Math.random() * subjects.length)];
    const isLead = subject.toLowerCase().includes('lead');
    const isProject = subject.toLowerCase().includes('projekt');
    
    // Generate date within last 6 months
    const daysAgo = Math.floor(Math.random() * 180);
    const emailDate = new Date(now);
    emailDate.setDate(emailDate.getDate() - daysAgo);
    
    emails.push({
      external_id: `mock-email-${i + 1}`,
      conversation_id: `conv-${Math.floor(i / 3)}`,
      subject: subject,
      body_preview: `This is the preview of email ${i + 1}. ${subject}`,
      body_html: `<html><body><p>This is the full content of email ${i + 1}.</p><p>${subject}</p></body></html>`,
      from_email: sender.email,
      from_name: sender.name,
      to_recipients: JSON.stringify([{
        emailAddress: { address: 'martin.schmid@company.com', name: 'Martin Schmid' }
      }]),
      cc_recipients: JSON.stringify([]),
      importance: isLead ? 'high' : 'normal',
      has_attachments: Math.random() > 0.7,
      is_read: Math.random() > 0.3,
      is_flagged: isLead || isProject,
      is_draft: false,
      received_date: emailDate.toISOString(),
      sent_date: emailDate.toISOString(),
      categories: JSON.stringify(isLead ? ['Lead'] : isProject ? ['Project'] : []),
      category_id: isLead ? 2 : isProject ? 3 : Math.floor(Math.random() * 6) + 1,
      email_type_id: sender.email.includes('customer') ? 1 : 
                     sender.email.includes('partner') ? 2 :
                     sender.email.includes('internal') ? 3 : 4,
      lead_status: isLead ? 'Nicht bearbeitet' : null,
      response_required: isLead || Math.random() > 0.7,
      processed_at: new Date().toISOString()
    });
  }
  
  return emails;
}

// Insert emails directly into database
async function insertMockEmails() {
  const mockEmails = generateMockEmails(500);
  
  console.log(`Generated ${mockEmails.length} mock emails`);
  
  // Since D1 local has issues, we'll save to a SQL file instead
  const fs = await import('fs');
  
  let sql = '-- Mock Email Data\n';
  sql += '-- Generated: ' + new Date().toISOString() + '\n\n';
  
  // Insert categories
  sql += `INSERT OR IGNORE INTO categories (id, name) VALUES
    (1, 'Business Development'),
    (2, 'Lead'),
    (3, 'Projekt'),
    (4, 'Admin'),
    (5, 'Newsletter'),
    (6, 'Sonstiges');\n\n`;
  
  // Insert email types
  sql += `INSERT OR IGNORE INTO email_types (id, name) VALUES
    (1, 'Kunden'),
    (2, 'Partner'),
    (3, 'Intern'),
    (4, 'Privat'),
    (5, 'Tools');\n\n`;
  
  // Insert emails
  sql += 'INSERT OR IGNORE INTO emails (\n';
  sql += '  external_id, conversation_id, subject, body_preview, body_html,\n';
  sql += '  from_email, from_name, to_recipients, cc_recipients,\n';
  sql += '  importance, has_attachments, is_read, is_flagged, is_draft,\n';
  sql += '  received_date, sent_date, categories,\n';
  sql += '  category_id, email_type_id, lead_status, response_required, processed_at\n';
  sql += ') VALUES\n';
  
  const values = mockEmails.map(email => {
    return `  ('${email.external_id}', '${email.conversation_id}', '${email.subject.replace(/'/g, "''")}',
    '${email.body_preview.replace(/'/g, "''")}', '${email.body_html.replace(/'/g, "''")}',
    '${email.from_email}', '${email.from_name.replace(/'/g, "''")}', '${email.to_recipients}', '${email.cc_recipients}',
    '${email.importance}', ${email.has_attachments ? 1 : 0}, ${email.is_read ? 1 : 0}, ${email.is_flagged ? 1 : 0}, ${email.is_draft ? 1 : 0},
    '${email.received_date}', '${email.sent_date}', '${email.categories}',
    ${email.category_id}, ${email.email_type_id}, ${email.lead_status ? `'${email.lead_status}'` : 'NULL'}, ${email.response_required ? 1 : 0}, '${email.processed_at}')`;
  }).join(',\n');
  
  sql += values + ';\n\n';
  
  // Save to file
  fs.writeFileSync('/home/user/connectiq/mock-emails.sql', sql);
  console.log('Mock data saved to mock-emails.sql');
  
  return mockEmails.length;
}

// Run the script
insertMockEmails().then(count => {
  console.log(`Successfully generated ${count} mock emails`);
  console.log('Run this to import: npx wrangler d1 execute DB --local --file=./mock-emails.sql');
}).catch(err => {
  console.error('Error:', err);
});