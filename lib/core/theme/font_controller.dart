import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_font.dart';

/// Holds the user's selected typeface and persists it.
class FontController extends ValueNotifier<AppFont> {
  FontController({SharedPreferences? preferences, AppFont? initial})
    : _preferences = preferences,
      super(initial ?? _read(preferences));

  /// Key used to persist the selected font.
  static const String storageKey = 'app.font';

  final SharedPreferences? _preferences;

  static AppFont _read(SharedPreferences? preferences) =>
      AppFont.fromName(preferences?.getString(storageKey));

  /// Changes the active font and persists the choice.
  Future<void> select(AppFont font) async {
    if (value == font) {
      return;
    }
    value = font;
    await _preferences?.setString(storageKey, font.name);
  }
}
