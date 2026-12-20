import 'dart:ui' show Locale;

import '../l10n/generated/app_localizations.dart';

/// Languages supported by the app, in the order declared in `l10n.yaml`.
///
/// Arabic comes first, which makes it the fallback used by Flutter whenever the
/// device language is not supported.
const List<Locale> kSupportedLocales = AppLocalizations.supportedLocales;

/// Fallback language used when the device language is not supported.
const Locale kFallbackLocale = Locale('ar');

/// Native names of each language.
///
/// These are intentionally **not** translated: a language picker should always
/// display every language in its own script.
const Map<String, String> kLocaleNativeNames = <String, String>{
  'ar': 'العربية',
  'en': 'English',
  'fr': 'Français',
  'es': 'Español',
  'de': 'Deutsch',
};

/// Whether [locale] is one of the languages the app is translated into.
///
/// Only the language code is compared, so `ar_DZ` and `ar_EG` both match `ar`.
bool isSupportedLocale(Locale locale) =>
    kSupportedLocales.any((Locale l) => l.languageCode == locale.languageCode);
