// Build a read-only public snapshot from an authorized D1 export.
// The export stays outside the repository. Never copy the database itself.
import { DatabaseSync } from 'node:sqlite';
import { readFileSync, mkdirSync, writeFileSync, copyFileSync, mkdtempSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { resolve, dirname, basename, relative, isAbsolute } from 'node:path';
import { publicResponse } from '../../functions/_lib/public-frontend.js';

const backup = process.argv[2];
if (!backup) throw new Error('Provide the path to a local SQLite copy of the authorized D1 export.');
const temporary = mkdtempSync(resolve(tmpdir(), 'tamusni-public-snapshot-'));
const databaseFile = resolve(temporary, 'snapshot.sqlite');
copyFileSync(backup, databaseFile);
const db = new DatabaseSync(databaseFile);
for (let i = 40; i <= 47; i++) {
  const name = i === 40 ? '0040_reviewed_editorial_covers.sql'
    : i === 47 ? '0047_source_language_status.sql'
    : `00${i}_reviewed_translations.sql`;
  db.exec(readFileSync(resolve('migrations', name), 'utf8'));
}
const adapter = {
  prepare(sql) {
    let args = [];
    return {
      bind(...values) { args = values; return this; },
      async first() { return db.prepare(sql).get(...args) ?? null; },
      async all() { return { results: db.prepare(sql).all(...args) }; },
      async run() { return db.prepare(sql).run(...args); }
    };
  }
};
const slugs = db.prepare("SELECT slug FROM content_items WHERE status='published' AND published_at<=? ORDER BY slug").all(new Date().toISOString()).map(row => row.slug);
const pages = ['', 'intelligence-artificielle/', 'innovation/', 'robotique/', 'cybersecurite/', 'espace/',
  'a-propos/', 'contact/', 'methodologie-editoriale/', 'politique-ia/', 'politique-corrections/',
  'mentions-legales/', 'confidentialite/', 'cookies/', 'conditions-utilisation/',
  ...slugs.map(slug => `articles/${encodeURIComponent(slug)}/`)];
let count = 0;
for (const locale of ['fr', 'ar', 'en', 'es', 'pt']) {
  for (const path of pages) {
    const url = `https://tamusni.science/${locale}/${path}`;
    const response = await publicResponse({ request: new Request(url), env: { DB: adapter, PUBLIC_SITE_URL: 'https://tamusni.science', ADSENSE_CLIENT_ID: 'ca-pub-6628181824999575' } }, locale, path);
    if (response.status !== 200) throw new Error(`Snapshot failed: ${url} (${response.status})`);
    const html = await response.text();
    if (!html.includes('</head>') || !html.includes(`lang="${locale}"`)) throw new Error(`Invalid snapshot: ${url}`);
    const file = resolve('Site web/offline-public', locale, path, 'index.html');
    mkdirSync(dirname(file), { recursive: true });
    writeFileSync(file, html);
    count++;
  }
}
db.close();
const temporaryRelative = relative(resolve(tmpdir()), resolve(temporary));
if (temporaryRelative.startsWith('..') || isAbsolute(temporaryRelative) ||
  !basename(temporary).startsWith('tamusni-public-snapshot-') || temporaryRelative.includes('/') || temporaryRelative.includes('\\')) {
  throw new Error('Refusing to remove an unexpected temporary directory.');
}
rmSync(temporary, { recursive: true, force: true });
console.log(`Generated ${count} public, anonymous read-only snapshots.`);
