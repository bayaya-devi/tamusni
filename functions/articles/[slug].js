import { cleanText } from "../_lib/auth.js";

// Legacy public URLs previously rendered an independent, obsolete template.
// Keep every shared historical link, but route it through the sole editorial renderer.
export async function onRequestGet(context) {
  const slug = cleanText(context.params.slug, 160);
  if (!slug) return new Response("Not found", { status: 404 });

  const incoming = new URL(context.request.url);
  const requestedLocale = incoming.searchParams.get("lang");
  const locale = ["fr", "ar", "en", "es", "pt"].includes(requestedLocale) ? requestedLocale : "fr";
  const target = new URL(`/${locale}/articles/${encodeURIComponent(slug)}/`, incoming.origin);

  for (const [key, value] of incoming.searchParams) {
    if (key !== "lang") target.searchParams.set(key, value);
  }

  return Response.redirect(target, 308);
}
