import 'package:material_ui/material_ui.dart';

/// Brand palette and semantic colours.
///
/// The Material 3 [ColorScheme] is generated from [brand] so contrast ratios
/// stay correct; the extra constants below are used for decorative accents
/// (gradients, service icons) where the design controls the pairing.
abstract final class AppColors {
  /// Primary brand colour (emerald).
  static const Color brand = Color(0xFF0E7A5A);

  /// Deeper brand tone used as the start of the hero gradient so white text
  /// keeps a WCAG-AA contrast ratio.
  static const Color brandDark = Color(0xFF0A5F47);

  /// Lighter brand tone used in gradients.
  static const Color brandTint = Color(0xFF2FB894);

  /// Warm accent used sparingly (highlights, illustrations).
  static const Color accent = Color(0xFFF2A93B);

  /// Service accents — reused by the future charts.
  static const Color electricity = Color(0xFFF5A524);
  static const Color gas = Color(0xFFE8674A);
  static const Color water = Color(0xFF2E90FA);
  static const Color salary = Color(0xFF7A5AF8);

  /// Builds the app colour scheme for [brightness].
  static ColorScheme scheme(Brightness brightness) {
    final ColorScheme base = ColorScheme.fromSeed(
      seedColor: brand,
      brightness: brightness,
    );

    if (brightness == Brightness.light) {
      return base.copyWith(
        surface: const Color(0xFFF6F9F7),
        surfaceContainerLowest: Colors.white,
        surfaceContainerLow: const Color(0xFFF1F5F3),
        surfaceContainer: const Color(0xFFEBF1EE),
        surfaceContainerHigh: const Color(0xFFE5ECE8),
        surfaceContainerHighest: const Color(0xFFDFE7E3),
        outlineVariant: const Color(0xFFCBD8D2),
      );
    }

    return base.copyWith(
      surface: const Color(0xFF0B1210),
      surfaceContainerLowest: const Color(0xFF070C0A),
      surfaceContainerLow: const Color(0xFF101815),
      surfaceContainer: const Color(0xFF141D1A),
      surfaceContainerHigh: const Color(0xFF19231F),
      surfaceContainerHighest: const Color(0xFF1F2A26),
      outlineVariant: const Color(0xFF2C3A35),
    );
  }
}
