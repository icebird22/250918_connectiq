-- Combine all migrations into one file for clean application
-- From 0001_initial_schema.sql
CREATE TABLE IF NOT EXISTS email_categories (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL UNIQUE,
  color TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT OR IGNORE INTO email_categories (id, name, color) VALUES 
  (1, 'Kundenanfragen', '#4CAF50'),
  (2, 'Leads', '#FF9800'),
  (3, 'Projekte', '#2196F3'),
  (4, 'Admin', '#9C27B0'),
  (5, 'Newsletter', '#607D8B'),
  (6, 'Sonstiges', '#795548');

CREATE TABLE IF NOT EXISTS email_types (
  id INTEGER PRIMARY KEY,
  name TEXT NOT NULL UNIQUE,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT OR IGNORE INTO email_types (id, name) VALUES 
  (1, 'Kunden'),
  (2, 'Partner'),
  (3, 'Intern'),
  (4, 'Lieferanten'),
  (5, 'Tools');

CREATE TABLE IF NOT EXISTS emails (
  id TEXT PRIMARY KEY,
  thread_id TEXT,
  folder TEXT NOT NULL,
  subject TEXT NOT NULL,
  body_preview TEXT,
  body_text TEXT,
  body_html TEXT,
  from_email TEXT NOT NULL,
  from_name TEXT,
  to_emails TEXT,
  cc_emails TEXT,
  importance TEXT DEFAULT 'normal',
  has_attachments INTEGER DEFAULT 0,
  attachments TEXT,
  is_read INTEGER DEFAULT 0,
  is_flagged INTEGER DEFAULT 0,
  is_draft INTEGER DEFAULT 0,
  received_datetime DATETIME,
  sent_datetime DATETIME,
  email_hash TEXT UNIQUE,
  categories_json TEXT,
  category_id INTEGER DEFAULT 6,
  type_id INTEGER DEFAULT 5,
  lead_status TEXT,
  requires_response INTEGER DEFAULT 0,
  response_sent_at DATETIME,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES email_categories(id),
  FOREIGN KEY (type_id) REFERENCES email_types(id)
);

CREATE INDEX IF NOT EXISTS idx_emails_received ON emails(received_datetime DESC);
CREATE INDEX IF NOT EXISTS idx_emails_folder ON emails(folder);
CREATE INDEX IF NOT EXISTS idx_emails_from ON emails(from_email);
CREATE INDEX IF NOT EXISTS idx_emails_thread ON emails(thread_id);
CREATE INDEX IF NOT EXISTS idx_emails_importance ON emails(importance);
CREATE INDEX IF NOT EXISTS idx_emails_category ON emails(category_id);
CREATE INDEX IF NOT EXISTS idx_emails_type ON emails(type_id);
CREATE INDEX IF NOT EXISTS idx_emails_lead_status ON emails(lead_status);
CREATE INDEX IF NOT EXISTS idx_emails_response ON emails(requires_response);

CREATE TABLE IF NOT EXISTS contacts (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  email TEXT UNIQUE NOT NULL,
  name TEXT,
  company TEXT,
  total_emails_sent INTEGER DEFAULT 0,
  total_emails_received INTEGER DEFAULT 0,
  first_contact_date DATETIME,
  last_contact_date DATETIME,
  is_vip INTEGER DEFAULT 0,
  notes TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_contacts_email ON contacts(email);
CREATE INDEX IF NOT EXISTS idx_contacts_company ON contacts(company);

CREATE TABLE IF NOT EXISTS threads (
  id TEXT PRIMARY KEY,
  subject TEXT,
  participants TEXT,
  email_count INTEGER DEFAULT 1,
  first_email_date DATETIME,
  last_email_date DATETIME,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS email_analytics (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  metric_date DATE UNIQUE,
  emails_received INTEGER DEFAULT 0,
  emails_sent INTEGER DEFAULT 0,
  unique_contacts INTEGER DEFAULT 0,
  response_required INTEGER DEFAULT 0,
  avg_response_time_hours REAL,
  top_senders TEXT,
  top_categories TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_analytics_date ON email_analytics(metric_date DESC);

CREATE TABLE IF NOT EXISTS import_history (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  import_type TEXT,
  folder TEXT,
  status TEXT DEFAULT 'pending',
  total_emails INTEGER DEFAULT 0,
  imported_emails INTEGER DEFAULT 0,
  duplicates INTEGER DEFAULT 0,
  errors INTEGER DEFAULT 0,
  started_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  completed_at DATETIME,
  error_log TEXT
);

-- From 0002_add_import_progress.sql
CREATE TABLE IF NOT EXISTS import_progress (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  status TEXT DEFAULT 'idle',
  processed INTEGER DEFAULT 0,
  total INTEGER DEFAULT 0,
  imported INTEGER DEFAULT 0,
  duplicates INTEGER DEFAULT 0,
  errors INTEGER DEFAULT 0,
  started_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  completed_at DATETIME
);

CREATE INDEX IF NOT EXISTS idx_import_progress_status ON import_progress(status);

-- From 0002_add_fts_search.sql (CORRECTED VERSION)
CREATE VIRTUAL TABLE IF NOT EXISTS emails_fts USING fts5(
  email_id UNINDEXED,
  subject,
  body_text,
  from_name,
  from_email
);

-- Create triggers for FTS sync
CREATE TRIGGER IF NOT EXISTS emails_fts_insert AFTER INSERT ON emails
BEGIN
  INSERT INTO emails_fts (email_id, subject, body_text, from_name, from_email)
  VALUES (NEW.id, NEW.subject, NEW.body_text, NEW.from_name, NEW.from_email);
END;

CREATE TRIGGER IF NOT EXISTS emails_fts_update AFTER UPDATE ON emails
BEGIN
  UPDATE emails_fts 
  SET subject = NEW.subject,
      body_text = NEW.body_text,
      from_name = NEW.from_name,
      from_email = NEW.from_email
  WHERE email_id = NEW.id;
END;

CREATE TRIGGER IF NOT EXISTS emails_fts_delete AFTER DELETE ON emails
BEGIN
  DELETE FROM emails_fts WHERE email_id = OLD.id;
END;