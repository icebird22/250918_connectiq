-- Create triggers to keep FTS table in sync with emails table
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