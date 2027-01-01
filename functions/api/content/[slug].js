import { cleanText, json, readBody, requireSession, sameOrigin } from "../../_lib/auth.js";

export async function onRequestGet(context) {
  const slug = cleanText(context.params.slug, 160);
  const requestedLocale = new URL(context.request.url).searchParams.get("lang");
  const locale = ["fr", "en", "ar", "es", "pt"].includes(requestedLocale) ? requestedLocale : "fr";
  const translationTable = locale === "es" || locale === "pt" ? "content_translations_extra" : "content_translations";
  const translationFields = translationTable === "content_translations" ? "locale,title,excerpt,body,summary,ai_disclosure" : "locale,title,excerpt,body,summary,'' AS ai_disclosure";
  const item = await context.env.DB.prepare("SELECT id,slug,type,title,excerpt,body,summary,category,author_name,cover_url,media_url,transcript,subtitles_url,fact_check_status,sponsored,sponsor_name,published_at,updated_at,source_language FROM content_items WHERE slug=? AND status='published' AND published_at<=?").bind(slug, new Date().toISOString()).first();
  if (!item) return json({ error: "Contenu introuvable." }, 404);
  const [translation, sources, tags, timeline, reactions, comments, related, media] = await Promise.all([
    locale === (item.source_language || 'fr') ? Promise.resolve(null) :
      context.env.DB.prepare(`SELECT ${translationFields} FROM ${translationTable} WHERE content_id=? AND locale=? AND EXISTS(SELECT 1 FROM content_translation_status s WHERE s.content_id=${translationTable}.content_id AND s.locale=${translationTable}.locale AND s.status='ready')`).bind(item.id, locale).first(),
    context.env.DB.prepare("SELECT label,url,publisher,published_at FROM content_sources WHERE content_id=? ORDER BY created_at").bind(item.id).all(),
    context.env.DB.prepare("SELECT t.slug,t.name FROM tags t JOIN content_tags ct ON ct.tag_id=t.id WHERE ct.content_id=? ORDER BY t.name").bind(item.id).all(),
    context.env.DB.prepare("SELECT event_date,title,description FROM content_timeline_events WHERE content_id=? ORDER BY position,event_date").bind(item.id).all(),
    context.env.DB.prepare("SELECT reaction,COUNT(*) AS count FROM reactions WHERE content_id=? GROUP BY reaction").bind(item.id).all(),
    context.env.DB.prepare("SELECT c.id,c.body,c.parent_id,c.created_at,c.edited_at,u.name,COUNT(DISTINCT cl.user_id) AS likes FROM comments c JOIN users u ON u.id=c.user_id LEFT JOIN comment_likes cl ON cl.comment_id=c.id WHERE c.content_id=? AND c.status='approved' AND c.visibility='visible' AND c.deleted_at IS NULL GROUP BY c.id ORDER BY c.created_at ASC LIMIT 50").bind(item.id).all(),
    context.env.DB.prepare("SELECT DISTINCT r.slug,r.type,r.title,r.excerpt,r.category,r.published_at FROM content_items r JOIN content_tags rt ON rt.content_id=r.id JOIN content_tags current ON current.tag_id=rt.tag_id WHERE current.content_id=? AND r.id<>? AND r.status='published' ORDER BY r.published_at DESC LIMIT 4").bind(item.id, item.id).all(),
    context.env.DB.prepare("SELECT position,after_paragraph,url,caption,alt_text,credit FROM content_media WHERE content_id=? ORDER BY position ASC LIMIT 2").bind(item.id).all().catch(() => ({ results: [] }))
  ]);
  if (locale !== (item.source_language || 'fr') && !translation) return json({ error: "Traduction indisponible.", locale }, 409);
  return json({ item: translation ? { ...item, ...translation } : item, locale, sources: sources.results || [], tags: tags.results || [], timeline: timeline.results || [], reactions: reactions.results || [], comments: comments.results || [], related: related.results || [], media: media.results || [] });
}

export async function onRequestPost(context) {
  if (!sameOrigin(context.request)) return json({ error: "Origine refusée." }, 403);
  const slug = cleanText(context.params.slug, 160);
  const item = await context.env.DB.prepare("SELECT id FROM content_items WHERE slug=? AND status='published'").bind(slug).first();
  if (!item) return json({ error: "Contenu introuvable." }, 404);
  const session = await requireSession(context);
  const now = new Date().toISOString();
  const body = await readBody(context.request).catch(() => ({}));
  const cookie = context.request.headers.get("cookie") || "";
  const savedVisitor = cookie.split(/;\s*/).find((part) => part.startsWith("tamusni_visitor="))?.slice(16) || "";
  const visitorId = /^[0-9a-f-]{36}$/i.test(savedVisitor) ? savedVisitor : crypto.randomUUID();
  const actorKey = session ? `u:${session.sub}` : `v:${visitorId}`;
  const responseHeaders = savedVisitor || session ? {} : { "Set-Cookie": `tamusni_visitor=${visitorId}; Path=/; HttpOnly; Secure; SameSite=Lax; Max-Age=31536000` };
  let liked = false;

  if (body.action === "like") {
    const existing = await context.env.DB.prepare("SELECT 1 AS found FROM content_likes WHERE actor_key=? AND content_id=?").bind(actorKey, item.id).first();
    if (existing) {
      await context.env.DB.prepare("DELETE FROM content_likes WHERE actor_key=? AND content_id=?").bind(actorKey, item.id).run();
    } else {
      await context.env.DB.prepare("INSERT INTO content_likes(actor_key,content_id,user_id,created_at) VALUES(?,?,?,?)").bind(actorKey, item.id, session?.sub || null, now).run();
      liked = true;
    }
  } else {
    const uniqueView = await context.env.DB.prepare("INSERT OR IGNORE INTO content_unique_views(actor_key,content_id,user_id,first_viewed_at) VALUES(?,?,?,?)").bind(actorKey, item.id, session?.sub || null, now).run();
    if (Number(uniqueView.meta?.changes || 0) > 0) {
      await context.env.DB.prepare("INSERT INTO content_views(id,content_id,user_id,viewed_at) VALUES(?,?,?,?)").bind(crypto.randomUUID(), item.id, session?.sub || null, now).run();
    }
    liked = Boolean(await context.env.DB.prepare("SELECT 1 AS found FROM content_likes WHERE actor_key=? AND content_id=?").bind(actorKey, item.id).first());
  }

  if (session && body.action !== "like") {
    const progress = Math.min(Math.max(Number(body.progress) || 0, 0), 100);
    await context.env.DB.prepare("INSERT INTO reading_history(user_id,content_id,progress,last_read_at) VALUES(?,?,?,?) ON CONFLICT(user_id,content_id) DO UPDATE SET progress=excluded.progress,last_read_at=excluded.last_read_at").bind(session.sub, item.id, progress, now).run();
  }
  const [views, likes] = await Promise.all([
    context.env.DB.prepare("SELECT COUNT(*) AS count FROM content_unique_views WHERE content_id=?").bind(item.id).first(),
    context.env.DB.prepare("SELECT COUNT(*) AS count FROM content_likes WHERE content_id=?").bind(item.id).first()
  ]);
  return json({ ok: true, liked, views: Number(views?.count || 0), likes: Number(likes?.count || 0) }, 200, responseHeaders);
}
