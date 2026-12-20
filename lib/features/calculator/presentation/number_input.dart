/// Parses user-entered numbers independently of digit script and separators.
///
/// Accepts Latin digits, Arabic-Indic digits (`٠`..`٩`) and Extended
/// Arabic-Indic digits (`۰`..`۹`), a dot, a comma or the Arabic decimal
/// separator (`٫`) as decimal mark, and a leading sign. Thousands separators
/// and spaces are rejected so no ambiguity can arise.
///
/// Returns `null` when [input] is empty or not a valid finite number.
double? parseLocalizedNumber(String? input) {
  if (input == null) {
    return null;
  }
  final String trimmed = input.trim();
  if (trimmed.isEmpty) {
    return null;
  }

  final StringBuffer buffer = StringBuffer();
  bool hasDecimalMark = false;
  int signCount = 0;

  for (final int rune in trimmed.runes) {
    final int? digit = _digitOf(rune);
    if (digit != null) {
      buffer.writeCharCode(0x30 + digit);
      continue;
    }
    if (rune == 0x2E || rune == 0x2C || rune == 0x066B) {
      if (hasDecimalMark) {
        return null;
      }
      hasDecimalMark = true;
      buffer.writeCharCode(0x2E);
      continue;
    }
    if (rune == 0x2D || rune == 0x2B) {
      signCount++;
      if (signCount > 1 || buffer.isNotEmpty) {
        return null;
      }
      buffer.writeCharCode(rune);
      continue;
    }
    if (rune == 0x066C) {
      // Arabic thousands separator: rejected to avoid ambiguous values.
      return null;
    }
    return null;
  }

  final String normalized = buffer.toString();
  if (normalized.isEmpty || normalized == '-' || normalized == '+') {
    return null;
  }
  final double? value = double.tryParse(normalized);
  if (value == null || !value.isFinite) {
    return null;
  }
  return value;
}

int? _digitOf(int rune) {
  if (rune >= 0x30 && rune <= 0x39) {
    return rune - 0x30;
  }
  if (rune >= 0x0660 && rune <= 0x0669) {
    return rune - 0x0660;
  }
  if (rune >= 0x06F0 && rune <= 0x06F9) {
    return rune - 0x06F0;
  }
  return null;
}
