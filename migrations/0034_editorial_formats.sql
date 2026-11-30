-- Editorial presentation format is independent from the storage/content type.
-- This keeps existing web and Android clients compatible while allowing the
-- newsroom to distinguish brief, flash, focus, vision and rencontre.
ALTER TABLE content_items ADD COLUMN editorial_format TEXT NOT NULL DEFAULT 'article'
  CHECK(editorial_format IN ('brief','article','flash','focus','vision','rencontre'));

UPDATE content_items
SET editorial_format = CASE WHEN type = 'brief' THEN 'brief' ELSE 'article' END
WHERE editorial_format = 'article';

CREATE INDEX IF NOT EXISTS idx_content_editorial_format
  ON content_items(editorial_format, published_at DESC);
