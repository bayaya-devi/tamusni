-- Record the actual readiness of existing translations. This is additive and
-- never changes editorial text, identifiers, publication dates or URLs.
INSERT OR REPLACE INTO content_translation_status(content_id,locale,status,error_code,updated_at)
SELECT id,'fr','ready',NULL,COALESCE(updated_at,created_at) FROM content_items;

INSERT OR REPLACE INTO content_translation_status(content_id,locale,status,error_code,updated_at)
SELECT content_id,locale,'ready',NULL,updated_at FROM content_translations
WHERE locale IN ('en','ar') AND length(trim(body)) > 0;

INSERT OR REPLACE INTO content_translation_status(content_id,locale,status,error_code,updated_at)
SELECT content_id,locale,'ready',NULL,updated_at FROM content_translations_extra
WHERE locale IN ('es','pt') AND length(trim(body)) > 0;
