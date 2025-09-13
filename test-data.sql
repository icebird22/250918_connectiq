-- Insert test emails with various subjects and content for search testing
INSERT INTO emails (
  id, thread_id, folder, subject, body_preview, body_text,
  from_email, from_name, to_emails, cc_emails, importance,
  has_attachments, is_read, is_flagged, is_draft,
  received_datetime, sent_datetime, email_hash, categories_json
) VALUES 
(
  'test-email-001',
  'thread-001',
  'Inbox',
  'Project Alpha Status Update',
  'This is the latest status update for Project Alpha. We have made significant progress...',
  'This is the latest status update for Project Alpha. We have made significant progress on the implementation phase. The development team has completed the core modules and we are now in the testing phase. We expect to deliver the first milestone by next week.',
  'john.doe@example.com',
  'John Doe',
  '["team@company.com"]',
  '[]',
  'normal',
  0,
  1,
  0,
  0,
  '2025-01-13T10:00:00Z',
  '2025-01-13T10:00:00Z',
  'hash001',
  '[]'
),
(
  'test-email-002',
  'thread-002',
  'Inbox',
  'Meeting Request: Q1 Planning Session',
  'I would like to schedule a meeting to discuss our Q1 planning...',
  'I would like to schedule a meeting to discuss our Q1 planning. Please let me know your availability for next Tuesday or Wednesday. We need to review the budget allocations and project priorities for the upcoming quarter.',
  'sarah.smith@company.com',
  'Sarah Smith',
  '["management@company.com"]',
  '["finance@company.com"]',
  'high',
  1,
  0,
  1,
  0,
  '2025-01-13T11:30:00Z',
  '2025-01-13T11:30:00Z',
  'hash002',
  '[]'
),
(
  'test-email-003',
  'thread-003',
  'Sent Items',
  'RE: Cloud Migration Proposal',
  'Thank you for the cloud migration proposal. I have reviewed the document...',
  'Thank you for the cloud migration proposal. I have reviewed the document and have some questions regarding the timeline and costs. Can we schedule a call to discuss the implementation phases in detail? I am particularly interested in the security measures and data backup strategies.',
  'me@company.com',
  'Me',
  '["vendor@cloudprovider.com"]',
  '[]',
  'normal',
  1,
  1,
  0,
  0,
  '2025-01-13T14:15:00Z',
  '2025-01-13T14:15:00Z',
  'hash003',
  '[]'
),
(
  'test-email-004',
  'thread-004',
  'Inbox',
  'Important: Security Update Required',
  'Our security team has identified a critical update that needs to be installed...',
  'Our security team has identified a critical update that needs to be installed on all systems by Friday. This update addresses several vulnerabilities that could potentially compromise our network. Please ensure all workstations are updated before the deadline. Contact IT support if you need assistance.',
  'security@company.com',
  'Security Team',
  '["all@company.com"]',
  '[]',
  'high',
  0,
  1,
  1,
  0,
  '2025-01-12T09:00:00Z',
  '2025-01-12T09:00:00Z',
  'hash004',
  '[]'
),
(
  'test-email-005',
  'thread-005',
  'Inbox',
  'Newsletter: Tech Trends 2025',
  'Discover the latest technology trends that will shape 2025...',
  'Discover the latest technology trends that will shape 2025. From AI advancements to quantum computing breakthroughs, our expert analysis covers everything you need to know. Machine learning, blockchain, and edge computing are transforming industries. Subscribe to stay updated with weekly insights.',
  'newsletter@techblog.com',
  'Tech Blog',
  '["subscribers@techblog.com"]',
  '[]',
  'low',
  0,
  1,
  0,
  0,
  '2025-01-11T08:00:00Z',
  '2025-01-11T08:00:00Z',
  'hash005',
  '[]'
);

-- Update the FTS index with the new emails
INSERT INTO emails_fts (email_id, subject, body_text, from_name, from_email)
SELECT id, subject, body_text, from_name, from_email
FROM emails
WHERE id LIKE 'test-email-%';

-- Set categories and types for the test emails
UPDATE emails SET category_id = 3, type_id = 1 WHERE id = 'test-email-001'; -- Project
UPDATE emails SET category_id = 4, type_id = 3 WHERE id = 'test-email-002'; -- Admin/Internal
UPDATE emails SET category_id = 3, type_id = 2 WHERE id = 'test-email-003'; -- Project/External
UPDATE emails SET category_id = 6, type_id = 3 WHERE id = 'test-email-004'; -- Other/Internal
UPDATE emails SET category_id = 5, type_id = 5 WHERE id = 'test-email-005'; -- Newsletter/Tools