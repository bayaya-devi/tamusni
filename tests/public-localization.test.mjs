import assert from 'node:assert/strict';
import test from 'node:test';
import { localizeArticle, translationChunks, processTranslationQueue } from '../functions/_lib/public-localization.js';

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
