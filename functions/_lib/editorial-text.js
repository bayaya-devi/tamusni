// Shared by the public renderer and the publication worker.
export function normalizeEditorialBody(value) {
  const text=String(value ?? '').replace(/\r\n?/g, '\n');
  // Literal escapes in code examples are meaningful.
  return text.split(/(\x60{1,3}[\s\S]*?\x60{1,3})/u).map((part,index)=>index%2?part:part.replace(/(?:\\n){2,}/g, '\n\n')).join('')
    .replace(/\n[ \t]+(?=\n)/g, '\n').replace(/\n{3,}/g, '\n\n').trim();
}

// Restore breathing room only in unusually long, unstructured paragraphs.
// Keep every character and avoid splitting decimals, URLs and common initials.
export function splitLongEditorialParagraph(value) {
  const text=String(value || '');
  if(text.length<900 || text.includes('\n')) return [text];
  const parts=[]; let start=0;
  const boundaries=[...text.matchAll(/[.!?؟](?:[»”"’']?)(?=\s+[^\s])/gu)];
  for(const match of boundaries) {
    const end=match.index+match[0].length;
    if(end-start<420) continue;
    const preceding=text.slice(Math.max(start,match.index-12),match.index+1);
    if(/(?:\b(?:Dr|Mr|Ms|Prof|St|vs|e\.g|i\.e)|\b[A-Z])\.$/u.test(preceding)) continue;
    parts.push(text.slice(start,end).trim());start=end;
  }
  if(start===0) return [text];
  const tail=text.slice(start).trim();
  if(tail.length<160) parts[parts.length-1]+=' '+tail;
  else parts.push(tail);
  return parts;
}

export function arabicLocalizationIssues(value) {
  // Ignore URLs, code and identifiers. Flag obvious untranslated prose, while
  // allowing brands and acronyms such as GPT-5, NASA and SAML.
  const text=String(value||'').replace(/https?:\/\/[^\s)]+|\x60[^\x60]*\x60|\([A-Za-z0-9 .,+/-]+\)/gu,' ');
  const latinWords=text.match(/\b[A-Za-z]+\b/g)||[];
  const englishProse=/\b(?:the|and|with|from|for|of)\s+(?:the|and|with|from|for|of|in|a|an)\s+[a-z]{3,}(?:\s+[a-z]{2,})?/i.test(text);
  return ((!/[\u0600-\u06ff]/u.test(text)&&latinWords.length>=5) || englishProse)
    ? ['untranslated_arabic_phrase'] : [];
}
