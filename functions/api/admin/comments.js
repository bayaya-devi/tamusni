import { cleanText, json, readBody, requireAdmin, sameOrigin } from "../../_lib/auth.js";

const moderationStatuses = new Set(["pending", "approved", "rejected", "reported"]);
const visibilityActions = new Set(["hide", "delete", "restore", "suspend_user"]);

export async function onRequestGet(context) {
  const admin = await requireAdmin(context); if (!admin) return json({ error: "Accès réservé à l’administration." }, 403);
  const url = new URL(context.request.url), status = cleanText(url.searchParams.get("status"), 20), query = cleanText(url.searchParams.get("q"), 120);
  const page = Math.max(1, Math.min(100000, Math.floor(Number(url.searchParams.get('page')) || 1)));
  const where = ["1=1"], binds = [];
  if (status === 'reported') { where.push("(c.status='reported' OR EXISTS (SELECT 1 FROM comment_reports r WHERE r.comment_id=c.id AND r.status='open'))"); }
  else if (moderationStatuses.has(status)) { where.push("c.status=?"); binds.push(status); }
  else if (status !== 'all') { where.push("(c.status IN ('pending','reported') OR EXISTS (SELECT 1 FROM comment_reports r WHERE r.comment_id=c.id AND r.status='open'))"); }
  if (query) { where.push("(c.body LIKE ? OR u.name LIKE ? OR cnt.title LIKE ?)"); const q=`%${query}%`; binds.push(q,q,q); }
  const result = await context.env.DB.prepare(`SELECT c.id,c.content_id,c.parent_id,c.body,c.status,c.visibility,c.created_at,c.updated_at,c.report_count,u.name,cnt.title,cnt.slug FROM comments c JOIN users u ON u.id=c.user_id JOIN content_items cnt ON cnt.id=c.content_id WHERE ${where.join(" AND ")} ORDER BY c.created_at DESC,c.id DESC LIMIT 51 OFFSET ?`).bind(...binds,(page-1)*50).all();
  const rows=result.results||[];
  return json({ items: rows.slice(0,50), page, hasMore:rows.length>50 });
}

export async function onRequestPatch(context) {
  if (!sameOrigin(context.request)) return json({ error: "Origine refusée." }, 403);
  const admin = await requireAdmin(context); if (!admin) return json({ error: "Accès réservé à l’administration." }, 403);
  const body = await readBody(context.request), id = cleanText(body.id, 160), status = cleanText(body.status, 20), action = cleanText(body.action, 20), reason = cleanText(body.reason, 1000);
  if (!id || (!moderationStatuses.has(status) && !visibilityActions.has(action))) return json({ error: "Modification invalide." }, 400);
  const now = new Date().toISOString();
  if (action === "suspend_user") {
    const userId = cleanText(body.userId, 160), until = cleanText(body.until, 40);
    if (!userId || !until || !Number.isFinite(Date.parse(until)) || Date.parse(until) <= Date.now()) return json({ error: "Suspension invalide." }, 400);
    await context.env.DB.prepare("INSERT INTO comment_suspensions(user_id,suspended_until,reason,created_at,updated_at) VALUES(?,?,?,?,?) ON CONFLICT(user_id) DO UPDATE SET suspended_until=excluded.suspended_until,reason=excluded.reason,updated_at=excluded.updated_at").bind(userId, until, reason, now, now).run();
    await context.env.DB.prepare("INSERT INTO admin_audit_log(id,admin_user_id,action,target_type,target_id,metadata,created_at) VALUES(?,?,?,?,?,?,?)").bind(crypto.randomUUID(),admin.sub,"comment.suspend","user",userId,JSON.stringify({until,reason}),now).run();
    return json({ ok: true });
  }
  if (moderationStatuses.has(status)) await context.env.DB.prepare("UPDATE comments SET status=?,updated_at=? WHERE id=?").bind(status, now, id).run();
  if (visibilityActions.has(action)) {
    const visibility = action === "hide" ? "hidden" : action === "delete" ? "deleted" : "visible";
    await context.env.DB.prepare("UPDATE comments SET visibility=?,status=CASE WHEN ?='visible' THEN 'approved' ELSE status END,deleted_at=CASE WHEN ?='deleted' THEN ? ELSE NULL END,updated_at=? WHERE id=?").bind(visibility, visibility, visibility, visibility === "deleted" ? now : null, now, id).run();
    await context.env.DB.prepare("UPDATE comment_reports SET status='closed' WHERE comment_id=? AND status IN ('open','reviewing')").bind(id).run();
  }
  await context.env.DB.prepare("INSERT INTO comment_moderation_actions(id,comment_id,admin_user_id,action,reason,created_at) VALUES(?,?,?,?,?,?)").bind(crypto.randomUUID(), id, admin.sub, status || action, reason, now).run();
  await context.env.DB.prepare("INSERT INTO admin_audit_log(id,admin_user_id,action,target_type,target_id,metadata,created_at) VALUES(?,?,?,?,?,?,?)").bind(crypto.randomUUID(),admin.sub,"comment.moderate","comment",id,JSON.stringify({status,action,reason}),now).run();
  return json({ ok: true });
}
