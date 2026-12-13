import assert from 'node:assert/strict';
import test from 'node:test';
import { EDITORIAL_LOCALES, initialTranslationStatuses, normalizeSourceLanguage, translationsAreReady } from '../functions/_lib/translation-policy.js';

test('keeps the five TAMUSNI locales and normalizes a source language', () => {
  assert.deepEqual(EDITORIAL_LOCALES, ['fr', 'ar', 'en', 'es', 'pt']);
  assert.equal(normalizeSourceLanguage('ar'), 'ar');
  assert.equal(normalizeSourceLanguage('de'), 'fr');
});

test('marks only the source as ready until the other translations exist', () => {
  const statuses = initialTranslationStatuses('en');
  assert.equal(statuses.find(entry => entry.locale === 'en').status, 'ready');
  assert.equal(statuses.find(entry => entry.locale === 'fr').status, 'pending');
  assert.equal(translationsAreReady(statuses), false);
  assert.equal(translationsAreReady(statuses.map(entry => ({ ...entry, status: 'ready' }))), true);
});
