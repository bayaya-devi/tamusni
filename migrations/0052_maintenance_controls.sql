-- Independent scheduled controls. No historical maintenance jobs are changed.
CREATE TABLE IF NOT EXISTS maintenance_controls (
  id TEXT PRIMARY KEY, kind TEXT NOT NULL CHECK(kind IN ('technical','editorial')),
  local_date TEXT NOT NULL, scheduled_at TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending','running','retry','report_pending','sending','completed','delivery_uncertain')),
  lease_token TEXT, lease_until TEXT, attempts INTEGER NOT NULL DEFAULT 0,
  next_attempt_at TEXT, result_json TEXT, last_error TEXT,
  created_at TEXT NOT NULL, updated_at TEXT NOT NULL, UNIQUE(kind,local_date)
);
CREATE INDEX IF NOT EXISTS idx_maintenance_controls_due ON maintenance_controls(kind,status,scheduled_at,next_attempt_at);
CREATE TABLE IF NOT EXISTS maintenance_editorial_checks (
  content_id TEXT NOT NULL, locale TEXT NOT NULL, fingerprint TEXT NOT NULL,
  result_json TEXT NOT NULL, checked_at TEXT NOT NULL,
  PRIMARY KEY(content_id,locale)
);
