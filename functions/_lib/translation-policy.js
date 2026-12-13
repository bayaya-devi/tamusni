export const EDITORIAL_LOCALES = Object.freeze(['fr', 'ar', 'en', 'es', 'pt']);

export const normalizeSourceLanguage = value => EDITORIAL_LOCALES.includes(value) ? value : 'fr';

export const initialTranslationStatuses = sourceLanguage => EDITORIAL_LOCALES.map(locale => ({
  locale,
  status: locale === normalizeSourceLanguage(sourceLanguage) ? 'ready' : 'pending'
}));

export const translationsAreReady = rows => {
  const byLocale = new Map((rows || []).map(row => [row.locale, row.status]));
  return EDITORIAL_LOCALES.every(locale => byLocale.get(locale) === 'ready');
};
