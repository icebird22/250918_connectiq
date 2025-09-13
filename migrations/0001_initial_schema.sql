-- ConnectIQ Email Analytics Platform - Initial Schema
-- Optimized for Cloudflare D1 with FTS5 full-text search

-- Contacts table (normalized)
CREATE TABLE IF NOT EXISTS contacts (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  email TEXT UNIQUE NOT NULL,
  name TEXT,
  organization TEXT,
  first_seen DATETIME DEFAULT CURRENT_TIMESTAMP,
  last_seen DATETIME DEFAULT CURRENT_TIMESTAMP,
  email_count INTEGER DEFAULT 0,
  is_internal BOOLEAN DEFAULT 0,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_contacts_email ON contacts(email);
CREATE INDEX idx_contacts_organization ON contacts(organization);

-- Categories table
CREATE TABLE IF NOT EXISTS categories (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT UNIQUE NOT NULL,
  description TEXT,
  color TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Insert default categories
INSERT OR IGNORE INTO categories (name, description, color) VALUES
  ('Business Development', 'Lead generation and business opportunities', '#4CAF50'),
  ('Lead', 'Potential customers and sales leads', '#2196F3'),
  ('Projekt', 'Project-related communications', '#FF9800'),
  ('Admin', 'Administrative tasks and internal operations', '#9C27B0'),
  ('Newsletter', 'Newsletters and subscriptions', '#607D8B'),
  ('Sonstiges', 'Other/Miscellaneous', '#795548');

-- Email types
CREATE TABLE IF NOT EXISTS email_types (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT UNIQUE NOT NULL,
  description TEXT
);

INSERT OR IGNORE INTO email_types (name, description) VALUES
  ('Kunden', 'Customer emails'),
  ('Partner', 'Partner communications'),
  ('Intern', 'Internal team emails'),
  ('Privat', 'Private/Personal emails'),
  ('Tools', 'System and tool notifications');

-- Main emails table with optimized structure
CREATE TABLE IF NOT EXISTS emails (
  id TEXT PRIMARY KEY, -- Microsoft Graph email ID
  thread_id TEXT,
  folder TEXT DEFAULT 'Inbox',
  subject TEXT,
  body_preview TEXT, -- First 500 chars for quick display
  body_text TEXT, -- Full plain text body
  body_html TEXT, -- Full HTML body
  from_email TEXT,
  from_name TEXT,
  to_emails TEXT, -- JSON array
  cc_emails TEXT, -- JSON array
  importance TEXT DEFAULT 'Normal', -- High/Normal/Low
  has_attachments BOOLEAN DEFAULT 0,
  attachments TEXT, -- JSON array of {name, size, type}
  is_read BOOLEAN DEFAULT 1,
  is_flagged BOOLEAN DEFAULT 0,
  is_draft BOOLEAN DEFAULT 0,
  received_datetime DATETIME,
  sent_datetime DATETIME,
  reply_to TEXT, -- JSON array
  categories_json TEXT, -- JSON array of category IDs
  type_id INTEGER,
  lead_status TEXT, -- Nicht bearbeitet/Target/Interact/etc
  requires_response BOOLEAN DEFAULT 0,
  contact_id INTEGER,
  email_hash TEXT UNIQUE, -- For duplicate detection
  raw_headers TEXT, -- JSON object
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (contact_id) REFERENCES contacts(id),
  FOREIGN KEY (type_id) REFERENCES email_types(id)
);

-- Indexes for performance
CREATE INDEX idx_emails_thread ON emails(thread_id);
CREATE INDEX idx_emails_from ON emails(from_email);
CREATE INDEX idx_emails_received ON emails(received_datetime DESC);
CREATE INDEX idx_emails_sent ON emails(sent_datetime DESC);
CREATE INDEX idx_emails_folder ON emails(folder);
CREATE INDEX idx_emails_importance ON emails(importance);
CREATE INDEX idx_emails_hash ON emails(email_hash);
CREATE INDEX idx_emails_requires_response ON emails(requires_response);
CREATE INDEX idx_emails_lead_status ON emails(lead_status);

-- Full-text search virtual table using FTS5
CREATE VIRTUAL TABLE IF NOT EXISTS emails_fts USING fts5(
  email_id UNINDEXED,
  subject,
  body_text,
  from_name,
  from_email,
  content=emails,
  content_rowid=rowid
);

-- Trigger to keep FTS index updated
CREATE TRIGGER IF NOT EXISTS emails_fts_insert AFTER INSERT ON emails BEGIN
  INSERT INTO emails_fts(email_id, subject, body_text, from_name, from_email)
  VALUES (new.id, new.subject, new.body_text, new.from_name, new.from_email);
END;

CREATE TRIGGER IF NOT EXISTS emails_fts_update AFTER UPDATE ON emails BEGIN
  UPDATE emails_fts 
  SET subject = new.subject,
      body_text = new.body_text,
      from_name = new.from_name,
      from_email = new.from_email
  WHERE email_id = old.id;
END;

CREATE TRIGGER IF NOT EXISTS emails_fts_delete AFTER DELETE ON emails BEGIN
  DELETE FROM emails_fts WHERE email_id = old.id;
END;

-- Threads table for conversation tracking
CREATE TABLE IF NOT EXISTS threads (
  id TEXT PRIMARY KEY,
  subject TEXT,
  participants TEXT, -- JSON array of email addresses
  email_count INTEGER DEFAULT 0,
  first_email_date DATETIME,
  last_email_date DATETIME,
  is_active BOOLEAN DEFAULT 1,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_threads_last_email ON threads(last_email_date DESC);
CREATE INDEX idx_threads_active ON threads(is_active);

-- Topics table for auto-extracted topics
CREATE TABLE IF NOT EXISTS topics (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT UNIQUE NOT NULL,
  keyword_patterns TEXT, -- JSON array of patterns
  email_count INTEGER DEFAULT 0,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Email-topic relationship
CREATE TABLE IF NOT EXISTS email_topics (
  email_id TEXT,
  topic_id INTEGER,
  confidence REAL DEFAULT 1.0,
  PRIMARY KEY (email_id, topic_id),
  FOREIGN KEY (email_id) REFERENCES emails(id) ON DELETE CASCADE,
  FOREIGN KEY (topic_id) REFERENCES topics(id) ON DELETE CASCADE
);

-- Saved searches for user queries
CREATE TABLE IF NOT EXISTS saved_searches (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT,
  query TEXT NOT NULL,
  filters TEXT, -- JSON object with filter criteria
  result_count INTEGER,
  last_run DATETIME,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Email analytics (pre-computed metrics)
CREATE TABLE IF NOT EXISTS email_analytics (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  metric_date DATE UNIQUE,
  total_emails INTEGER DEFAULT 0,
  emails_received INTEGER DEFAULT 0,
  emails_sent INTEGER DEFAULT 0,
  unique_contacts INTEGER DEFAULT 0,
  response_required INTEGER DEFAULT 0,
  avg_response_time_hours REAL,
  top_senders TEXT, -- JSON array
  top_categories TEXT, -- JSON array
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_analytics_date ON email_analytics(metric_date DESC);

-- Import history for tracking batch imports
CREATE TABLE IF NOT EXISTS import_history (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  import_type TEXT, -- 'manual', 'scheduled', 'on-demand'
  folder TEXT,
  status TEXT DEFAULT 'pending', -- pending/running/completed/failed
  total_emails INTEGER DEFAULT 0,
  imported_emails INTEGER DEFAULT 0,
  duplicates INTEGER DEFAULT 0,
  errors INTEGER DEFAULT 0,
  started_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  completed_at DATETIME,
  error_log TEXT -- JSON array of errors
);

-- Trigger to update contact stats
CREATE TRIGGER IF NOT EXISTS update_contact_stats AFTER INSERT ON emails
BEGIN
  UPDATE contacts 
  SET email_count = email_count + 1,
      last_seen = NEW.received_datetime
  WHERE email = NEW.from_email;
  
  INSERT OR IGNORE INTO contacts (email, name, last_seen, email_count)
  VALUES (NEW.from_email, NEW.from_name, NEW.received_datetime, 1);
END;

-- Trigger to update thread stats
CREATE TRIGGER IF NOT EXISTS update_thread_stats AFTER INSERT ON emails
WHEN NEW.thread_id IS NOT NULL
BEGIN
  UPDATE threads 
  SET email_count = email_count + 1,
      last_email_date = NEW.received_datetime
  WHERE id = NEW.thread_id;
  
  INSERT OR IGNORE INTO threads (id, subject, first_email_date, last_email_date, email_count)
  VALUES (NEW.thread_id, NEW.subject, NEW.received_datetime, NEW.received_datetime, 1);
END;