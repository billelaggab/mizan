import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the user's appearance preference (system, light or dark).
class ThemeController extends ValueNotifier<ThemeMode> {
  ThemeController({SharedPreferences? preferences, ThemeMode? initial})
    : _preferences = preferences,
      super(initial ?? _read(preferences));

  /// Key used to persist the selected theme mode.
  static const String storageKey = 'app.themeMode';

  final SharedPreferences? _preferences;

  static ThemeMode _read(SharedPreferences? preferences) {
    final String? stored = preferences?.getString(storageKey);
    return switch (stored) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  /// Changes the theme mode and persists the choice.
  Future<void> select(ThemeMode mode) async {
    if (value == mode) {
      return;
    }
    value = mode;
    await _preferences?.setString(storageKey, mode.name);
  }
}
