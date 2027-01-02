import test from "node:test";
import assert from "node:assert/strict";
import { addLocalDays, allowedExternalUrl, duePublicationDates, editorialScoreBand, editorialScoreIssues, extractAiJson, isCompletePublication, isEditorialDuplicate, isPublicationDue, localClock, localDateTimeToUtc, normalizeEditorialScore, oldestOutstandingPublicationDate, parseFeed, PUBLIC_AUTHOR, publicationQualityIssues, rankCandidates, safeJson, selectEditorialFormat, seoGeoPublicationIssues, slugify, titleSimilarity } from "../src/core.js";

const arabicFixture = (length) => {
  const sentence = "تشرح النتائج العلمية أهمية التقنية وحدودها في سياق البحث المنشور. ";
  return {title:"عنوان تقني يشرح النتائج العلمية الموثقة",excerpt:"ملخص يشرح النتائج التقنية وسياقها العلمي وأهميتها للقارئ مع توضيح حدود المعلومات المتاحة.",body:sentence.repeat(Math.ceil(length/sentence.length))};
};

test("rejects local and non-https source URLs", () => {
  assert.equal(allowedExternalUrl("http://example.com"), false);
  assert.equal(allowedExternalUrl("https://127.0.0.1/admin"), false);
  assert.equal(allowedExternalUrl("https://www.nasa.gov/news"), true);
});
test("uses Moroccan legal time instead of a hard-coded UTC offset", () => {
  const time = localClock(new Date("2026-10-01T07:00:00.000Z"), "Africa/Casablanca");
  assert.match(time.date, /^2026-10-01$/);
  assert.ok(Number.isInteger(time.hour));
});
test("keeps fresh https items while parsing a feed", () => {
  const now = Date.parse("2026-10-01T08:00:00.000Z");
  const xml = `<rss><channel><item><title>A verified update</title><link>https://example.org/update</link><pubDate>Wed, 30 Sep 2026 09:00:00 GMT</pubDate></item></channel></rss>`;
  assert.equal(parseFeed(xml, { publisher: "Example", category: "Innovation", tier: 1 }, now).length, 1);
});
test("creates stable public slugs", () => assert.equal(slugify("L’IA, aujourd’hui !"), "l-ia-aujourd-hui"));
test("blocks thin or placeholder automated publications", () => {
  const publication={factSheet:{event:"A sufficiently described verified event",claims:[{claim:"claim one",sourceIds:["S1"]},{claim:"claim two",sourceIds:["S1"]}]},sources:[{url:"https://example.org/source"}],imagePrompt:"A detailed realistic editorial image of the specific verified technology in a laboratory environment",translations:{}};
  for(const locale of ["fr","en","ar","es","pt"])publication.translations[locale]={title:"A sufficiently precise editorial title",excerpt:"A sufficiently detailed excerpt that explains the central verified information.",body:"Lorem ipsum"};
  assert.equal(isCompletePublication(publication,"article"),false);
  assert.ok(publicationQualityIssues(publication,"article").some(issue=>issue.startsWith("invalid_body")));
});

test("blocks SEO/GEO publication metadata that cannot support a trustworthy public article", () => {
  const publication={factSheet:{event:"A sufficiently described verified event",claims:[{claim:"claim one",sourceIds:["S1"]},{claim:"claim two",sourceIds:["S1"]}]},sources:[{id:"S1",label:"Official source",url:"https://example.org/source"}],imagePrompt:"A detailed realistic editorial image of the specific verified technology in a laboratory environment",translations:{}};
  for(const locale of ["fr","en","ar","es","pt"])publication.translations[locale]={title:"A sufficiently precise editorial title for a verified event",excerpt:"A sufficiently detailed excerpt that explains the central verified information.",body:"A ".repeat(700)};
  publication.translations.ar=arabicFixture(publication.translations.ar.body.length);
  assert.deepEqual(seoGeoPublicationIssues(publication,"article"),[]);
  publication.sources[0].url="http://example.org/source";
  assert.ok(seoGeoPublicationIssues(publication,"article").includes("invalid_source_url"));
});

test("rejects generic homepages and repeated claims as evidence", () => {
  const publication={contentType:"brief",factSheet:{event:"A sufficiently described verified event",claims:[
    {claim:"The same claim",sourceIds:["S1"]},{claim:"  The same claim  ",sourceIds:["S1"]}
  ]},sources:[{id:"S1",label:"Publisher",url:"https://example.org/"}],translations:{}};
  const issues=publicationQualityIssues(publication,"brief");
  assert.ok(issues.includes("generic_source_url"));
  assert.ok(issues.includes("duplicate_claims"));
});

test("keeps a durable 48-hour local-date cadence", () => {
  assert.equal(addLocalDays("2026-10-09", 2), "2026-10-11");
  assert.equal(addLocalDays("2026-12-31", 2), "2027-01-02");
  assert.equal(isPublicationDue({ date: "2026-10-08" }, "2026-10-09"), false);
  assert.equal(isPublicationDue({ date: "2026-10-09" }, "2026-10-09"), true);
});

test("materializes every missed editorial deadline without replacing an older job", () => {
  assert.deepEqual(duePublicationDates("2026-10-24", "2026-10-30", 2), ["2026-10-24", "2026-10-26", "2026-10-28", "2026-10-30"]);
});

test("recovers every missed deadline instead of silently advancing the cycle", () => {
  const clock = { date: "2026-10-22", hour: 8, minute: 0 };
  assert.equal(oldestOutstandingPublicationDate({
    // Historical state was incorrectly advanced to the next future date.
    next_publication_local_date: "2026-10-24",
    last_publication_at: "2026-10-16T06:00:00.000Z"
  }, clock), "2026-10-18");
  assert.equal(oldestOutstandingPublicationDate({
    next_publication_local_date: "2026-10-24",
    last_publication_at: "2026-10-22T06:00:00.000Z"
  }, clock), null);
});

test("applies the complete TAMUSNI 5x10 editorial scale at every boundary", () => {
  assert.equal(editorialScoreBand(0), "ignore");
  assert.equal(editorialScoreBand(19), "ignore");
  assert.equal(editorialScoreBand(20), "monitor");
  assert.equal(editorialScoreBand(29), "monitor");
  assert.equal(editorialScoreBand(30), "flash");
  assert.equal(editorialScoreBand(37), "flash");
  assert.equal(editorialScoreBand(38), "focus");
  assert.equal(editorialScoreBand(43), "focus");
  assert.equal(editorialScoreBand(44), "priority");
  assert.equal(editorialScoreBand(50), "priority");
  assert.equal(editorialScoreBand(51), null);
});

test("rejects incomplete, inflated or format-ineligible editorial scores", () => {
  const score = { importance: 8, reliability: 8, potentialImpact: 8, publicInterest: 7, tamusniRelevance: 7, total: 50, reason: "The evidence supports a relevant and reliable technology story." };
  assert.deepEqual(normalizeEditorialScore(score), { importance: 8, reliability: 8, potentialImpact: 8, publicInterest: 7, tamusniRelevance: 7, total: 38, band: "focus", reason: score.reason });
  assert.deepEqual(editorialScoreIssues(score, "article"), []);
  assert.deepEqual(editorialScoreIssues({ ...score, potentialImpact: 0 }, "brief"), []);
  assert.ok(editorialScoreIssues({ ...score, potentialImpact: 0 }, "article").includes("editorial_score_below_article_threshold"));
  assert.deepEqual(editorialScoreIssues({ ...score, reliability: 11 }, "article"), ["invalid_editorial_score"]);
});

test("keeps Morocco calendar dates stable through legal-time changes", () => {
  const before = localClock(new Date("2026-02-14T05:30:00.000Z"), "Africa/Casablanca");
  const after = localClock(new Date("2026-03-22T05:30:00.000Z"), "Africa/Casablanca");
  assert.match(before.date, /^2026-02-14$/);
  assert.match(after.date, /^2026-03-22$/);
  assert.equal(addLocalDays("2026-02-28", 2), "2026-03-02");
});

test("prioritizes pending category order, trust tier and freshness", () => {
  const ranked=rankCandidates([
    {title:"B",category:"Espace",sourceTier:1,ageHours:1},
    {title:"C",category:"Innovation",sourceTier:4,ageHours:2},
    {title:"A",category:"Innovation",sourceTier:1,ageHours:8}
  ],["Innovation","Espace"]);
  assert.deepEqual(ranked.map(item=>item.title),["A","C","B"]);
});

test("detects related titles without treating separate stories as identical", () => {
  assert.ok(titleSimilarity("NASA confirms a new lunar mission schedule", "New lunar mission schedule confirmed by NASA") > .5);
  assert.ok(titleSimilarity("NASA confirms a new lunar mission schedule", "Cybersecurity agency publishes browser guidance") < .2);
});

test("keeps editorial formats distinct according to score, urgency and evidence", () => {
  assert.equal(selectEditorialFormat(26, true), null);
  assert.equal(selectEditorialFormat(31, false), "brief");
  assert.equal(selectEditorialFormat(34, false), "flash");
  assert.equal(selectEditorialFormat(34, false, "brief"), "brief");
  assert.equal(selectEditorialFormat(39, true), "article");
  assert.equal(selectEditorialFormat(42, true), "article");
  assert.equal(selectEditorialFormat(42, true, "focus"), "focus");
  assert.equal(selectEditorialFormat(42, false), "brief");
  assert.equal(selectEditorialFormat(47, true), "article");
  assert.equal(selectEditorialFormat(47, true, "article"), "article");
  assert.equal(selectEditorialFormat(47, true, "vision"), "vision");
  assert.equal(selectEditorialFormat(47, true, "rencontre"), "rencontre");
  assert.equal(selectEditorialFormat(47, false), null);
  const score = { importance: 7, reliability: 7, potentialImpact: 6, publicInterest: 7, tamusniRelevance: 7, reason: "The official source documents a recent and relevant development with clear public impact." };
  assert.deepEqual(editorialScoreIssues(score, "auto"), []);
});

test("dry-runs recent editorial profiles without imposing a quota", () => {
  // These representative evidence profiles prove that format follows evidence,
  // never the position in a publication cycle.
  assert.equal(selectEditorialFormat(32, false, "brief"), "brief");
  assert.equal(selectEditorialFormat(39, true, "article"), "article");
  assert.equal(selectEditorialFormat(42, true, "focus"), "focus");
  assert.equal(selectEditorialFormat(42, true, "article"), "article");
  assert.equal(selectEditorialFormat(42, false, "focus"), "brief");
});

test("keeps brief, article, flash and focus quality rules distinct", () => {
  const makePublication = (contentType, body, claims) => ({
    contentType,
    factSheet: { event: "A sufficiently described verified event with a clear technology context", claims },
    sources: [{ id: "S1", label: "Official release", url: "https://example.org/release" }],
    translations: Object.fromEntries(["fr", "en", "ar", "es", "pt"].map(locale => [locale, {
      title: "A sufficiently precise factual technology headline",
      excerpt: "A clear summary with enough context for a reader to understand the main verified development.",
      body,
      ...(locale === "ar" ? arabicFixture(body.length) : {})
    }]))
  });
  const oneClaim = [{ claim: "A verified factual claim", sourceIds: ["S1"] }];
  const twoClaims = [...oneClaim, { claim: "A second verified factual claim", sourceIds: ["S1"] }];
  const threeClaims = [...twoClaims, { claim: "A third verified factual claim", sourceIds: ["S1"] }];
  assert.deepEqual(publicationQualityIssues(makePublication("brief", "A compact verified update. ".repeat(18), oneClaim), "brief"), []);
  assert.deepEqual(publicationQualityIssues(makePublication("flash", "A compact urgent verified update. ".repeat(16), oneClaim), "flash"), []);
  assert.deepEqual(publicationQualityIssues(makePublication("article", "A detailed verified explanation with context. ".repeat(42), twoClaims), "article"), []);
  assert.deepEqual(publicationQualityIssues(makePublication("focus", "A detailed verified focus with context and consequences. ".repeat(38), threeClaims), "focus"), []);
});

test("detects the same event under a differently worded title but keeps unrelated stories", () => {
  assert.equal(isEditorialDuplicate(
    { title: "WhatsApp ouvre les appels invités sans compte", summary: "Meta permet aux invités de rejoindre des appels par lien." },
    { title: "WhatsApp guest calling now supports people without accounts", excerpt: "Meta says guests can join a call link." }
  ), true);
  assert.equal(isEditorialDuplicate(
    { title: "NASA prépare un nouveau rover lunaire", summary: "Mission robotique vers la Lune." },
    { title: "CISA publie des conseils contre le hameçonnage", excerpt: "Recommandations de cybersécurité." }
  ), false);
});

test("uses the required public attribution for automated stories", () => assert.equal(PUBLIC_AUTHOR, "TAMUSNI IA"));

test("calculates the Casablanca publication instant through its IANA timezone", () => {
  const instant = localDateTimeToUtc("2026-10-22", 6, 0, "Africa/Casablanca");
  const clock = localClock(instant, "Africa/Casablanca");
  assert.deepEqual(clock, { date: "2026-10-22", hour: 6, minute: 0 });
});

test("keeps the 06:00 Casablanca deadline at 06:00 local time during October", () => {
  const instant = localDateTimeToUtc("2026-10-24", 6, 0, "Africa/Casablanca");
  assert.equal(instant.toISOString(), "2026-10-24T05:00:00.000Z");
  assert.deepEqual(localClock(instant, "Africa/Casablanca"), { date: "2026-10-24", hour: 6, minute: 0 });
});

test("accepts a source-backed brief without forcing an illustration", () => {
  const publication = {
    contentType: "brief",
    factSheet: { event: "A source-backed product announcement with practical limitations", claims: [{ claim: "The product is available by invitation.", sourceIds: ["S1"] }] },
    sources: [{ id: "S1", label: "Official release", url: "https://example.org/release" }],
    translations: Object.fromEntries(["fr", "en", "ar", "es", "pt"].map(locale => [locale, {
      title: "A sufficiently precise factual headline",
      excerpt: "A clear summary with enough context for a reader to understand the main development.",
      body: "A verified concise paragraph. ".repeat(12)
    }]))
  };
  publication.translations.ar = arabicFixture(publication.translations.ar.body.length);
  assert.deepEqual(publicationQualityIssues(publication, "brief"), []);
  assert.equal(isCompletePublication(publication, "brief"), true);
  const focus = { ...publication, contentType: "focus", factSheet: { ...publication.factSheet, claims: [...publication.factSheet.claims, { claim: "The source describes its institutional context.", sourceIds: ["S1"] }, { claim: "The source sets out a verified consequence for readers.", sourceIds: ["S1"] }] }, translations: Object.fromEntries(Object.entries(publication.translations).map(([locale, text]) => [locale, locale === "ar" ? arabicFixture(1600) : { ...text, body: "A verified focus paragraph with context. ".repeat(40) }])) };
  assert.deepEqual(publicationQualityIssues(focus, "focus"), []);
});

test("accepts structured and fenced JSON returned by Workers AI", () => {
  assert.deepEqual(safeJson({ approved: true }), { approved: true });
  assert.deepEqual(safeJson('```json\n{"approved":true}\n```'), { approved: true });
  assert.deepEqual(safeJson('Result: {"approved":true}'), { approved: true });
  assert.deepEqual(extractAiJson({ response: { content: '```json\n{"approved":true}\n```' } }, ["approved"]), { approved: true });
  assert.deepEqual(extractAiJson({ choices: [{ message: { content: '{"factSheet":{}}' } }] }, ["factSheet"]), { factSheet: {} });
});
