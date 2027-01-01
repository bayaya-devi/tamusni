import { newsletterClock, newsletterLocalDateTimeToUtc } from "./newsletter-core.js";

export const CONTROL_START = "2027-01-03";
export const CONTROL_ZONE = "Africa/Casablanca";
export const CONTROL_HOURS = { technical: 3, editorial: 4 };
export const CONTROL_LOCALES = ["fr", "ar", "en", "es", "pt"];

export function addControlDays(date, days) {
  const value = new Date(date + "T12:00:00Z");
  value.setUTCDate(value.getUTCDate() + days);
  return value.toISOString().slice(0, 10);
}
export function controlOccurrences(kind, after, now = new Date()) {
  if (!(kind in CONTROL_HOURS)) throw new Error("INVALID_CONTROL_KIND");
  const local = newsletterClock(now, CONTROL_ZONE).date;
  const results = [];
  let day = after ? addControlDays(after, kind === "editorial" ? 7 : 1) : CONTROL_START;
  if (day < CONTROL_START) day = CONTROL_START;
  for (let n = 0; day <= local && n < 400; n++, day = addControlDays(day, kind === "editorial" ? 7 : 1)) {
    const scheduled = newsletterLocalDateTimeToUtc(day, CONTROL_HOURS[kind], 0, CONTROL_ZONE);
    if (scheduled > now) break;
    results.push({ day, scheduled: scheduled.toISOString() });
  }
  return results;
}
export async function scheduleControls(db, kind, now = new Date()) {
  const last = await db.prepare("SELECT MAX(local_date) AS day FROM maintenance_controls WHERE kind=?").bind(kind).first();
  const due = controlOccurrences(kind, last?.day, now);
  const stamp = now.toISOString();
  for (let offset=0;offset<due.length;offset+=50) await db.batch(due.slice(offset,offset+50).map(({day, scheduled}) =>
    db.prepare("INSERT OR IGNORE INTO maintenance_controls(id,kind,local_date,scheduled_at,created_at,updated_at) VALUES(?,?,?,?,?,?)")
      .bind(kind + ":" + day, kind, day, scheduled, stamp, stamp)));
}
export async function recoverControls(db, kind, now=new Date()) {
  const stamp=now.toISOString();
  await db.prepare("UPDATE maintenance_controls SET status='delivery_uncertain',lease_token=NULL,lease_until=NULL,last_error='DELIVERY_INTERRUPTED',updated_at=? WHERE kind=? AND status='sending' AND lease_until<?").bind(stamp,kind,stamp).run();
  await db.prepare("UPDATE maintenance_controls SET status='retry',lease_token=NULL,lease_until=NULL,updated_at=? WHERE kind=? AND status='running' AND lease_until<?").bind(stamp,kind,stamp).run();
}
export async function claimControl(db, kind, now = new Date()) {
  await scheduleControls(db, kind, now);
  await recoverControls(db,kind,now);
  const stamp = now.toISOString(), token = crypto.randomUUID();
  const expiry = new Date(now.getTime() + 3 * 3600000).toISOString();
  // Expired delivery is ambiguous: never send a second copy automatically.
  // Only one running or reporting lease per kind, including overlapping wake-ups.
  return db.prepare(`UPDATE maintenance_controls SET
    status=CASE WHEN status='report_pending' THEN 'sending' ELSE 'running' END,
    lease_token=?,lease_until=?,attempts=attempts+1,updated_at=?
    WHERE id=(SELECT id FROM maintenance_controls WHERE kind=? AND status IN ('pending','retry','report_pending')
      AND (next_attempt_at IS NULL OR next_attempt_at<=?) ORDER BY local_date LIMIT 1)
    AND NOT EXISTS(SELECT 1 FROM maintenance_controls WHERE kind=? AND status IN ('running','sending'))
    RETURNING *`).bind(token, expiry, stamp, kind, stamp, kind).first();
}
export async function controlLease(db, id, token, status = "running") {
  return db.prepare("SELECT * FROM maintenance_controls WHERE id=? AND lease_token=? AND status=? AND lease_until>?")
    .bind(id, token, status, new Date().toISOString()).first();
}
export async function fingerprint(value) {
  const bytes = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(JSON.stringify(value)));
  return [...new Uint8Array(bytes)].map(x => x.toString(16).padStart(2,"0")).join("");
}
