-- Add Full-Text Search capability to emails
-- FTS5 virtual table for fast text searching

-- Create FTS5 virtual table without content linkage to avoid T.email_id errors
-- This is a standalone FTS table that needs to be manually synchronized
CREATE VIRTUAL TABLE IF NOT EXISTS emails_fts USING fts5(
  email_id UNINDEXED,  -- Store email ID but don't index it for search
  subject,              -- Subject for full-text search
  body_text,            -- Body text for full-text search
  from_name,            -- Sender name for full-text search
  from_email            -- Sender email for full-text search
);

-- Populate FTS table with existing email data
INSERT INTO emails_fts (email_id, subject, body_text, from_name, from_email)
SELECT id, subject, body_text, from_name, from_email
FROM emails;

-- Create trigger to keep FTS table in sync with emails table on INSERT
CREATE TRIGGER IF NOT EXISTS emails_fts_insert AFTER INSERT ON emails
BEGIN
  INSERT INTO emails_fts (email_id, subject, body_text, from_name, from_email)
  VALUES (NEW.id, NEW.subject, NEW.body_text, NEW.from_name, NEW.from_email);
END;

-- Create trigger to keep FTS table in sync with emails table on UPDATE
CREATE TRIGGER IF NOT EXISTS emails_fts_update AFTER UPDATE ON emails
BEGIN
  UPDATE emails_fts 
  SET subject = NEW.subject,
      body_text = NEW.body_text,
      from_name = NEW.from_name,
      from_email = NEW.from_email
  WHERE email_id = NEW.id;
END;

-- Create trigger to keep FTS table in sync with emails table on DELETE
CREATE TRIGGER IF NOT EXISTS emails_fts_delete AFTER DELETE ON emails
BEGIN
  DELETE FROM emails_fts WHERE email_id = OLD.id;
END;