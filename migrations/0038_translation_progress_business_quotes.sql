-- Resumable translation work. Published translations remain in their existing tables.
CREATE TABLE IF NOT EXISTS translation_work (
  content_id TEXT NOT NULL REFERENCES content_items(id) ON DELETE CASCADE,
  locale TEXT NOT NULL,
  source_hash TEXT NOT NULL,
  metadata_json TEXT NOT NULL DEFAULT '{}',
  chunks_json TEXT NOT NULL DEFAULT '[]',
  updated_at TEXT NOT NULL,
  PRIMARY KEY(content_id,locale)
);
-- Legacy price_cents remains intact. Only an explicit quote can authorize checkout.
ALTER TABLE business_campaigns ADD COLUMN confirmed_price_cents INTEGER;
ALTER TABLE business_campaigns ADD COLUMN price_confirmed_at TEXT;
ALTER TABLE business_campaigns ADD COLUMN price_confirmed_by TEXT REFERENCES users(id) ON DELETE SET NULL;
