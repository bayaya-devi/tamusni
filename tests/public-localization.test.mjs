import assert from 'node:assert/strict';
import test from 'node:test';
import { translationChunks } from '../functions/_lib/public-localization.js';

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
