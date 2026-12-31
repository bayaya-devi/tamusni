import { cleanText, json, readBody, requireSession, sameOrigin } from "../_lib/auth.js";
import { consumeRateLimit, rateLimitResponse } from "../_lib/account-security.js";

const safeLanguage = value => ["fr", "en", "ar", "es", "pt"].includes(value) ? value : "fr";
async function getComment(context, id) { return context.env.DB.prepare("SELECT c.id,c.user_id,c.content_id,c.parent_id,c.body,c.status,c.visibility,c.language,c.created_at,c.updated_at,c.edited_at,c.deleted_at,u.name,COUNT(DISTINCT cl.user_id) AS likes FROM comments c JOIN users u ON u.id=c.user_id LEFT JOIN comment_likes cl ON cl.comment_id=c.id WHERE c.id=? GROUP BY c.id").bind(id).first(); }

export async function onRequestGet(context) {
  const url = new URL(context.request.url), contentId = cleanText(url.searchParams.get("contentId"), 160);
  if (!contentId) return json({ error: "Contenu requis." }, 400);
  const page = Math.max(1, Math.floor(Number(url.searchParams.get("page")) || 1)), limit = 5, offset = (page - 1) * limit;
  const parent = cleanText(url.searchParams.get("parentId"), 160);
  const condition = parent ? "c.parent_id=?" : "c.parent_id IS NULL";
  const bindings = parent ? [contentId,parent] : [contentId];
  const session = context.request.headers.has("cookie") ? await requireSession(context) : null;
  const [items, total] = await Promise.all([
    context.env.DB.prepare(`SELECT c.id,c.content_id,c.parent_id,c.body,c.language,c.created_at,c.updated_at,c.edited_at,u.name,CASE WHEN c.user_id=? THEN 1 ELSE 0 END AS owned,(SELECT COUNT(*) FROM comment_likes WHERE comment_id=c.id) AS likes,(SELECT COUNT(*) FROM comments r WHERE r.parent_id=c.id AND r.status='approved' AND r.visibility='visible' AND r.deleted_at IS NULL) AS replies FROM comments c JOIN users u ON u.id=c.user_id WHERE c.content_id=? AND ${condition} AND c.status='approved' AND c.visibility='visible' AND c.deleted_at IS NULL ORDER BY c.created_at ASC,c.id ASC LIMIT ? OFFSET ?`).bind(session?.sub || '',...bindings,limit,offset).all(),
    context.env.DB.prepare(`SELECT COUNT(*) AS count FROM comments c WHERE c.content_id=? AND ${condition} AND c.status='approved' AND c.visibility='visible' AND c.deleted_at IS NULL`).bind(...bindings).first()
  ]);
  return json({ items: items.results || [], page, limit, total: Number(total?.count || 0) });
}

export async function onRequestPost(context) {
  if (!sameOrigin(context.request)) return json({ error: "Origine refusée." }, 403);
  const session = await requireSession(context); if (!session) return json({ error: "Connexion requise." }, 401);
  const rate = await consumeRateLimit(context, "comment", session.sub); if (!rate.allowed) return rateLimitResponse(rate);
  const body = await readBody(context.request);
  if (body.action === "like") {
    const commentId = cleanText(body.commentId, 160), comment = await getComment(context, commentId);
    if (!comment || comment.status !== "approved" || comment.visibility !== 'visible' || comment.deleted_at) return json({ error: "Commentaire introuvable." }, 404);
    const existing = await context.env.DB.prepare("SELECT 1 FROM comment_likes WHERE comment_id=? AND user_id=?").bind(commentId, session.sub).first();
    if (existing) await context.env.DB.prepare("DELETE FROM comment_likes WHERE comment_id=? AND user_id=?").bind(commentId, session.sub).run();
    else await context.env.DB.prepare("INSERT INTO comment_likes(comment_id,user_id,created_at) VALUES(?,?,?)").bind(commentId, session.sub, new Date().toISOString()).run();
    const count = await context.env.DB.prepare("SELECT COUNT(*) AS count FROM comment_likes WHERE comment_id=?").bind(commentId).first();
    return json({ ok: true, liked: !existing, likes: Number(count?.count || 0) });
  }
  const contentId = cleanText(body.contentId, 160), comment = cleanText(body.body, 2000), parentId = cleanText(body.parentId, 160) || null, language = safeLanguage(body.language);
  if (!contentId || comment.length < 3) return json({ error: "Commentaire invalide." }, 400);
  const exists = await context.env.DB.prepare("SELECT id FROM content_items WHERE id=? AND status='published' AND published_at<=?").bind(contentId, new Date().toISOString()).first();
  if (!exists) return json({ error: "Contenu introuvable." }, 404);
  const suspension = await context.env.DB.prepare("SELECT suspended_until FROM comment_suspensions WHERE user_id=?").bind(session.sub).first();
  if (suspension && Date.parse(suspension.suspended_until) > Date.now()) return json({ error: "Votre droit de commenter est temporairement suspendu." }, 403);
  if (parentId && !await context.env.DB.prepare("SELECT id FROM comments WHERE id=? AND content_id=? AND status='approved' AND visibility='visible' AND deleted_at IS NULL").bind(parentId, contentId).first()) return json({ error: "Réponse introuvable." }, 404);
  if (await context.env.DB.prepare("SELECT id FROM comments WHERE user_id=? AND content_id=? AND body=? AND created_at>=?").bind(session.sub, contentId, comment, new Date(Date.now() - 10 * 60_000).toISOString()).first()) return json({ error: "Ce commentaire a déjà été envoyé." }, 409);
  const now = new Date().toISOString(), id = crypto.randomUUID();
  await context.env.DB.prepare("INSERT INTO comments(id,content_id,user_id,parent_id,body,status,language,created_at,updated_at) VALUES(?,?,?,?,?,?,?,?,?)").bind(id, contentId, session.sub, parentId, comment, "approved", language, now, now).run();
  if (parentId) { const parent = await context.env.DB.prepare("SELECT user_id FROM comments WHERE id=?").bind(parentId).first(); const story = await context.env.DB.prepare("SELECT slug FROM content_items WHERE id=?").bind(contentId).first(); if (parent && parent.user_id !== session.sub) await context.env.DB.prepare("INSERT INTO notifications(id,user_id,title,url,created_at) VALUES(?,?,?,?,?)").bind(crypto.randomUUID(), parent.user_id, "Nouvelle réponse à votre commentaire", `/articles/${story?.slug || ''}`, now).run(); }
  return json({ ok: true, id, status: "approved" }, 201);
}

export async function onRequestPatch(context) {
  if (!sameOrigin(context.request)) return json({ error: "Origine refusée." }, 403);
  const session = await requireSession(context); if (!session) return json({ error: "Connexion requise." }, 401);
  const body = await readBody(context.request), id = cleanText(body.id, 160), next = cleanText(body.body, 2000), comment = await getComment(context, id);
  if (!id || next.length < 3) return json({ error: "Commentaire invalide." }, 400);
  if (!comment || comment.user_id !== session.sub || comment.deleted_at) return json({ error: "Commentaire introuvable." }, 404);
  if (Date.now() - Date.parse(comment.created_at) > 24 * 60 * 60_000) return json({ error: "La période de modification est dépassée." }, 409);
  const now = new Date().toISOString(); await context.env.DB.prepare("UPDATE comments SET body=?,status='approved',updated_at=?,edited_at=? WHERE id=? AND user_id=?").bind(next, now, now, id, session.sub).run(); return json({ ok: true, status: "approved" });
}

export async function onRequestDelete(context) {
  if (!sameOrigin(context.request)) return json({ error: "Origine refusée." }, 403);
  const session = await requireSession(context); if (!session) return json({ error: "Connexion requise." }, 401);
  const body = await readBody(context.request), id = cleanText(body.id, 160), comment = await getComment(context, id);
  if (!comment || comment.user_id !== session.sub) return json({ error: "Commentaire introuvable." }, 404);
  const now = new Date().toISOString(); await context.env.DB.prepare("UPDATE comments SET body='',deleted_at=?,updated_at=?,status='rejected' WHERE id=? AND user_id=?").bind(now, now, id, session.sub).run(); return json({ ok: true });
}
