// Import mock data to production in smaller batches
const fs = await import('fs');

// First, insert categories and email types
const setupSql = `
-- Setup categories
INSERT OR IGNORE INTO categories (id, name) VALUES
  (1, 'Business Development'),
  (2, 'Lead'),
  (3, 'Projekt'),
  (4, 'Admin'),
  (5, 'Newsletter'),
  (6, 'Sonstiges');

-- Setup email types  
INSERT OR IGNORE INTO email_types (id, name) VALUES
  (1, 'Kunden'),
  (2, 'Partner'),
  (3, 'Intern'),
  (4, 'Privat'),
  (5, 'Tools');
`;

fs.writeFileSync('/home/user/connectiq/setup.sql', setupSql);
console.log('Setup SQL created');

// Generate smaller batches of emails
function generateEmailBatch(startId, count) {
  const categories = ['Business Development', 'Lead', 'Projekt', 'Admin', 'Newsletter', 'Sonstiges'];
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
    'Newsletter: Neue Features'
  ];
  
  let sql = '';
  
  for (let i = 0; i < count; i++) {
    const id = startId + i;
    const sender = senders[i % senders.length];
    const subject = subjects[i % subjects.length];
    const isLead = subject.includes('Lead');
    const emailDate = new Date(Date.now() - Math.random() * 180 * 24 * 60 * 60 * 1000);
    
    sql += `INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-${id}', 'conv-${Math.floor(id/3)}', '${subject}',
      'Preview ${id}', '<p>Content ${id}</p>',
      '${sender.email}', '${sender.name}', '[{"emailAddress":{"address":"test@example.com"}}]',
      '${isLead ? 'high' : 'normal'}', ${Math.random() > 0.7 ? 1 : 0},
      ${Math.random() > 0.3 ? 1 : 0}, ${isLead ? 1 : 0},
      '${emailDate.toISOString()}', '${emailDate.toISOString()}',
      ${isLead ? 2 : (i % 6) + 1}, ${(i % 5) + 1},
      ${isLead ? "'Nicht bearbeitet'" : 'NULL'}, ${isLead ? 1 : 0}
    );\n`;
  }
  
  return sql;
}

// Create batch files
for (let batch = 0; batch < 10; batch++) {
  const sql = generateEmailBatch(batch * 50 + 1, 50);
  fs.writeFileSync(`/home/user/connectiq/batch-${batch}.sql`, sql);
  console.log(`Created batch-${batch}.sql with 50 emails`);
}

console.log('\nTo import, run:');
console.log('npx wrangler d1 execute DB --remote --file=./setup.sql');
for (let batch = 0; batch < 10; batch++) {
  console.log(`npx wrangler d1 execute DB --remote --file=./batch-${batch}.sql`);
}