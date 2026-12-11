import assert from 'node:assert/strict';
import test from 'node:test';
import { analyzeEditorialText, cleanEditorialText, renderEditorialBody } from '../functions/_lib/editorial-renderer.js';

test('keeps technical and multilingual terms while rendering existing structure', () => {
  const html = renderEditorialBody('## OpenAI et GPT-5\n\nC# et C++ restent inchangés.\n\n- ação\n- الذكاء الاصطناعي', { locale: 'fr' });
  assert.match(html, /<h2[^>]*>OpenAI et GPT-5<\/h2>/);
  assert.match(html, /C# et C\+\+/);
  assert.match(html, /ação/);
  assert.match(html, /الذكاء الاصطناعي/);
});

test('renders Arabic blocks with an explicit right-to-left direction', () => {
  const html = renderEditorialBody('الذكاء الاصطناعي يتطور.\n\n> «اقتباس»', { locale: 'ar' });
  assert.match(html, /<p dir="rtl">/);
  assert.match(html, /<blockquote dir="rtl">/);
});

test('normalisation is idempotent and does not double encode entities', () => {
  const once = cleanEditorialText('Texte\u00a0  propre\r\n');
  assert.equal(cleanEditorialText(once), once);
  assert.match(renderEditorialBody('AT&amp;T'), /AT&amp;T/);
});

test('dry-run diagnostics report formatting defects without changing the body', () => {
  const original = '## Titre\n\n\nTexte &amp; contrôle\u0007';
  assert.deepEqual(analyzeEditorialText(original), {
    replacementCharacters: 0, encodedEntities: 1, markdownHeadings: 1,
    markdownEmphasis: 0, suspiciousBlankRuns: 1, controlCharacters: 1,
  });
  assert.equal(original, '## Titre\n\n\nTexte &amp; contrôle\u0007');
});
