/// Cent-level rounding helpers used by the billing engine.
abstract final class Money {
  /// Rounding tolerance that absorbs binary floating-point noise.
  ///
  /// Some bills land on exact halves (for example `85.5 * 0.09 = 7.695` or
  /// `200 * 1.205 = 241` split into fractions). Without this epsilon, values
  /// such as `150.625 * 100` or `7.695 * 100` can sit a hair below `.5` and be
  /// rounded down instead of up.
  static const double _epsilon = 1e-7;

  /// Rounds [value] to two decimal places, half away from zero.
  static double round(double value) {
    if (!value.isFinite) {
      return value;
    }
    final double shifted = value * 100 + (value >= 0 ? _epsilon : -_epsilon);
    return shifted.round() / 100;
  }

  /// Rounds [value] to an integer number of cents, half away from zero.
  static int toCents(double value) {
    final double shifted = value * 100 + (value >= 0 ? _epsilon : -_epsilon);
    return shifted.round();
  }
}
