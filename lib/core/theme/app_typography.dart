import 'package:material_ui/material_ui.dart';

/// Typography for Mizan.
///
/// Every bundled font family covers both Arabic and Latin scripts, so a single
/// family is used for all supported languages. Line heights are generous
/// because Arabic glyphs need more leading than Latin ones.
abstract final class AppTypography {
  /// Builds the text theme for [brightness] using [fontFamily].
  static TextTheme textTheme(Brightness brightness, String fontFamily) {
    final Typography typography = Typography.material2021();
    final TextTheme base = (brightness == Brightness.light
            ? typography.black
            : typography.white)
        .apply(fontFamily: fontFamily);

    return base.copyWith(
      displaySmall: base.displaySmall?.copyWith(
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: -0.5,
      ),
      headlineMedium: base.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        height: 1.25,
      ),
      headlineSmall: base.headlineSmall?.copyWith(
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
      titleLarge: base.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        height: 1.35,
      ),
      titleSmall: base.titleSmall?.copyWith(
        fontWeight: FontWeight.w600,
        height: 1.35,
        letterSpacing: 0.1,
      ),
      bodyLarge: base.bodyLarge?.copyWith(
        fontWeight: FontWeight.w400,
        height: 1.6,
      ),
      bodyMedium: base.bodyMedium?.copyWith(
        fontWeight: FontWeight.w400,
        height: 1.6,
      ),
      bodySmall: base.bodySmall?.copyWith(
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
      labelLarge: base.labelLarge?.copyWith(
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
      labelMedium: base.labelMedium?.copyWith(
        fontWeight: FontWeight.w500,
        height: 1.3,
      ),
      labelSmall: base.labelSmall?.copyWith(
        fontWeight: FontWeight.w500,
        height: 1.3,
        letterSpacing: 0.4,
      ),
    );
  }
}
