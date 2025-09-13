-- Create import_progress table for real-time tracking
CREATE TABLE IF NOT EXISTS import_progress (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  status TEXT NOT NULL DEFAULT 'idle', -- idle, importing, completed, error
  processed INTEGER DEFAULT 0,
  imported INTEGER DEFAULT 0,
  duplicates INTEGER DEFAULT 0,
  started_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  completed_at DATETIME,
  error_message TEXT
);

-- Create index for quick status lookups
CREATE INDEX IF NOT EXISTS idx_import_progress_status ON import_progress(status);
CREATE INDEX IF NOT EXISTS idx_import_progress_started ON import_progress(started_at DESC);