import 'dart:ui' show Locale;

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'supported_locales.dart';

/// Holds the user's language preference.
///
/// A `null` value means *follow the device language*; in that case Flutter
/// resolves the closest match from [kSupportedLocales] and falls back to
/// Arabic when nothing matches.
class LocaleController extends ValueNotifier<Locale?> {
  LocaleController({SharedPreferences? preferences, Locale? initial})
    : _preferences = preferences,
      super(initial ?? _read(preferences));

  /// Key used to persist the selected language code.
  static const String storageKey = 'app.locale';

  final SharedPreferences? _preferences;

  static Locale? _read(SharedPreferences? preferences) {
    final String? code = preferences?.getString(storageKey);
    if (code == null || code.isEmpty) {
      return null;
    }
    final Locale locale = Locale(code);
    return isSupportedLocale(locale) ? locale : null;
  }

  /// Changes the app language and persists the choice.
  ///
  /// Pass `null` to go back to following the device language.
  Future<void> select(Locale? locale) async {
    if (locale != null && !isSupportedLocale(locale)) {
      throw ArgumentError.value(locale, 'locale', 'Unsupported locale');
    }
    if (value?.languageCode == locale?.languageCode) {
      return;
    }
    value = locale;
    if (locale == null) {
      await _preferences?.remove(storageKey);
    } else {
      await _preferences?.setString(storageKey, locale.languageCode);
    }
  }
}
