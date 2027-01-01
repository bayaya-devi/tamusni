import assert from 'node:assert/strict';
import test from 'node:test';
import { analyzeEditorialText, cleanEditorialText, editorialBlocks, renderEditorialBody } from '../functions/_lib/editorial-renderer.js';
import { normalizeEditorialBody, splitLongEditorialParagraph, arabicLocalizationIssues } from '../functions/_lib/editorial-text.js';

test('preserves multilingual paragraphs and technical text without exposing escaped newlines', () => {
  const source='الذكاء الاصطناعي وGPT-5.\\n\\nC# et C++ : ação ¿Pregunta?';
  assert.equal(normalizeEditorialBody(source),'الذكاء الاصطناعي وGPT-5.\n\nC# et C++ : ação ¿Pregunta?');
  assert.match(renderEditorialBody(source,{locale:'ar'}),/<p dir="rtl">C# et C\+\+/);
  assert.deepEqual(arabicLocalizationIssues('نظام GPT-5 (National Institute of Standards and Technology) https://example.org/the'),[]);
  assert.deepEqual(arabicLocalizationIssues('النتيجة for the research'),['untranslated_arabic_phrase']);
});

test('breaks unusually long prose at sentences without removing facts', () => {
  const original=Array.from({length:22},(_,i)=>'La mesure '+i+' conserve C# et GPT-5 dans son contexte scientifique.').join(' ');
  const parts=splitLongEditorialParagraph(original);
  assert.ok(parts.length>1);
  assert.equal(parts.join(' '),original);
  assert.equal(splitLongEditorialParagraph('Une brève courte.').length,1);
});

test('keeps technical and multilingual terms while rendering existing structure', () => {
  const html = renderEditorialBody('## OpenAI et GPT-5\n\nC# et C++ restent inchangés.\n\n- ação\n- الذكاء الاصطناعي', { locale: 'fr' });
  assert.match(html, /<h2[^>]*>OpenAI et GPT-5<\/h2>/);
  assert.match(html, /C# et C\+\+/);
  assert.match(html, /ação/);
  assert.match(html, /الذكاء الاصطناعي/);
});

test('separates flattened historical markdown sections without guessing missing heading boundaries', () => {
  const body = '## Introduction historique. ## Une section historique Texte conservé avec C# et GPT-5.';
  const html = renderEditorialBody(body, { locale: 'fr' });
  assert.doesNotMatch(html, /##/);
  assert.match(html, /<p dir="auto">Introduction historique\.<\/p>/);
  assert.match(html, /Texte conservé avec C# et GPT-5\./);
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

test('supports no more than two useful inline images and safe advertising cadence', () => {
  const body = Array.from({ length: 11 }, (_, index) => `Paragraphe ${index + 1}.`).join('\n\n');
  const html = renderEditorialBody(body, {
    media: [
      { url: 'https://images.example/one.jpg', caption: 'Première image', after_paragraph: 2 },
      { url: 'https://images.example/two.jpg', alt: 'Seconde image', after_paragraph: 8 },
      { url: 'https://images.example/three.jpg', after_paragraph: 10 },
    ],
    inlineAd: (slot, paragraph) => `<aside data-slot="${slot}" data-after="${paragraph}"></aside>`,
  });
  assert.equal((html.match(/article-inline-media/g) || []).length, 2);
  assert.equal((html.match(/data-slot=/g) || []).length, 2);
  assert.match(html, /data-after="6"/);
  assert.match(html, /data-after="10"/);
  assert.equal(editorialBlocks(body).filter(block => block.type === 'paragraph').length, 11);
});
