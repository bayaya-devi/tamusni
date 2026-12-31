-- Source-language text is already stored in content_items.
-- Backfill missing status rows without changing existing translations.
INSERT OR IGNORE INTO content_translation_status(content_id,locale,status,error_code,updated_at)
SELECT id,source_language,'ready',NULL,strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM content_items
WHERE status='published' AND source_language IN ('fr','en','ar','es','pt')
  AND length(trim(title))>0 AND length(trim(body))>0;
