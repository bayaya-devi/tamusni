import assert from 'node:assert/strict';
import test from 'node:test';
import { localizeArticle, localizeRows, translationChunks, processTranslationQueue } from '../functions/_lib/public-localization.js';
import { publicResponse } from '../functions/_lib/public-frontend.js';
import { onRequestGet as listContent } from '../functions/api/content.js';
import { DatabaseSync } from 'node:sqlite';

test('translation chunks retain every sentence from a flattened historical body', () => {
  const source = 'Première phrase. Deuxième phrase. Troisième phrase. Quatrième phrase.';
  const chunks = translationChunks(source, 35);
  assert.ok(chunks.length > 1);
  assert.equal(chunks.join(' '), source);
  assert.ok(chunks.every(chunk => chunk.length <= 35));
});

test('translation chunks preserve Arabic punctuation', () => {
  const source = 'الجملة الأولى. الجملة الثانية؟ الجملة الثالثة.';
  assert.equal(translationChunks(source, 28).join(' '), source);
});

test('does not expose an untranslated article as a public localized page', async () => {
  const item = { id: 'content-1', slug: 'article-test', body: 'Texte source.', source_language: 'fr' };
  const result = await localizeArticle({ env: { AI: { run: async () => ({}) } } }, 'en', item, null);
  assert.equal(result, null);
});

test('uses the actual source language, including for French requests', async () => {
  const item = { id: 'english-source', title: 'English title', body: 'English source text.', source_language: 'en' };
  const french = { title: 'Titre français', body: 'Texte français traduit intégralement.' };
  assert.equal(await localizeArticle({ env: {} }, 'en', item, { title: 'Stale' }), item);
  assert.equal(await localizeArticle({ env: {} }, 'fr', item, french), french);
  assert.equal(await localizeArticle({ env: {} }, 'fr', item, null), null);
});

test('public reads never invoke AI or mutate translation state', async () => {
  const context = { env: {
    AI: { run() { throw new Error('Unexpected AI call'); } },
    DB: { prepare() { throw new Error('Unexpected database write'); } }
  } };
  const item = { id: 'one', source_language: 'fr', body: 'Texte source '.repeat(100) };
  assert.equal(await localizeArticle(context, 'en', item, { title: 'Incomplete', body: 'Short' }), null);
  assert.equal(await localizeArticle(context, 'en', item, null), null);
  const rows = [item];
  assert.equal(await localizeRows(context, 'en', rows), rows);
});

test('French listings use ready translations for non-French sources', async () => {
  const db = new DatabaseSync(':memory:');
  try {
    db.exec(`
      CREATE TABLE content_items(id,slug,type,editorial_format,title,excerpt,summary,category,author_name,cover_url,published_at,source_language,status);
      CREATE TABLE content_views(id,content_id);
      CREATE TABLE content_unique_views(actor_key,content_id);
      CREATE TABLE content_engagement_totals(content_id PRIMARY KEY,views INTEGER,likes INTEGER);
      CREATE TABLE content_translations(content_id,locale,title,excerpt);
      CREATE TABLE content_translations_extra(content_id,locale,title,excerpt);
      CREATE TABLE content_translation_status(content_id,locale,status);
      CREATE TABLE content_likes(content_id,actor_key);
      CREATE TABLE content_sources(content_id,url,label,created_at);
      INSERT INTO content_items VALUES('1','source-en','article','article','English original','English excerpt','','Innovation','Rédaction TAMUSNI','', '2020-01-01','en','published');
      INSERT INTO content_items VALUES('2','source-ar','article','article','عنوان عربي','ملخص','','Innovation','Rédaction TAMUSNI','', '2020-01-01','ar','published');
      INSERT INTO content_translations VALUES('1','fr','Titre français vérifié','Résumé français');
      INSERT INTO content_translation_status VALUES('1','fr','ready');
      ALTER TABLE content_items ADD COLUMN media_url;
      ALTER TABLE content_items ADD COLUMN fact_check_status;
      ALTER TABLE content_items ADD COLUMN sponsored;
      ALTER TABLE content_items ADD COLUMN sponsor_name;
      ALTER TABLE content_translations ADD COLUMN summary;
    `);
    const DB = { prepare(sql) {
      let args = [];
      return {
        bind(...values) { args = values; return this; },
        async all() { return { results: sql.includes('FROM content_items c LEFT JOIN') ? db.prepare(sql).all(...args) : [] }; },
        async first() { return null; }
      };
    } };
    const response = await publicResponse({ request: new Request('https://tamusni.science/fr/'), env: { DB } }, 'fr', '');
    const html = await response.text();
    assert.match(html, /Titre français vérifié/);
    assert.doesNotMatch(html, /English original|عنوان عربي/);
    const api = await listContent({ request: new Request('https://tamusni.science/api/content?lang=fr'), env: { DB } });
    assert.deepEqual((await api.json()).items.map(item => item.title), ['Titre français vérifié']);
  } finally { db.close(); }
});

test('translation worker does not claim work without the existing AI binding', async () => {
  assert.deepEqual(await processTranslationQueue({ DB: {} }), { status: 'unavailable' });
});

test('translation worker preserves a failed job and schedules a retry', async () => {
  const writes=[];
  const DB={prepare(sql){return {bind(...args){return {
    async first(){
      if(sql.includes("RETURNING id,content_id"))return {id:'job',content_id:'one',locale:'en',attempts:1};
      if(sql.includes('SELECT id,slug,title'))return {id:'one',title:'Titre',excerpt:'Résumé',body:'Texte.',source_language:'fr'};
      return null;
    },
    async run(){writes.push({sql,args});}
  };}};}};
  const result=await processTranslationQueue({DB,AI:{async run(){throw new Error('QUOTA_EXHAUSTED');}}});
  assert.equal(result.status,'waiting_ai');
  assert.ok(writes[0].sql.includes("status='waiting_ai'"));
  assert.equal(writes[0].args[0],'QUOTA_EXHAUSTED');
});
