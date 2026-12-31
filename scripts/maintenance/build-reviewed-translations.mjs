import {readFile,writeFile} from 'node:fs/promises';
const items=JSON.parse(await readFile(new URL('./editorial-translations-20261231.json',import.meta.url),'utf8'));
const q=value=>"'"+String(value).replaceAll("'","''")+"'";
const now="strftime('%Y-%m-%dT%H:%M:%fZ','now')";
const statements=['-- Reviewed translations for two existing briefs. Existing ready translations are preserved.'];
for(const item of items)for(const [locale,[title,excerpt,body]] of Object.entries(item.locales)){
  if(!['en','ar','es','pt'].includes(locale)||!title||!body)throw Error('Invalid translation');
  const table=['es','pt'].includes(locale)?'content_translations_extra':'content_translations';
  const extra=table==='content_translations'?',ai_disclosure':'';
  const disclosure=table==='content_translations'?','+q(locale==='ar'?'ترجمة أُعدّت بمساعدة الذكاء الاصطناعي.':'Translation prepared with AI assistance.'):'';
  const id=q(item.id),lang=q(locale);
  statements.push(`INSERT INTO ${table}(content_id,locale,title,excerpt,body,summary,created_at,updated_at${extra})
    SELECT id,${lang},${q(title)},${q(excerpt)},${q(body)},${q(excerpt)},${now},${now}${disclosure}
    FROM content_items WHERE id=${id} AND source_language='fr'
    AND NOT EXISTS(SELECT 1 FROM content_translation_status WHERE content_id=${id} AND locale=${lang} AND status='ready')
    ON CONFLICT(content_id,locale) DO UPDATE SET title=excluded.title,excerpt=excluded.excerpt,body=excluded.body,summary=excluded.summary,updated_at=excluded.updated_at;`);
  statements.push(`INSERT INTO content_translation_status(content_id,locale,status,error_code,updated_at)
    SELECT content_id,locale,'ready',NULL,${now} FROM ${table} WHERE content_id=${id} AND locale=${lang} AND length(trim(body))>0
    ON CONFLICT(content_id,locale) DO UPDATE SET status='ready',error_code=NULL,updated_at=excluded.updated_at;`);
  statements.push(`UPDATE translation_queue SET status='ready',claimed_by=NULL,lease_expires_at=NULL,last_error=NULL,updated_at=${now}
    WHERE content_id=${id} AND locale=${lang} AND EXISTS(SELECT 1 FROM content_translation_status WHERE content_id=${id} AND locale=${lang} AND status='ready');`);
}
await writeFile(new URL('../../migrations/0039_reviewed_brief_translations.sql',import.meta.url),statements.join('\n')+'\n','utf8');
