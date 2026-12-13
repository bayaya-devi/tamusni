import { cleanText, json, readBody, requireAdmin, sameOrigin } from "../../_lib/auth.js";
import { notifyContentSubscribers } from "../../_lib/push.js";
import { initialTranslationStatuses, normalizeSourceLanguage, translationsAreReady } from "../../_lib/translation-policy.js";
const types = new Set(["article", "brief", "video", "interview", "podcast"]);
const statuses = new Set(["draft", "review", "scheduled", "published", "archived"]);
const checks = new Set(["verified", "context", "correction", "opinion"]);
const httpsUrl = (value) => /^https:\/\//i.test(String(value || "")) ? String(value) : null;
const slugify = (value) => cleanText(value,160).toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g,"").replace(/[^a-z0-9-]/g,"-").replace(/-+/g,"-").replace(/^-|-$/g,"");
const publishable = (item, hasSource) => {
  if (!['published','scheduled'].includes(item.status)) return null;
  if (!item.title || item.title.length < 12 || !item.excerpt || item.excerpt.length < 60) return "Un titre précis et un résumé substantiel sont requis avant publication.";
  if (['article','brief'].includes(item.type)) {
    const minimum = item.type === 'brief' ? 250 : 900;
    if (!item.body || item.body.length < minimum) return `Le texte est insuffisant pour un contenu de type ${item.type}.`;
    if (!hasSource) return "Au moins une source HTTPS identifiable est requise avant publication.";
  }
  if (item.type === 'video' && !item.media_url) return "Une vidéo réelle est requise avant publication.";
  if (item.type === 'interview' && !item.body && !item.media_url) return "Une interview réelle, écrite ou filmée, est requise avant publication.";
  return null;
};

async function audit(context, admin, action, targetId, metadata = {}) {
  await context.env.DB.prepare("INSERT INTO admin_audit_log(id,admin_user_id,action,target_type,target_id,metadata,created_at) VALUES(?,?,?,?,?,?,?)").bind(crypto.randomUUID(),admin.sub,action,"content",targetId,JSON.stringify(metadata),new Date().toISOString()).run();
}
async function replaceTags(context, id, rawTags) {
  await context.env.DB.prepare("DELETE FROM content_tags WHERE content_id=?").bind(id).run();
  const names = String(rawTags || "").split(",").map((tag) => cleanText(tag,60)).filter(Boolean).slice(0,10);
  for (const name of names) {
    const slug = slugify(name); if (!slug) continue;
    await context.env.DB.prepare("INSERT OR IGNORE INTO tags(id,slug,name) VALUES(?,?,?)").bind(crypto.randomUUID(),slug,name).run();
    const tag = await context.env.DB.prepare("SELECT id FROM tags WHERE slug=?").bind(slug).first();
    if (tag) await context.env.DB.prepare("INSERT OR IGNORE INTO content_tags(content_id,tag_id) VALUES(?,?)").bind(id,tag.id).run();
  }
}
async function replaceSource(context, id, body, now) {
  await context.env.DB.prepare("DELETE FROM content_sources WHERE content_id=?").bind(id).run();
  const url = httpsUrl(body.sourceUrl); const label = cleanText(body.sourceLabel,200);
  if (url && label) await context.env.DB.prepare("INSERT INTO content_sources(id,content_id,label,url,publisher,created_at) VALUES(?,?,?,?,?,?)").bind(crypto.randomUUID(),id,label,url,cleanText(body.sourcePublisher,120),now).run();
}
function editorialMedia(raw) {
  if (!Array.isArray(raw)) return [];
  return raw.slice(0, 2).map((entry, index) => ({
    position: index + 1,
    afterParagraph: Math.max(1, Math.min(80, Number(entry?.afterParagraph) || 3 + index * 4)),
    url: httpsUrl(entry?.url),
    caption: cleanText(entry?.caption, 360),
    altText: cleanText(entry?.altText, 240),
    credit: cleanText(entry?.credit, 180)
  })).filter((entry) => entry.url);
}
async function replaceEditorialMedia(context, id, rawMedia, now) {
  await context.env.DB.prepare("DELETE FROM content_media WHERE content_id=?").bind(id).run();
  for (const media of editorialMedia(rawMedia)) {
    await context.env.DB.prepare("INSERT INTO content_media(id,content_id,position,after_paragraph,url,caption,alt_text,credit,created_at,updated_at) VALUES(?,?,?,?,?,?,?,?,?,?)").bind(crypto.randomUUID(), id, media.position, media.afterParagraph, media.url, media.caption || null, media.altText || null, media.credit || null, now, now).run();
  }
}
async function replaceTranslationStatuses(context, id, sourceLanguage, now) {
  const current = await context.env.DB.prepare("SELECT locale,status FROM content_translation_status WHERE content_id=?").bind(id).all();
  const existing = new Map((current.results || []).map(row => [row.locale, row.status]));
  const writes = initialTranslationStatuses(sourceLanguage).map(entry => context.env.DB.prepare("INSERT INTO content_translation_status(content_id,locale,status,error_code,updated_at) VALUES(?,?,?,?,?) ON CONFLICT(content_id,locale) DO UPDATE SET status=CASE WHEN content_translation_status.status='ready' THEN 'ready' ELSE excluded.status END,error_code=CASE WHEN content_translation_status.status='ready' THEN NULL ELSE excluded.error_code END,updated_at=excluded.updated_at").bind(id, entry.locale, existing.get(entry.locale) === 'ready' ? 'ready' : entry.status, null, now));
  if (writes.length) await context.env.DB.batch(writes);
}
async function translationsReady(context, id) {
  const rows = await context.env.DB.prepare("SELECT locale,status FROM content_translation_status WHERE content_id=?").bind(id).all();
  return translationsAreReady(rows.results || []);
}

export async function onRequestGet(context) {
  if (!await requireAdmin(context)) return json({ error: "Accès réservé à l’administration." }, 403);
  const id = cleanText(new URL(context.request.url).searchParams.get("id"),160);
  if (id) {
    const item = await context.env.DB.prepare("SELECT * FROM content_items WHERE id=?").bind(id).first();
    if (!item) return json({ error: "Contenu introuvable." }, 404);
    const [sources,tags,media,translationStatuses] = await Promise.all([
      context.env.DB.prepare("SELECT label,url,publisher FROM content_sources WHERE content_id=? ORDER BY created_at").bind(id).all(),
      context.env.DB.prepare("SELECT t.name FROM tags t JOIN content_tags ct ON ct.tag_id=t.id WHERE ct.content_id=? ORDER BY t.name").bind(id).all(),
      context.env.DB.prepare("SELECT position,after_paragraph,url,caption,alt_text,credit FROM content_media WHERE content_id=? ORDER BY position").bind(id).all().catch(() => ({ results: [] })),
      context.env.DB.prepare("SELECT locale,status,error_code,updated_at FROM content_translation_status WHERE content_id=? ORDER BY locale").bind(id).all()
    ]);
    return json({ item, sources: sources.results || [], tags: tags.results || [], media: media.results || [], translationStatuses: translationStatuses.results || [] });
  }
  const result = await context.env.DB.prepare("SELECT id,slug,type,status,title,category,author_name,fact_check_status,sponsored,published_at,scheduled_at,updated_at FROM content_items ORDER BY updated_at DESC LIMIT 100").all();
  return json({ items: result.results || [] });
}

export async function onRequestPost(context) {
  if (!sameOrigin(context.request)) return json({ error: "Origine refusée." }, 403);
  const admin = await requireAdmin(context); if (!admin) return json({ error: "Accès réservé à l’administration." }, 403);
  const body = await readBody(context.request); const title = cleanText(body.title,240); const slug = slugify(body.slug); const now = new Date().toISOString();
  const type = types.has(body.type) ? body.type : "article"; const status = statuses.has(body.status) ? body.status : "draft"; const sourceLanguage = normalizeSourceLanguage(body.sourceLanguage);
  if (title.length < 5 || slug.length < 3) return json({ error: "Titre ou URL invalide." }, 400);
  if(['published','scheduled'].includes(status)) return json({error:"Créez d’abord le contenu source : les cinq versions doivent être prêtes avant publication."},409);
  const candidate={title,type,status,excerpt:cleanText(body.excerpt,500),body:cleanText(body.body,15000),media_url:httpsUrl(body.mediaUrl)};
  const qualityError=publishable(candidate,Boolean(httpsUrl(body.sourceUrl)&&cleanText(body.sourceLabel,200)));
  if(qualityError)return json({error:qualityError},400);
  const id = crypto.randomUUID();
  try {
    await context.env.DB.prepare("INSERT INTO content_items(id,slug,type,status,title,excerpt,body,summary,category,author_name,cover_url,media_url,transcript,subtitles_url,fact_check_status,sponsored,sponsor_name,published_at,scheduled_at,created_at,updated_at,source_language) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)").bind(id,slug,type,status,title,cleanText(body.excerpt,500),cleanText(body.body,15000),cleanText(body.summary,1000),cleanText(body.category,80)||"Actualité",cleanText(body.authorName,100)||"Rédaction TAMUSNI",httpsUrl(body.coverUrl),httpsUrl(body.mediaUrl),cleanText(body.transcript,15000),httpsUrl(body.subtitlesUrl),checks.has(body.factCheckStatus)?body.factCheckStatus:"verified",body.sponsored?1:0,cleanText(body.sponsorName,100)||null,status==="published"?(body.publishedAt||now):null,status==="scheduled"?(body.scheduledAt||null):null,now,now,sourceLanguage).run();
    await replaceTranslationStatuses(context,id,sourceLanguage,now);
    if(status==="scheduled")await context.env.DB.prepare("INSERT INTO admin_notifications(id,type,title,body,target_url,target_type,target_id,created_at) VALUES(?,?,?,?,?,?,?,?)").bind(crypto.randomUUID(),"content","Contenu programmé",`Publication prévue : ${title}`,"/admin/#content","content",id,now).run();
    await replaceSource(context,id,body,now); await replaceTags(context,id,body.tags); await replaceEditorialMedia(context,id,body.media,now); await audit(context,admin,"content.create",id,{slug,status});
    if (status === "published") {
      await context.env.DB.prepare("INSERT INTO notifications(id,user_id,title,url,created_at) SELECT lower(hex(randomblob(16))),user_id,?,?,? FROM topic_subscriptions WHERE LOWER(topic)=LOWER(?)").bind(`Nouveau contenu : ${title}`,`/articles/${slug}`,now,cleanText(body.category,80)||"Actualité").run();
      notifyContentSubscribers(context, cleanText(body.category,80)||"Actualité", slug, title);
    }
    return json({ ok:true,id,slug },201);
  } catch { return json({ error: "Cette URL est déjà utilisée." }, 409); }
}

export async function onRequestPatch(context) {
  if (!sameOrigin(context.request)) return json({ error: "Origine refusée." }, 403);
  const admin = await requireAdmin(context); if (!admin) return json({ error: "Accès réservé à l’administration." }, 403);
  const body = await readBody(context.request); const id = cleanText(body.id,160); const existing = id ? await context.env.DB.prepare("SELECT * FROM content_items WHERE id=?").bind(id).first() : null;
  if (!existing) return json({ error: "Contenu introuvable." }, 404);
  const now = new Date().toISOString();
  if (body.action === "update") {
    await context.env.DB.prepare("INSERT INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) VALUES(?,?,?,?,?)").bind(crypto.randomUUID(),id,admin.sub,JSON.stringify(existing),now).run();
    const title=cleanText(body.title,240), slug=slugify(body.slug), type=types.has(body.type)?body.type:existing.type, status=statuses.has(body.status)?body.status:existing.status, sourceLanguage=normalizeSourceLanguage(body.sourceLanguage||existing.source_language);
    if(title.length<5||slug.length<3)return json({error:"Titre ou URL invalide."},400);
    if(['published','scheduled'].includes(status) && !await translationsReady(context,id)) return json({error:"Les cinq versions linguistiques doivent être prêtes avant publication."},409);
    const candidate={title,type,status,excerpt:cleanText(body.excerpt,500),body:cleanText(body.body,15000),media_url:httpsUrl(body.mediaUrl)};
    const qualityError=publishable(candidate,Boolean(httpsUrl(body.sourceUrl)&&cleanText(body.sourceLabel,200)));
    if(qualityError)return json({error:qualityError},400);
    try {
      await context.env.DB.prepare("UPDATE content_items SET slug=?,type=?,status=?,title=?,excerpt=?,body=?,summary=?,category=?,author_name=?,cover_url=?,media_url=?,transcript=?,subtitles_url=?,fact_check_status=?,sponsored=?,sponsor_name=?,published_at=?,scheduled_at=?,updated_at=?,source_language=? WHERE id=?").bind(slug,type,status,title,cleanText(body.excerpt,500),cleanText(body.body,15000),cleanText(body.summary,1000),cleanText(body.category,80)||"Actualité",cleanText(body.authorName,100)||"Rédaction TAMUSNI",httpsUrl(body.coverUrl),httpsUrl(body.mediaUrl),cleanText(body.transcript,15000),httpsUrl(body.subtitlesUrl),checks.has(body.factCheckStatus)?body.factCheckStatus:"verified",body.sponsored?1:0,cleanText(body.sponsorName,100)||null,status==="published"?(existing.published_at||now):existing.published_at,status==="scheduled"?(body.scheduledAt||existing.scheduled_at):null,now,sourceLanguage,id).run();
      await replaceTranslationStatuses(context,id,sourceLanguage,now);
      if(status==="scheduled"&&existing.status!=="scheduled")await context.env.DB.prepare("INSERT INTO admin_notifications(id,type,title,body,target_url,target_type,target_id,created_at) VALUES(?,?,?,?,?,?,?,?)").bind(crypto.randomUUID(),"content","Contenu programmé",`Publication prévue : ${title}`,"/admin/#content","content",id,now).run();
      await replaceSource(context,id,body,now); await replaceTags(context,id,body.tags); await replaceEditorialMedia(context,id,body.media,now); await audit(context,admin,"content.update",id,{slug,status});
      return json({ok:true,slug});
    } catch { return json({error:"Cette URL est déjà utilisée."},409); }
  }
  const status=statuses.has(body.status)?body.status:null; if(!status)return json({error:"Modification invalide."},400);
  const source=await context.env.DB.prepare("SELECT COUNT(*) AS count FROM content_sources WHERE content_id=? AND url LIKE 'https://%'").bind(id).first();
  const qualityError=publishable({...existing,status},Number(source?.count||0)>0);
  if(qualityError)return json({error:qualityError},400);
  if(['published','scheduled'].includes(status) && !await translationsReady(context,id)) return json({error:"Les cinq versions linguistiques doivent être prêtes avant publication."},409);
  const publishedAt=status==="published"?(body.publishedAt||existing.published_at||now):existing.published_at; const scheduledAt=status==="scheduled"?(body.scheduledAt||existing.scheduled_at):null;
  await context.env.DB.prepare("UPDATE content_items SET status=?,published_at=?,scheduled_at=?,updated_at=? WHERE id=?").bind(status,publishedAt,scheduledAt,now,id).run();
  if(status==="published"&&existing.status!=="published") {
    await context.env.DB.prepare("INSERT INTO notifications(id,user_id,title,url,created_at) SELECT lower(hex(randomblob(16))),user_id,?,?,? FROM topic_subscriptions WHERE LOWER(topic)=LOWER(?)").bind(`Nouveau contenu : ${existing.title}`,`/articles/${existing.slug}`,now,existing.category).run();
    notifyContentSubscribers(context, existing.category, existing.slug, existing.title);
  }
  await audit(context,admin,"content.status",id,{status}); return json({ok:true});
}

export async function onRequestDelete(context) {
  if (!sameOrigin(context.request)) return json({ error: "Origine refusée." }, 403);
  const admin = await requireAdmin(context); if (!admin) return json({ error: "Accès réservé à l’administration." }, 403);
  const body = await readBody(context.request); const id = cleanText(body.id,160);
  const existing = id ? await context.env.DB.prepare("SELECT id,slug,title FROM content_items WHERE id=?").bind(id).first() : null;
  if (!existing) return json({ error: "Contenu introuvable." }, 404);
  await context.env.DB.prepare("DELETE FROM content_items WHERE id=?").bind(id).run();
  await audit(context,admin,"content.delete",id,{slug:existing.slug,title:existing.title});
  return json({ ok:true });
}
