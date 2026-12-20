/// Bundled Arabic + Latin typefaces the user can choose from.
///
/// The family names must match the `fonts:` entries in `pubspec.yaml`.
enum AppFont {
  cairo(family: 'Cairo', label: 'Cairo'),
  tajawal(family: 'Tajawal', label: 'Tajawal'),
  alyamama(family: 'Alyamama', label: 'Alyamama');

  const AppFont({required this.family, required this.label});

  /// Font family declared in `pubspec.yaml`.
  final String family;

  /// Display name shown in the picker (proper nouns, not translated).
  final String label;

  /// Default typeface of the app.
  static const AppFont fallback = AppFont.cairo;

  /// Resolves a persisted [name], falling back to [fallback].
  static AppFont fromName(String? name) {
    for (final AppFont font in AppFont.values) {
      if (font.name == name) {
        return font;
      }
    }
    return fallback;
  }
}
