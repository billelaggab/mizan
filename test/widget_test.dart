import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mizan/app/app.dart';
import 'package:mizan/core/app_info.dart';
import 'package:mizan/core/l10n/generated/app_localizations.dart';
import 'package:mizan/core/localization/supported_locales.dart';

Future<SharedPreferences> _prefs([
  Map<String, Object> values = const <String, Object>{},
]) async {
  SharedPreferences.setMockInitialValues(values);
  return SharedPreferences.getInstance();
}

Future<void> _pumpApp(WidgetTester tester, SharedPreferences prefs) async {
  await tester.pumpWidget(MizanApp(preferences: prefs));
  await tester.pumpAndSettle();
}

TextDirection _appDirection(WidgetTester tester) =>
    Directionality.of(tester.element(find.byType(Scaffold)));

Future<AppLocalizations> _localizations(String code) =>
    AppLocalizations.delegate.load(Locale(code));

/// Scrolls the home page until [text] is visible (it can be below the fold).
Future<void> _scrollTo(WidgetTester tester, String text) async {
  await tester.scrollUntilVisible(
    find.text(text),
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
}

void _jumpToTop(WidgetTester tester) {
  tester
      .state<ScrollableState>(find.byType(Scrollable).first)
      .position
      .jumpTo(0);
}

void main() {
  testWidgets('uses Arabic and RTL when the device language is unsupported', (
    WidgetTester tester,
  ) async {
    tester.platformDispatcher.localesTestValue = const <Locale>[Locale('zh')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await _pumpApp(tester, await _prefs());

    final AppLocalizations ar = await _localizations('ar');
    expect(find.text(ar.appTagline), findsOneWidget);
    expect(_appDirection(tester), TextDirection.rtl);
    await _scrollTo(tester, ar.versionLabel(kAppVersion));
    expect(find.text(ar.versionLabel(kAppVersion)), findsOneWidget);
  });

  testWidgets('follows the device language when it is supported', (
    WidgetTester tester,
  ) async {
    tester.platformDispatcher.localesTestValue = const <Locale>[Locale('fr')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await _pumpApp(tester, await _prefs());

    final AppLocalizations fr = await _localizations('fr');
    expect(find.text(fr.appTagline), findsOneWidget);
    expect(_appDirection(tester), TextDirection.ltr);
  });

  testWidgets('restores the saved language on startup', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester, await _prefs(<String, Object>{'app.locale': 'de'}));

    final AppLocalizations de = await _localizations('de');
    expect(find.text(de.appTagline), findsOneWidget);
  });

  testWidgets('switching language updates the UI and persists the choice', (
    WidgetTester tester,
  ) async {
    tester.platformDispatcher.localesTestValue = const <Locale>[Locale('ar')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    final SharedPreferences prefs = await _prefs();
    await _pumpApp(tester, prefs);

    final AppLocalizations ar = await _localizations('ar');
    expect(find.text(ar.appTagline), findsOneWidget);

    await tester.tap(find.byIcon(Icons.translate_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    final AppLocalizations en = await _localizations('en');
    expect(find.text(en.appTagline), findsOneWidget);
    expect(_appDirection(tester), TextDirection.ltr);
    expect(prefs.getString('app.locale'), 'en');
  });

  testWidgets('every supported language can be selected', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester, await _prefs());

    for (final Locale locale in kSupportedLocales) {
      final String nativeName = kLocaleNativeNames[locale.languageCode]!;
      final AppLocalizations l10n = await _localizations(locale.languageCode);

      _jumpToTop(tester);
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.translate_rounded));
      await tester.pumpAndSettle();
      await tester.tap(find.text(nativeName).last);
      await tester.pumpAndSettle();

      expect(
        find.text(l10n.appTagline),
        findsOneWidget,
        reason: 'Tagline missing for ${locale.languageCode}',
      );

      await _scrollTo(tester, l10n.versionLabel(kAppVersion));
      expect(
        find.text(l10n.versionLabel(kAppVersion)),
        findsOneWidget,
        reason: 'Version label missing for ${locale.languageCode}',
      );
    }
  });
}
