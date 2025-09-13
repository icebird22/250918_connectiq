-- Drop all tables in correct order (respecting foreign key constraints)
DROP TRIGGER IF EXISTS emails_fts_insert;
DROP TRIGGER IF EXISTS emails_fts_update;
DROP TRIGGER IF EXISTS emails_fts_delete;
DROP TRIGGER IF EXISTS update_contact_stats;
DROP TRIGGER IF EXISTS update_thread_stats;

DROP TABLE IF EXISTS emails_fts;
DROP TABLE IF EXISTS import_history;
DROP TABLE IF EXISTS import_progress;
DROP TABLE IF EXISTS email_analytics;
DROP TABLE IF EXISTS threads;
DROP TABLE IF EXISTS contacts;
DROP TABLE IF EXISTS emails;
DROP TABLE IF EXISTS email_types;
DROP TABLE IF EXISTS email_categories;
DROP TABLE IF EXISTS _d1_migrations;