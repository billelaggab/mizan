import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/core/l10n/generated/app_localizations.dart';

const String _arbDir = 'lib/core/l10n';

Map<String, dynamic> _readArb(String code) {
  final File file = File('$_arbDir/app_$code.arb');
  expect(file.existsSync(), isTrue, reason: 'Missing ARB file: ${file.path}');
  return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
}

/// Message keys of an ARB file, excluding `@@locale` and `@metadata` entries.
Set<String> _messageKeys(Map<String, dynamic> arb) =>
    arb.keys.where((String key) => !key.startsWith('@')).toSet();

void main() {
  final List<String> codes = AppLocalizations.supportedLocales
      .map((Locale locale) => locale.languageCode)
      .toList();

  test('Arabic is the first supported locale (fallback)', () {
    expect(codes.first, 'ar');
    expect(codes, containsAll(<String>['ar', 'en', 'fr', 'es', 'de']));
  });

  test('every supported locale has an ARB file', () {
    for (final String code in codes) {
      expect(
        File('$_arbDir/app_$code.arb').existsSync(),
        isTrue,
        reason: 'Missing app_$code.arb',
      );
    }
  });

  test('every ARB file declares its own @@locale', () {
    for (final String code in codes) {
      expect(_readArb(code)['@@locale'], code, reason: code);
    }
  });

  test('all locales define exactly the same keys as the template', () {
    final Set<String> template = _messageKeys(_readArb('en'));
    expect(template, isNotEmpty);
    for (final String code in codes) {
      expect(
        _messageKeys(_readArb(code)),
        equals(template),
        reason: 'Keys differ for locale "$code"',
      );
    }
  });

  test('no message is empty', () {
    for (final String code in codes) {
      _readArb(code).forEach((String key, dynamic value) {
        if (key.startsWith('@')) {
          return;
        }
        expect(value, isA<String>(), reason: '$code/$key must be a string');
        expect(
          (value as String).trim(),
          isNotEmpty,
          reason: '$code/$key is empty',
        );
      });
    }
  });

  test('the template declares a description for every message', () {
    final Map<String, dynamic> template = _readArb('en');
    for (final String key in _messageKeys(template)) {
      expect(
        template['@$key'],
        isA<Map<String, dynamic>>(),
        reason: 'Missing "@$key" metadata in the template',
      );
    }
  });
}
