import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:mizan/core/app_info.dart';

const List<String> _locales = <String>['en', 'ar', 'fr', 'es', 'de'];

String _read(String path) {
  final File file = File(path);
  expect(file.existsSync(), isTrue, reason: 'Missing required file: $path');
  return file.readAsStringSync();
}

Map<String, dynamic> _arb(String code) =>
    jsonDecode(_read('lib/core/l10n/app_$code.arb')) as Map<String, dynamic>;

/// Only escapes the characters that matter in HTML text nodes, matching the
/// generator used for docs/privacy-policy.html.
String _escapeHtmlText(String value) => value
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;');

String _listingField(String markdown, String heading) {
  final RegExp pattern = RegExp(
    '## ${RegExp.escape(heading)}\\s*\\n+```text\\n([\\s\\S]*?)\\n```',
  );
  final RegExpMatch? match = pattern.firstMatch(markdown);
  expect(match, isNotNull, reason: 'Missing section "$heading"');
  return match!.group(1)!.trim();
}

Iterable<File> _sourceFiles() sync* {
  yield File('README.md');
  yield File('android/app/src/main/AndroidManifest.xml');
  for (final String directory in <String>['lib', 'docs']) {
    final Directory dir = Directory(directory);
    if (!dir.existsSync()) {
      continue;
    }
    for (final FileSystemEntity entity in dir.listSync(recursive: true)) {
      if (entity is File &&
          (entity.path.endsWith('.dart') ||
              entity.path.endsWith('.arb') ||
              entity.path.endsWith('.md') ||
              entity.path.endsWith('.html'))) {
        yield entity;
      }
    }
  }
}

void main() {
  group('Privacy policy', () {
    test(
      'hosted HTML matches every in-app privacy string in all languages',
      () {
        final String html = _read('docs/privacy-policy.html');
        expect(html, contains('lang="ar"'));
        expect(html, contains('dir="rtl"'));

        for (final String code in _locales) {
          expect(
            html,
            contains('id="$code"'),
            reason: 'Missing language section "$code"',
          );
          expect(html, contains('lang="$code" dir='));
          final Map<String, dynamic> arb = _arb(code);
          final Iterable<String> keys = arb.keys.where(
            (String key) => key.startsWith('privacy') && !key.startsWith('@'),
          );
          expect(keys, isNotEmpty, reason: 'No privacy keys for $code');
          for (final String key in keys) {
            String value = arb[key] as String;
            if (key == 'privacyEffectiveDate') {
              value = value.replaceAll('{date}', kPrivacyPolicyEffectiveDate);
            }
            expect(
              html,
              contains(_escapeHtmlText(value)),
              reason: 'Hosted policy is out of sync with $code/$key',
            );
          }
        }
        expect(html, contains('https://policies.google.com/privacy'));
        expect(html, contains(kProjectIssuesUrl));
        expect(html, contains(kPrivacyPolicyEffectiveDate));
        expect(html, contains('Google AdMob'));
      },
    );

    test('in-app policy keys and effective date are complete', () {
      final Map<String, dynamic> en = _arb('en');
      for (final String key in <String>[
        'privacyPolicyTitle',
        'privacyEffectiveDate',
        'privacyIntro',
        'privacyIndependentBody',
        'privacyLocalTitle',
        'privacyLocalBody',
        'privacyAdsTitle',
        'privacyAdsBody',
        'privacyGoogleBody',
        'privacyNoCollectTitle',
        'privacyNoCollectBody',
        'privacyChildrenTitle',
        'privacyChildrenBody',
        'privacyRetentionTitle',
        'privacyRetentionBody',
        'privacyChangesTitle',
        'privacyChangesBody',
        'privacyContactTitle',
        'privacyContactBody',
      ]) {
        expect(en[key], isA<String>(), reason: 'Missing $key');
        expect((en[key] as String).trim(), isNotEmpty);
      }
      final String contact = en['privacyContactBody'] as String;
      expect(contact, contains(kProjectIssuesUrl));
      expect(
        en['privacyGoogleBody'],
        contains('https://policies.google.com/privacy'),
      );
    });
  });

  group('Play store listing', () {
    test('all five localized listings respect Play length limits', () {
      final List<String> disclaimerPhrases = <String>[
        'not an official invoice',
        'ليست فاتورة رسمية',
        'non une facture officielle',
        'no una factura oficial',
        'keine offizielle rechnung',
      ];
      for (int i = 0; i < _locales.length; i++) {
        final String code = _locales[i];
        final String listing = _read('docs/play/store-listing/$code.md');
        final String title = _listingField(listing, 'App name');
        final String short = _listingField(listing, 'Short description');
        final String full = _listingField(listing, 'Full description');
        final String whatsNew = _listingField(
          listing,
          "Release notes (What's new)",
        );

        expect(title.length, inInclusiveRange(1, 30), reason: '$code title');
        expect(short.length, inInclusiveRange(1, 80), reason: '$code short');
        expect(full.length, inInclusiveRange(1, 4000), reason: '$code full');
        expect(
          whatsNew.length,
          inInclusiveRange(1, 500),
          reason: '$code release notes',
        );
        expect(
          full.toLowerCase(),
          contains(disclaimerPhrases[i]),
          reason: '$code missing estimates-only disclaimer',
        );
        expect(
          full.toLowerCase(),
          isNot(contains('best app')),
          reason: '$code should avoid superlatives',
        );
        expect(title.toLowerCase(), isNot(contains('official')));
      }
    });

    test('store listing README covers the graphic asset checklist', () {
      final String readme = _read('docs/play/store-listing/README.md');
      for (final String token in <String>[
        '512',
        '1024',
        'Feature graphic',
        'screenshots',
        'App icon',
        'Alyamama',
        'feature_graphic_ar_1024x500.png',
      ]) {
        expect(readme, contains(token), reason: 'Missing "$token"');
      }
    });

    test('Play icon, feature graphic and launcher icons are valid PNGs', () {
      void expectPng(String path, int width, int height) {
        final File file = File(path);
        expect(file.existsSync(), isTrue, reason: 'Missing $path');
        final List<int> bytes = file.readAsBytesSync();
        // PNG signature and IHDR width/height (big-endian 32-bit integers).
        expect(bytes.sublist(0, 8), <int>[
          137,
          80,
          78,
          71,
          13,
          10,
          26,
          10,
        ], reason: '$path is not a PNG');
        int at(int offset) =>
            (bytes[offset] << 24) |
            (bytes[offset + 1] << 16) |
            (bytes[offset + 2] << 8) |
            bytes[offset + 3];
        expect(at(16), width, reason: '$path width');
        expect(at(20), height, reason: '$path height');
      }

      expectPng('docs/play/store-listing/assets/play_icon_512.png', 512, 512);
      expectPng(
        'docs/play/store-listing/assets/feature_graphic_1024x500.png',
        1024,
        500,
      );
      expectPng(
        'docs/play/store-listing/assets/feature_graphic_ar_1024x500.png',
        1024,
        500,
      );
      const Map<String, int> densities = <String, int>{
        'mdpi': 48,
        'hdpi': 72,
        'xhdpi': 96,
        'xxhdpi': 144,
        'xxxhdpi': 192,
      };
      densities.forEach((String density, int size) {
        expectPng(
          'android/app/src/main/res/mipmap-$density/ic_launcher.png',
          size,
          size,
        );
      });
    });

    test(
      'README banners embed the store feature graphic in every language',
      () {
        const Map<String, String> readmes = <String, String>{
          'README.md':
              'docs/play/store-listing/assets/feature_graphic_1024x500.png',
          'docs/README.ar.md':
              'play/store-listing/assets/feature_graphic_ar_1024x500.png',
          'docs/README.fr.md':
              'play/store-listing/assets/feature_graphic_1024x500.png',
          'docs/README.es.md':
              'play/store-listing/assets/feature_graphic_1024x500.png',
          'docs/README.de.md':
              'play/store-listing/assets/feature_graphic_1024x500.png',
        };
        readmes.forEach((String path, String image) {
          final String readme = _read(path);
          final RegExpMatch? match = RegExp(r'!\[[^\]]*\]\(([^)]+)\)')
              .firstMatch(readme);
          expect(match, isNotNull, reason: '$path has no embedded image');
          expect(match!.group(1), image, reason: '$path must embed $image');
          final String asset = path.startsWith('docs/') ? 'docs/$image' : image;
          expect(
            File(asset).existsSync(),
            isTrue,
            reason: 'Missing ${File(asset).path}',
          );
        });
      },
    );
  });

  group('Play Console documentation', () {
    test('data safety covers every Google Mobile Ads data category', () {
      final String doc = _read('docs/play/data-safety.md');
      for (final String token in <String>[
        'Approximate location',
        'App interactions',
        'Crash logs',
        'Diagnostics',
        'Device or other IDs',
        'Advertising or marketing',
        'Fraud prevention',
        'encrypted in transit',
        'No account',
      ]) {
        expect(doc, contains(token), reason: 'Missing "$token"');
      }
      expect(
        doc,
        contains(
          'https://developers.google.com/admob/android/privacy/play-data-disclosure',
        ),
      );
    });

    test('app content doc lists privacy URL and key declarations', () {
      final String doc = _read('docs/play/app-content.md');
      expect(doc, contains(kPrivacyPolicyUrl));
      for (final String token in <String>[
        'Ads',
        'App access',
        'Content rating',
        'Target audience',
        'Advertising ID',
        'Data safety',
        'Government app',
        'Financial features',
        '13+',
      ]) {
        expect(doc, contains(token), reason: 'Missing "$token"');
      }
    });

    test('permissions doc documents all merged manifest permissions', () {
      final String doc = _read('docs/play/permissions.md');
      for (final String token in <String>[
        'android.permission.INTERNET',
        'ACCESS_NETWORK_STATE',
        'com.google.android.gms.permission.AD_ID',
        'ACCESS_ADSERVICES_AD_ID',
        'ACCESS_ADSERVICES_ATTRIBUTION',
        'ACCESS_ADSERVICES_TOPICS',
        'WAKE_LOCK',
        'FOREGROUND_SERVICE',
        'QUERY_ALL_PACKAGES',
      ]) {
        expect(doc, contains(token), reason: 'Missing "$token"');
      }
    });

    test('release checklist covers production IDs, signing and AAB', () {
      final String doc = _read('docs/play/release-checklist.md');
      for (final String token in <String>[
        'privacy-policy.html',
        'ADMOB_ANDROID_BANNER_ID',
        'admobAppId',
        'key.properties',
        'flutter build appbundle',
        'app-release.aab',
        'bundletool',
        'Internal testing',
        'closed testing',
      ]) {
        expect(doc, contains(token), reason: 'Missing "$token"');
      }
    });

    test('main manifest declares only INTERNET and the AdMob app ID', () {
      final String manifest = _read('android/app/src/main/AndroidManifest.xml');
      expect(manifest, contains('android.permission.INTERNET'));
      expect(manifest, contains('com.google.android.gms.ads.APPLICATION_ID'));
      expect(manifest, contains(r'${admobAppId}'));
      expect(manifest, contains('android:label="Mizan"'));

      final Iterable<RegExpMatch> permissions = RegExp(
        r'<uses-permission[^>]*android:name="([^"]+)"',
      ).allMatches(manifest);
      expect(permissions.map((RegExpMatch m) => m.group(1)).toList(), <String>[
        'android.permission.INTERNET',
      ]);
      for (final String dangerous in <String>[
        'ACCESS_FINE_LOCATION',
        'ACCESS_COARSE_LOCATION',
        'CAMERA',
        'RECORD_AUDIO',
        'READ_CONTACTS',
        'READ_EXTERNAL_STORAGE',
        'READ_MEDIA_IMAGES',
        'QUERY_ALL_PACKAGES',
      ]) {
        expect(manifest, isNot(contains(dangerous)));
      }
    });
  });

  test('no utility provider or third-party brand is named in app or docs', () {
    final List<String> forbidden = <String>[
      'sonel'
          'gaz',
      'سون'
          'لغاز',
    ];
    for (final File file in _sourceFiles()) {
      if (!file.existsSync()) {
        continue;
      }
      final String content = file.readAsStringSync().toLowerCase();
      for (final String term in forbidden) {
        expect(
          content.contains(term.toLowerCase()),
          isFalse,
          reason: 'Forbidden brand term found in ${file.path}',
        );
      }
    }
  });
}
