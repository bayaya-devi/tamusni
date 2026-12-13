// Safe, deliberately conservative editorial renderer. It recognises existing
// structure and never rewrites a story's editorial substance.
const escapeHtml = value => String(value ?? '').replace(/[&<>"']/g, char => ({ '&':'&amp;', '<':'&lt;', '>':'&gt;', '"':'&quot;', "'":'&#39;' }[char]));

const decodeEditorialEntities = value => String(value ?? '')
  .replace(/&nbsp;/gi, ' ').replace(/&amp;/gi, '&').replace(/&lt;/gi, '<')
  .replace(/&gt;/gi, '>').replace(/&quot;/gi, '"').replace(/&#39;/g, "'");

const normaliseText = value => decodeEditorialEntities(value)
  .replace(/\r\n?/g, '\n').replace(/\u00a0/g, ' ').replace(/\uFFFD/g, '')
  .replace(/[ \t]+\n/g, '\n').trim();

const inline = value => escapeHtml(value)
  .replace(/`([^`\n]+)`/g, '<code>$1</code>')
  .replace(/\*\*([^*\n]+)\*\*/g, '<strong>$1</strong>')
  .replace(/(^|[^*])\*([^*\n]+)\*/g, '$1<em>$2</em>');

export const editorialBlocks = raw => {
  const text = normaliseText(raw);
  if (!text) return [];
  const blocks = [];
  let paragraph = [];
  let quote = [];
  let list = [];
  const flushParagraph = () => {
    if (paragraph.length) blocks.push({ type: 'paragraph', value: paragraph.join('\n') });
    paragraph = [];
  };
  const flushQuote = () => {
    if (quote.length) blocks.push({ type: 'quote', value: quote.join('\n') });
    quote = [];
  };
  const flushList = () => {
    if (list.length) blocks.push({ type: 'list', value: list });
    list = [];
  };
  const flush = () => { flushParagraph(); flushQuote(); flushList(); };

  // Older entries sometimes have headings separated by one line break only.
  // Tokenising line-by-line preserves their words while restoring the existing
  // editorial structure, rather than requiring a destructive data migration.
  // Some imported historical bodies collapsed paragraph breaks and retain a
  // Markdown H2 immediately after a completed sentence. `## ` is specific
  // enough to recover that structure without touching technical names such as
  // C# or ordinary hash characters.
  const lines = text.replace(/([.!?…])\s+(#{2,3}\s+)/g, '$1\n$2').split('\n');
  for (const rawLine of lines) {
    const line = rawLine.trim();
    if (!line) { flush(); continue; }
    const heading = line.match(/^#{1,3}\s+(.+)$/);
    if (heading) {
      flush();
      blocks.push({ type: 'heading', value: heading[1] });
      continue;
    }
    if (/^>\s+/.test(line)) {
      flushParagraph(); flushList();
      quote.push(line.replace(/^>\s?/, ''));
      continue;
    }
    if (/^[-*•]\s+/.test(line)) {
      flushParagraph(); flushQuote();
      list.push(line.replace(/^[-*•]\s+/, ''));
      continue;
    }
    flushQuote(); flushList();
    paragraph.push(line);
  }
  flush();
  return blocks;
};

const mediaFigure = (media, dir) => {
  const url = String(media?.url || '');
  if (!/^https:\/\//i.test(url)) return '';
  const alt = escapeHtml(media.alt || media.caption || '');
  const caption = media.caption ? `<figcaption>${inline(media.caption)}</figcaption>` : '';
  const credit = media.credit ? `<small>${inline(media.credit)}</small>` : '';
  return `<figure class="article-inline-media" dir="${dir}"><img src="${escapeHtml(url)}" alt="${alt}" loading="lazy" decoding="async">${caption}${credit}</figure>`;
};

export const renderEditorialBody = (raw, { locale = 'fr', media = [], inlineAd = null } = {}) => {
  const blocks = editorialBlocks(raw);
  if (!blocks.length) return '';
  const dir = locale === 'ar' ? 'rtl' : 'auto';
  const mediaByParagraph = new Map(media.slice(0, 2).map(item => [Number(item.after_paragraph), item]));
  let paragraphCount = 0;
  let adsShown = 0;
  return blocks.map(block => {
    if (block.type === 'heading') return `<h2 dir="${dir}">${inline(block.value)}</h2>`;
    if (block.type === 'quote') return `<blockquote dir="${dir}">${inline(block.value).replace(/\n/g, '<br>')}</blockquote>`;
    if (block.type === 'list') return `<ul dir="${dir}">${block.value.map(item => `<li>${inline(item)}</li>`).join('')}</ul>`;
    paragraphCount += 1;
    let html = `<p dir="${dir}">${inline(block.value).replace(/\n/g, '<br>')}</p>${mediaFigure(mediaByParagraph.get(paragraphCount), dir)}`;
    if (inlineAd && paragraphCount >= 6 + (adsShown * 4) && adsShown < 2) {
      html += inlineAd(adsShown + 1, paragraphCount);
      adsShown += 1;
    }
    return html;
  }).join('');
};

export const cleanEditorialText = normaliseText;

// Read-only diagnostics for a migration dry-run. They never modify storage.
export const analyzeEditorialText = raw => {
  const value = String(raw ?? '');
  return {
    replacementCharacters: (value.match(/\uFFFD/g) || []).length,
    encodedEntities: (value.match(/&(nbsp|amp|lt|gt|quot);|&#39;/gi) || []).length,
    markdownHeadings: (value.match(/^#{1,3}\s+/gm) || []).length,
    markdownEmphasis: (value.match(/\*\*[^*\n]+\*\*/g) || []).length,
    suspiciousBlankRuns: (value.match(/\n\s*\n\s*\n+/g) || []).length,
    controlCharacters: (value.match(/[\u0000-\u0008\u000B\u000C\u000E-\u001F]/g) || []).length,
  };
};
