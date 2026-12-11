// Safe, deliberately conservative editorial renderer.  It recognises structure
// already present in a story; it never invents headings or rewrites substance.
const escapeHtml = value => String(value ?? '').replace(/[&<>"']/g, char => ({ '&':'&amp;', '<':'&lt;', '>':'&gt;', '"':'&quot;', "'":'&#39;' }[char]));

const decodeEditorialEntities = value => String(value ?? '')
  .replace(/&nbsp;/gi, ' ')
  .replace(/&amp;/gi, '&')
  .replace(/&lt;/gi, '<')
  .replace(/&gt;/gi, '>')
  .replace(/&quot;/gi, '"')
  .replace(/&#39;/g, "'");

const normaliseText = value => decodeEditorialEntities(value)
  .replace(/\r\n?/g, '\n')
  .replace(/\u00a0/g, ' ')
  .replace(/\uFFFD/g, '')
  .replace(/[ \t]+\n/g, '\n')
  .trim();

const inline = value => escapeHtml(value)
  .replace(/`([^`\n]+)`/g, '<code>$1</code>')
  .replace(/\*\*([^*\n]+)\*\*/g, '<strong>$1</strong>')
  .replace(/(^|[^*])\*([^*\n]+)\*/g, '$1<em>$2</em>');

export const renderEditorialBody = (raw, { locale = 'fr', format = 'article' } = {}) => {
  const text = normaliseText(raw);
  if (!text) return '';
  const blocks = text.split(/\n\s*\n+/).map(block => block.trim()).filter(Boolean);
  const dir = locale === 'ar' ? 'rtl' : 'auto';
  return blocks.map(block => {
    // Markdown headings are converted only when they are isolated lines.
    const heading = block.match(/^#{1,3}\s+(.+)$/);
    if (heading) return `<h2 dir="${dir}">${inline(heading[1])}</h2>`;
    if (/^>\s+/.test(block)) return `<blockquote dir="${dir}">${inline(block.replace(/^>\s?/gm, '').replace(/\n/g, '<br>'))}</blockquote>`;
    const list = block.split('\n').filter(line => /^[-*•]\s+/.test(line));
    if (list.length && list.length === block.split('\n').length) return `<ul dir="${dir}">${list.map(line => `<li>${inline(line.replace(/^[-*•]\s+/, ''))}</li>`).join('')}</ul>`;
    return `<p dir="${dir}">${inline(block).replace(/\n/g, '<br>')}</p>`;
  }).join('');
};

export const cleanEditorialText = normaliseText;

// Read-only diagnostic used by the migration dry-run.  It reports only patterns
// which are unambiguously present and never mutates a stored story.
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
