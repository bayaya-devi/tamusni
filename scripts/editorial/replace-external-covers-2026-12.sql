-- Replace the two remotely hosted Wikimedia covers with original TAMUSNI
-- editorial illustrations, so their publication no longer depends on an
-- external file path or a separately verified reuse licence.
UPDATE content_items SET cover_url='/images/editorial/ai-history-openai.svg',image_disclosure='Illustration graphique originale TAMUSNI ; elle ne constitue pas une photographie documentaire.',updated_at=datetime('now') WHERE slug='histoire-openai-de-sa-creation-a-chatgpt';
UPDATE content_items SET cover_url='/images/editorial/ai-history-anthropic.svg',image_disclosure='Illustration graphique originale TAMUSNI ; elle ne constitue pas une photographie documentaire.',updated_at=datetime('now') WHERE slug='histoire-anthropic-creation-evolution-claude';
