import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Formats a saved-estimate timestamp in the current locale.
///
/// Uses the Material localizations for month names and time format, keeping
/// Latin digits consistent with the rest of the app.
String formatHistoryTimestamp(BuildContext context, DateTime createdAt) {
  final DateTime local = createdAt.toLocal();
  final MaterialLocalizations material = MaterialLocalizations.of(context);
  final bool use24Hour =
      MediaQuery.maybeOf(context)?.alwaysUse24HourFormat ?? true;
  final String date = latinDigits(material.formatMediumDate(local));
  final String time = latinDigits(
    material.formatTimeOfDay(
      TimeOfDay.fromDateTime(local),
      alwaysUse24HourFormat: use24Hour,
    ),
  );
  return '$date · $time';
}

/// Short localized month name for chart axes (`Dec`, `ديسمبر`…), using Latin
/// digits.
String formatChartMonth(BuildContext context, DateTime month) {
  final String code = Localizations.localeOf(context).languageCode;
  return latinDigits(DateFormat('MMM', code).format(month));
}

/// Converts Arabic-Indic and Extended Arabic-Indic digits to Latin digits.
String latinDigits(String input) {
  final StringBuffer buffer = StringBuffer();
  for (final int rune in input.runes) {
    if (rune >= 0x0660 && rune <= 0x0669) {
      buffer.writeCharCode(0x30 + rune - 0x0660);
    } else if (rune >= 0x06F0 && rune <= 0x06F9) {
      buffer.writeCharCode(0x30 + rune - 0x06F0);
    } else {
      buffer.writeCharCode(rune);
    }
  }
  return buffer.toString();
}
