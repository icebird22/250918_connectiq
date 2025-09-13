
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
