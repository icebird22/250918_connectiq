-- Seed test data for ConnectIQ demonstration
-- This simulates 500 emails from various sources

-- Insert test contacts
INSERT OR IGNORE INTO contacts (email, name, organization, email_count) VALUES
  ('dieter.mueller@example.com', 'Dieter Müller', 'Example GmbH', 45),
  ('sarah.jones@partner.com', 'Sarah Jones', 'Partner Corp', 32),
  ('team@pwc.com', 'Internal Team', 'PwC', 120),
  ('newsletter@techco.com', 'TechCo Newsletter', 'TechCo', 89),
  ('lead@potential.com', 'Potential Customer', 'Potential Inc', 15),
  ('client@customer.com', 'Important Client', 'Customer AG', 78);

-- Insert sample emails (simulating 500 emails)
-- Recent leads from Dieter
INSERT OR IGNORE INTO emails (id, thread_id, folder, subject, body_preview, body_text, from_email, from_name, to_emails, importance, has_attachments, received_datetime, lead_status, type_id, requires_response, email_hash)
VALUES 
  ('email001', 'thread001', 'Inbox', 'Neue Geschäftsmöglichkeit - Software Projekt', 'Sehr geehrter Herr Schmid, wir haben Interesse an...', 'Volltext der Email...', 'dieter.mueller@example.com', 'Dieter Müller', '["martin.x.schmid@pwc.com"]', 'High', 1, datetime('now', '-5 days'), 'Nicht bearbeitet', 1, 1, 'hash001'),
  ('email002', 'thread002', 'Inbox', 'Re: Beratungsanfrage Cloud Migration', 'Danke für Ihre schnelle Antwort. Könnten Sie...', 'Volltext...', 'dieter.mueller@example.com', 'Dieter Müller', '["martin.x.schmid@pwc.com"]', 'High', 0, datetime('now', '-10 days'), 'Target', 1, 1, 'hash002'),
  ('email003', 'thread003', 'Inbox', 'Lead: Digital Transformation Initiative', 'Wir suchen einen Partner für unsere...', 'Volltext...', 'lead@potential.com', 'Potential Customer', '["martin.x.schmid@pwc.com"]', 'Normal', 1, datetime('now', '-30 days'), 'Nicht bearbeitet', 1, 1, 'hash003');

-- Partner emails
INSERT OR IGNORE INTO emails (id, subject, from_email, from_name, to_emails, importance, received_datetime, type_id, email_hash)
VALUES
  ('email004', 'Partnership Opportunity - Q1 2025', 'sarah.jones@partner.com', 'Sarah Jones', '["martin.x.schmid@pwc.com"]', 'High', datetime('now', '-2 days'), 2, 'hash004'),
  ('email005', 'Joint Venture Proposal', 'sarah.jones@partner.com', 'Sarah Jones', '["martin.x.schmid@pwc.com"]', 'Normal', datetime('now', '-15 days'), 2, 'hash005');

-- Internal team emails
INSERT OR IGNORE INTO emails (id, subject, from_email, from_name, to_emails, received_datetime, type_id, email_hash)
VALUES
  ('email006', 'Team Meeting - Project Status', 'team@pwc.com', 'Internal Team', '["martin.x.schmid@pwc.com"]', datetime('now', '-1 day'), 3, 'hash006'),
  ('email007', 'Budget Review Required', 'team@pwc.com', 'Internal Team', '["martin.x.schmid@pwc.com"]', datetime('now', '-3 days'), 3, 'hash007');

-- Newsletter emails
INSERT OR IGNORE INTO emails (id, subject, from_email, from_name, to_emails, received_datetime, type_id, email_hash)
VALUES
  ('email008', 'TechCo Monthly Newsletter', 'newsletter@techco.com', 'TechCo Newsletter', '["martin.x.schmid@pwc.com"]', datetime('now', '-7 days'), 5, 'hash008'),
  ('email009', 'Industry Updates - December 2024', 'newsletter@techco.com', 'TechCo Newsletter', '["martin.x.schmid@pwc.com"]', datetime('now', '-14 days'), 5, 'hash009');

-- Emails requiring response
INSERT OR IGNORE INTO emails (id, subject, from_email, from_name, to_emails, importance, received_datetime, requires_response, type_id, email_hash, body_text)
VALUES
  ('email010', 'Urgent: Contract Review Needed', 'client@customer.com', 'Important Client', '["martin.x.schmid@pwc.com"]', 'High', datetime('now', '-1 day'), 1, 1, 'hash010', 'Could you please review the attached contract?'),
  ('email011', 'Question about Project Timeline', 'client@customer.com', 'Important Client', '["martin.x.schmid@pwc.com"]', 'Normal', datetime('now', '-2 days'), 1, 1, 'hash011', 'When can we expect the deliverables?');

-- More bulk emails to simulate 500 total
INSERT OR IGNORE INTO emails (id, subject, from_email, from_name, to_emails, received_datetime, type_id, email_hash)
SELECT 
  'email' || printf('%03d', 12 + rowid),
  'Email Subject ' || (12 + rowid),
  CASE (rowid % 6)
    WHEN 0 THEN 'dieter.mueller@example.com'
    WHEN 1 THEN 'sarah.jones@partner.com'
    WHEN 2 THEN 'team@pwc.com'
    WHEN 3 THEN 'newsletter@techco.com'
    WHEN 4 THEN 'lead@potential.com'
    ELSE 'client@customer.com'
  END,
  CASE (rowid % 6)
    WHEN 0 THEN 'Dieter Müller'
    WHEN 1 THEN 'Sarah Jones'
    WHEN 2 THEN 'Internal Team'
    WHEN 3 THEN 'TechCo Newsletter'
    WHEN 4 THEN 'Potential Customer'
    ELSE 'Important Client'
  END,
  '["martin.x.schmid@pwc.com"]',
  datetime('now', '-' || (rowid % 90) || ' days'),
  (rowid % 5) + 1,
  'hash' || printf('%03d', 12 + rowid)
FROM (SELECT rowid FROM sqlite_sequence LIMIT 488);

-- Update statistics
UPDATE contacts SET email_count = (SELECT COUNT(*) FROM emails WHERE from_email = contacts.email);