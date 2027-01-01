import assert from 'node:assert/strict';
import test from 'node:test';
import { applyEditorialOutline } from '../functions/_lib/editorial-outlines.js';
import { renderEditorialBody } from '../functions/_lib/editorial-renderer.js';

test('keeps the stored editorial headings without adding legacy headings', () => {
  const body='Introduction.\n\n## 2021 — La naissance d’Anthropic\n\nAnthropic est fondée par sept anciens collaborateurs d’OpenAI.';
  assert.equal(applyEditorialOutline('histoire-anthropic-creation-evolution-claude',body),body);
});

test('Anthropic’s historical structure adds headings without changing the original words', () => {
  const original = 'Introduction. Anthropic est fondée par sept anciens collaborateurs d’OpenAI. Anthropic consacre ses premières années à la recherche scientifique. En cinq ans, Anthropic est passée du statut de jeune laboratoire de recherche.';
  const structured = applyEditorialOutline('histoire-anthropic-creation-evolution-claude', original);
  assert.equal(structured.replace(/\n\n## [^\n]+\n\n/g, ' '), original);
  const html = renderEditorialBody(structured, { locale: 'fr' });
  assert.match(html, /<h2 dir="auto">Les origines d’Anthropic<\/h2>/);
  assert.match(html, /<h2 dir="auto">Une autre approche de la sûreté de l’IA<\/h2>/);
  assert.match(html, /<h2 dir="auto">Conclusion<\/h2>/);
});
