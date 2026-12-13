-- Existing `body` text remains canonical and API-compatible. These optional
-- records add editorial media and translation workflow state without changing
-- URLs, publication dates, authors, reactions, views or favourites.
ALTER TABLE content_items ADD COLUMN source_language TEXT NOT NULL DEFAULT 'fr'
  CHECK(source_language IN ('fr','ar','en','es','pt'));

CREATE TABLE IF NOT EXISTS content_media (
  id TEXT PRIMARY KEY,
  content_id TEXT NOT NULL REFERENCES content_items(id) ON DELETE CASCADE,
  position INTEGER NOT NULL CHECK(position BETWEEN 1 AND 2),
  after_paragraph INTEGER NOT NULL CHECK(after_paragraph >= 1),
  url TEXT NOT NULL,
  caption TEXT NOT NULL DEFAULT '',
  alt_text TEXT NOT NULL DEFAULT '',
  credit TEXT NOT NULL DEFAULT '',
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL,
  UNIQUE(content_id, position)
);
CREATE INDEX IF NOT EXISTS idx_content_media_content ON content_media(content_id, position);

CREATE TABLE IF NOT EXISTS content_translation_status (
  content_id TEXT NOT NULL REFERENCES content_items(id) ON DELETE CASCADE,
  locale TEXT NOT NULL CHECK(locale IN ('fr','ar','en','es','pt')),
  status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending','ready','failed')),
  error_code TEXT,
  updated_at TEXT NOT NULL,
  PRIMARY KEY(content_id, locale)
);
