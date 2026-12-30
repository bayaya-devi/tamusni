-- Additive community and translation queue upgrade. Existing comments are kept.
ALTER TABLE comments ADD COLUMN parent_id TEXT REFERENCES comments(id) ON DELETE SET NULL;
ALTER TABLE comments ADD COLUMN language TEXT NOT NULL DEFAULT 'fr';
ALTER TABLE comments ADD COLUMN edited_at TEXT;
ALTER TABLE comments ADD COLUMN deleted_at TEXT;
ALTER TABLE comments ADD COLUMN report_count INTEGER NOT NULL DEFAULT 0;
ALTER TABLE comments ADD COLUMN visibility TEXT NOT NULL DEFAULT 'visible' CHECK(visibility IN ('visible','hidden','deleted'));
CREATE INDEX IF NOT EXISTS idx_comments_parent ON comments(parent_id, created_at ASC);
CREATE INDEX IF NOT EXISTS idx_comments_user ON comments(user_id, created_at DESC);
CREATE TABLE IF NOT EXISTS comment_likes (
  comment_id TEXT NOT NULL REFERENCES comments(id) ON DELETE CASCADE,
  user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  created_at TEXT NOT NULL,
  PRIMARY KEY(comment_id, user_id)
);
CREATE INDEX IF NOT EXISTS idx_comment_likes_comment ON comment_likes(comment_id);
CREATE TABLE IF NOT EXISTS comment_reports (
  id TEXT PRIMARY KEY,
  comment_id TEXT NOT NULL REFERENCES comments(id) ON DELETE CASCADE,
  reporter_user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  reason TEXT NOT NULL,
  details TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL DEFAULT 'open' CHECK(status IN ('open','reviewing','closed')),
  created_at TEXT NOT NULL,
  UNIQUE(comment_id, reporter_user_id)
);
CREATE INDEX IF NOT EXISTS idx_comment_reports_status ON comment_reports(status, created_at DESC);
CREATE TABLE IF NOT EXISTS comment_moderation_actions (
  id TEXT PRIMARY KEY,
  comment_id TEXT NOT NULL REFERENCES comments(id) ON DELETE CASCADE,
  admin_user_id TEXT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
  action TEXT NOT NULL,
  reason TEXT NOT NULL DEFAULT '',
  created_at TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_comment_moderation_comment ON comment_moderation_actions(comment_id, created_at DESC);
CREATE TABLE IF NOT EXISTS comment_suspensions (
  user_id TEXT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
  suspended_until TEXT NOT NULL,
  reason TEXT NOT NULL DEFAULT '',
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS translation_queue (
  id TEXT PRIMARY KEY,
  content_id TEXT NOT NULL REFERENCES content_items(id) ON DELETE CASCADE,
  locale TEXT NOT NULL CHECK(locale IN ('fr','en','ar','es','pt')),
  status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending','running','ready','waiting_ai','failed')),
  attempts INTEGER NOT NULL DEFAULT 0,
  next_retry_at TEXT,
  last_error TEXT,
  claimed_by TEXT,
  lease_expires_at TEXT,
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL,
  UNIQUE(content_id, locale)
);
CREATE INDEX IF NOT EXISTS idx_translation_queue_due ON translation_queue(status, next_retry_at, created_at);
INSERT OR IGNORE INTO translation_queue(id,content_id,locale,status,created_at,updated_at)
SELECT lower(hex(randomblob(16))), s.content_id, s.locale,
  CASE WHEN s.status='failed' THEN 'waiting_ai' ELSE 'pending' END,
  s.updated_at, s.updated_at
FROM content_translation_status s
JOIN content_items c ON c.id=s.content_id
WHERE c.status='published' AND s.locale<>COALESCE(c.source_language,'fr') AND s.status<>'ready';
