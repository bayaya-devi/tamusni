import { readFileSync } from "node:fs";

// Input is a local D1 JSON export of public content, sources and translations.
const [content, sources, translations] = JSON.parse(readFileSync(process.argv[2], "utf8")).map(x => x.results);
const locales = ["fr", "ar", "en", "es", "pt"];
const words = text => String(text || "").trim().split(/\s+/).filter(Boolean).length;
const normalize = text => String(text || "").toLowerCase().replace(/\s+/g, " ").trim();
const table = content.map(item => {
  const refs = sources.filter(s => s.content_id === item.id);
  const languages = new Set([item.source_language, ...translations.filter(t => t.content_id === item.id && t.body && t.title).map(t => t.locale)]);
  const flags = [];
  if (!refs.length) flags.push("source absente");
  if (refs.some(s => { try { const u = new URL(s.url); return u.pathname === "/" && !u.search; } catch { return true; } })) flags.push("source générique");
  if (locales.some(l => !languages.has(l))) flags.push("langues à compléter");
  if (content.some(c => c.id !== item.id && normalize(c.title) === normalize(item.title))) flags.push("titre répété");
  if (/lorem ipsum|texte à venir|coming soon|placeholder|�/i.test(item.body || "")) flags.push("résidu à vérifier");
  if (words(item.body) < 120 && !["brief", "flash"].includes(item.editorial_format)) flags.push("profondeur à vérifier");
  return [item.title, item.editorial_format || item.type, words(item.body), refs.length,
    locales.filter(l => languages.has(l)).join("/"), flags.join(", ") || "aucun signal automatique"];
});
const cell = value => String(value).replaceAll("|", "\\|").replaceAll("\n", " ");
console.log("# Inventaire éditorial public\n\nContrôles automatiques indicatifs. Une absence de signal ne prouve ni l’originalité, ni l’exactitude, ni les droits des images.\n");
console.log("| Titre | Format | Mots | Sources | Langues présentes | À examiner |\n|---|---|---:|---:|---|---|");
for (const row of table) console.log("| " + row.map(cell).join(" | ") + " |");
