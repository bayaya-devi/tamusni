import { test } from "node:test";
import assert from "node:assert/strict";
import { onRequestGet } from "../functions/articles/[slug].js";

test("legacy article URLs permanently redirect to the canonical localized renderer", async () => {
  const response = await onRequestGet({
    params: { slug: "histoire-openai" },
    request: new Request("https://tamusni.science/articles/histoire-openai?lang=ar&utm_source=archive"),
  });

  assert.equal(response.status, 308);
  assert.equal(
    response.headers.get("location"),
    "https://tamusni.science/ar/articles/histoire-openai/?utm_source=archive",
  );
});

test("legacy article URLs default to French and reject an empty slug", async () => {
  const response = await onRequestGet({
    params: { slug: "science" },
    request: new Request("https://tamusni.science/articles/science?lang=de"),
  });
  assert.equal(response.headers.get("location"), "https://tamusni.science/fr/articles/science/");

  const missing = await onRequestGet({ params: { slug: "" }, request: new Request("https://tamusni.science/articles/") });
  assert.equal(missing.status, 404);
});
