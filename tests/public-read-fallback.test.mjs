import test from 'node:test';
import assert from 'node:assert/strict';
import { isD1Unavailable, publicResponseWithFallback } from '../functions/_lib/public-read-fallback.js';

const failure = async () => { throw new Error('D1_ERROR: daily read limit exceeded'); };
const context = (path, method = 'GET') => ({
  request: new Request(`https://tamusni.science${path}`, { method }),
  env: { ASSETS: { fetch: async request => {
    assert.match(request.url, /\/offline-public\/fr\//);
    return new Response('<html lang="fr"><head></head><body>Texte</body></html>', {
      headers: { 'Content-Type': 'text/html' }
    });
  } } }
});

test('public read fallback only handles D1 failures and never serves private routes', async () => {
  assert.equal(isD1Unavailable(new Error('syntax error')), false);
  const result = await publicResponseWithFallback(context('/fr/'), 'fr', '', failure);
  assert.equal(result.status, 200);
  assert.equal(result.headers.get('X-Tamusni-Read-Only'), '1');
  assert.match(await result.text(), /Lecture temporairement/);
  for (const [path, method, route] of [
    ['/fr/mon-espace/', 'GET', 'mon-espace/'],
    ['/fr/admin/', 'GET', 'admin/'],
    ['/fr/', 'POST', ''],
    ['/fr/innovation/?q=private', 'GET', 'innovation/']
  ]) await assert.rejects(publicResponseWithFallback(context(path, method), 'fr', route, failure));
});

test('healthy responses and unrelated errors are preserved', async () => {
  const response = new Response('healthy');
  assert.equal(await publicResponseWithFallback(context('/fr/'), 'fr', '', async () => response), response);
  await assert.rejects(publicResponseWithFallback(context('/fr/'), 'fr', '', async () => {
    throw new Error('unrelated');
  }), /unrelated/);
});
