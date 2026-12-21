import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mizan/app/app.dart';
import 'package:mizan/core/app_info.dart';
import 'package:mizan/core/l10n/generated/app_localizations.dart';
import 'package:mizan/core/localization/supported_locales.dart';

Future<AppLocalizations> _localizations(String code) =>
    AppLocalizations.delegate.load(Locale(code));

Future<SharedPreferences> _prefs(String locale) async {
  SharedPreferences.setMockInitialValues(<String, Object>{
    'app.locale': locale,
  });
  return SharedPreferences.getInstance();
}

Future<void> _pumpApp(
  WidgetTester tester, {
  required SharedPreferences prefs,
  Size size = const Size(1080, 5000),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(MizanApp(preferences: prefs));
  await tester.pumpAndSettle();
}

Future<void> _openPolicy(WidgetTester tester) async {
  final Finder button = find.byKey(const Key('privacy-policy-button'));
  if (button.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      button,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
  }
  expect(button, findsOneWidget);
  await tester.ensureVisible(button);
  await tester.pumpAndSettle();
  await tester.tap(button);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('home privacy policy button opens the full offline policy', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester, prefs: await _prefs('en'));
    final AppLocalizations en = await _localizations('en');

    await _openPolicy(tester);

    expect(find.byKey(const Key('privacy-policy-page')), findsOneWidget);
    expect(find.text(en.privacyPolicyTitle), findsWidgets);
    expect(
      find.text(en.privacyEffectiveDate(kPrivacyPolicyEffectiveDate)),
      findsOneWidget,
    );
    expect(find.text(en.privacyIntro), findsOneWidget);
    expect(find.text(en.privacyIndependentBody), findsOneWidget);
    expect(find.text(en.privacyLocalTitle), findsOneWidget);
    expect(find.text(en.privacyLocalBody), findsOneWidget);
    expect(find.text(en.privacyAdsTitle), findsOneWidget);
    expect(find.textContaining(en.privacyAdsBody), findsOneWidget);
    expect(find.textContaining(en.privacyContactBody), findsOneWidget);
    expect(find.textContaining(kProjectIssuesUrl), findsWidgets);
    expect(tester.takeException(), isNull);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('privacy-policy-page')), findsNothing);
    expect(find.byKey(const Key('privacy-policy-button')), findsOneWidget);
  });

  testWidgets('privacy policy is localized in Arabic with RTL layout', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester, prefs: await _prefs('ar'));
    final AppLocalizations ar = await _localizations('ar');

    await _openPolicy(tester);

    final Finder page = find.byKey(const Key('privacy-policy-page'));
    expect(page, findsOneWidget);
    expect(Directionality.of(tester.element(page)), TextDirection.rtl);
    expect(find.text(ar.privacyPolicyTitle), findsWidgets);
    expect(
      find.text(ar.privacyEffectiveDate(kPrivacyPolicyEffectiveDate)),
      findsOneWidget,
    );
    expect(find.text(ar.privacyIndependentBody), findsOneWidget);
    expect(find.text(ar.privacyLocalTitle), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('privacy policy fits a narrow phone in every language', (
    WidgetTester tester,
  ) async {
    for (final Locale locale in kSupportedLocales) {
      final SharedPreferences prefs = await _prefs(locale.languageCode);
      final AppLocalizations l10n = await _localizations(locale.languageCode);
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;

      await tester.pumpWidget(
        MizanApp(
          key: ValueKey<String>(locale.languageCode),
          preferences: prefs,
        ),
      );
      await tester.pumpAndSettle();

      await _openPolicy(tester);
      expect(
        find.byKey(const Key('privacy-policy-page')),
        findsOneWidget,
        reason: 'Policy page missing for ${locale.languageCode}',
      );
      expect(
        tester.takeException(),
        isNull,
        reason: 'Overflow or error opening policy in ${locale.languageCode}',
      );

      await tester.scrollUntilVisible(
        find.text(l10n.privacyContactTitle),
        300,
        scrollable: find.byType(Scrollable).last,
      );
      expect(
        find.text(l10n.privacyContactTitle),
        findsOneWidget,
        reason: 'Contact section missing for ${locale.languageCode}',
      );
      expect(
        tester.takeException(),
        isNull,
        reason: 'Overflow or error scrolling policy in ${locale.languageCode}',
      );
    }
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });

  test('privacy policy constants are consistent', () {
    expect(kPrivacyPolicyEffectiveDate, '2026-12-21');
    expect(
      kPrivacyPolicyUrl,
      'https://billelaggab.github.io/mizan/privacy-policy.html',
    );
    expect(kProjectIssuesUrl, 'https://github.com/billelaggab/mizan/issues');
  });
}
