const publicSections = new Set([
  '', 'intelligence-artificielle/', 'innovation/', 'robotique/', 'cybersecurite/', 'espace/',
  'a-propos/', 'contact/', 'methodologie-editoriale/', 'politique-ia/', 'politique-corrections/',
  'mentions-legales/', 'confidentialite/', 'cookies/', 'conditions-utilisation/'
]);
const notices = {
  fr: 'Lecture temporairement disponible en version différée. Les interactions peuvent être indisponibles.',
  en: 'A temporary read-only version is available. Some interactions may be unavailable.',
  ar: 'تتوفر مؤقتًا نسخة للقراءة فقط. قد لا تتاح بعض التفاعلات.',
  es: 'Hay una versión temporal de solo lectura. Algunas interacciones pueden no estar disponibles.',
  pt: 'Está disponível uma versão temporária só para leitura. Algumas interações podem estar indisponíveis.'
};

export function isD1Unavailable(error) {
  return /D1_ERROR|D1_EXEC_ERROR|D1.*(?:quota|limit|unavailable|overloaded)/i.test(String(error?.message || error));
}

export async function publicResponseWithFallback(context, locale, path, render) {
  try {
    return await render(context, locale, path);
  } catch (error) {
    const request = context.request;
    const url = new URL(request.url);
    if (!isD1Unavailable(error) || !context.env.ASSETS ||
      !['GET', 'HEAD'].includes(request.method) || !Object.hasOwn(notices, locale) ||
      !(publicSections.has(path) || /^articles\/[a-z0-9-]+\/$/.test(path)) ||
      [...url.searchParams.keys()].some(key => !/^utm_|^fbclid$|^gclid$/.test(key))) throw error;
    const assetUrl = new URL(`/offline-public/${locale}/${path}`, url.origin);
    const asset = await context.env.ASSETS.fetch(new Request(assetUrl));
    if (!asset.ok || !asset.headers.get('content-type')?.includes('text/html')) throw error;
    let html = await asset.text();
    if (!html.includes('</head>') || !html.includes(`lang="${locale}"`)) throw error;
    html = html.replace(/<body\b[^>]*>/i, body => `${body}<aside role="status" style="padding:.65rem 1rem;text-align:center;background:#111A2E;color:#F8FAFC;font:500 .875rem/1.5 system-ui,sans-serif">${notices[locale]}</aside>`);
    const headers = new Headers({
      'Content-Type': 'text/html; charset=utf-8',
      'Cache-Control': 'private, no-store',
      'X-Tamusni-Read-Only': '1',
      'X-Content-Type-Options': 'nosniff',
      'X-Frame-Options': 'DENY',
      'Strict-Transport-Security': 'max-age=31536000',
      'Referrer-Policy': 'strict-origin-when-cross-origin',
      'Permissions-Policy': 'camera=(), microphone=(), geolocation=()',
      'Content-Security-Policy': "default-src 'self'; base-uri 'self'; object-src 'none'; frame-ancestors 'none'; img-src 'self' data: https:; style-src 'self' 'unsafe-inline' https://fonts.googleapis.com; font-src 'self' https://fonts.gstatic.com; script-src 'self' 'unsafe-inline' https://challenges.cloudflare.com https://static.cloudflareinsights.com https://pagead2.googlesyndication.com https://ep2.adtrafficquality.google; connect-src 'self' https://challenges.cloudflare.com https://pagead2.googlesyndication.com https://googleads.g.doubleclick.net https://tpc.googlesyndication.com https://ep1.adtrafficquality.google; frame-src 'self' https://challenges.cloudflare.com https://googleads.g.doubleclick.net https://tpc.googlesyndication.com https://ep2.adtrafficquality.google https://www.google.com"
    });
    return new Response(request.method === 'HEAD' ? null : html, { status: 200, headers });
  }
}
