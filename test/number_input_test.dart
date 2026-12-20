import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/features/calculator/presentation/number_input.dart';

void main() {
  group('parseLocalizedNumber', () {
    test('parses plain and decimal Latin numbers', () {
      expect(parseLocalizedNumber('0'), 0);
      expect(parseLocalizedNumber('300'), 300);
      expect(parseLocalizedNumber('1420.19'), 1420.19);
      expect(parseLocalizedNumber('  12.5  '), 12.5);
      expect(parseLocalizedNumber('+7.25'), 7.25);
    });

    test('accepts comma and Arabic decimal marks', () {
      expect(parseLocalizedNumber('1420,19'), 1420.19);
      expect(parseLocalizedNumber('9٫45'), 9.45);
    });

    test('accepts Arabic-Indic and Extended Arabic-Indic digits', () {
      expect(parseLocalizedNumber('٣٠٠'), 300);
      expect(parseLocalizedNumber('٣٠٠٫٥'), 300.5);
      expect(parseLocalizedNumber('۱۲۳'), 123);
    });

    test('keeps negative values for the caller to reject', () {
      expect(parseLocalizedNumber('-5'), -5);
      expect(parseLocalizedNumber('−5'), isNull);
    });

    test('rejects empty, malformed and grouped input', () {
      expect(parseLocalizedNumber(null), isNull);
      expect(parseLocalizedNumber(''), isNull);
      expect(parseLocalizedNumber('   '), isNull);
      expect(parseLocalizedNumber('1.2.3'), isNull);
      expect(parseLocalizedNumber('1,2,3'), isNull);
      expect(parseLocalizedNumber('1,420.19'), isNull);
      expect(parseLocalizedNumber('1٬420'), isNull);
      expect(parseLocalizedNumber('12 345'), isNull);
      expect(parseLocalizedNumber('abc'), isNull);
      expect(parseLocalizedNumber('12kWh'), isNull);
      expect(parseLocalizedNumber('-'), isNull);
      expect(parseLocalizedNumber('+'), isNull);
      expect(parseLocalizedNumber('5-'), isNull);
      expect(parseLocalizedNumber('--5'), isNull);
    });
  });
}
