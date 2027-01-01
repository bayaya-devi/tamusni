// Editorial overlays preserve the canonical body while restoring validated
// section boundaries for historical long-form work whose line breaks were lost.
const anthropic = [
  ['Les origines d’Anthropic', 'Anthropic est fondée par sept anciens collaborateurs d’OpenAI'],
  ['Une autre approche de la sûreté de l’IA', 'Anthropic consacre ses premières années à la recherche scientifique'],
  ['Claude, le produit qui accélère la croissance', 'Le 14 mars 2023, Anthropic présente officiellement Claude'],
  ['De Claude 3 à l’industrialisation', 'Le 4 mars 2024, Anthropic dévoile Claude 3'],
  ['L’IA devient un collaborateur', 'En 2025, Anthropic poursuit ses recherches avec Claude 3.7 Sonnet'],
  ['Une ascension technologique et financière', 'L’année 2026 marque une nouvelle étape dans le développement d’Anthropic'],
  ['La sécurité au cœur de son identité', 'Anthropic cherche à se distinguer par l’importance qu’elle accorde à la sécurité'],
  ['Les controverses et les défis', 'L’ascension d’Anthropic s’accompagne de difficultés juridiques'],
  ['Face à la concurrence mondiale', 'Anthropic évolue désormais dans un secteur particulièrement compétitif'],
  ['Conclusion', 'En cinq ans, Anthropic est passée du statut de jeune laboratoire de recherche'],
];

const outlines = { 'histoire-anthropic-creation-evolution-claude': anthropic };

export const applyEditorialOutline = (slug, body) => {
  let structured = String(body || '');
  // A stored editorial structure takes precedence over the historical overlay.
  if (/^#{1,3}\s+/m.test(structured)) return structured;
  for (const [heading, anchor] of outlines[slug] || []) {
    const position = structured.indexOf(anchor);
    if (position > 0 && !structured.slice(Math.max(0, position - 12), position).includes(`## ${heading}`)) {
      structured = `${structured.slice(0, position).trimEnd()}\n\n## ${heading}\n\n${structured.slice(position)}`;
    }
  }
  return structured;
};
