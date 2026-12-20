import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mizan/app/app.dart';
import 'package:mizan/core/l10n/generated/app_localizations.dart';
import 'package:mizan/core/localization/supported_locales.dart';
import 'package:mizan/core/theme/app_font.dart';
import 'package:mizan/core/theme/font_controller.dart';
import 'package:mizan/core/theme/theme_controller.dart';

Future<SharedPreferences> _prefs([
  Map<String, Object> values = const <String, Object>{},
]) async {
  SharedPreferences.setMockInitialValues(values);
  return SharedPreferences.getInstance();
}

Future<void> _pumpApp(WidgetTester tester, SharedPreferences prefs) async {
  tester.platformDispatcher.localesTestValue = const <Locale>[Locale('en')];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  await tester.pumpWidget(MizanApp(preferences: prefs));
  await tester.pumpAndSettle();
}

Brightness _brightness(WidgetTester tester) =>
    Theme.of(tester.element(find.byType(Scaffold))).brightness;

ThemeData _theme(WidgetTester tester) =>
    Theme.of(tester.element(find.byType(Scaffold)));

void main() {
  test('ThemeController persists and restores the mode', () async {
    final SharedPreferences prefs = await _prefs();
    final ThemeController controller = ThemeController(preferences: prefs);

    expect(controller.value, ThemeMode.system);

    await controller.select(ThemeMode.dark);
    expect(prefs.getString(ThemeController.storageKey), 'dark');

    final ThemeController restored = ThemeController(preferences: prefs);
    expect(restored.value, ThemeMode.dark);
  });

  test('ThemeController falls back to system for unknown values', () async {
    final SharedPreferences prefs = await _prefs(<String, Object>{
      ThemeController.storageKey: 'purple',
    });
    expect(ThemeController(preferences: prefs).value, ThemeMode.system);
  });

  test('FontController persists and restores the font', () async {
    final SharedPreferences prefs = await _prefs();
    final FontController controller = FontController(preferences: prefs);

    expect(controller.value, AppFont.cairo);

    await controller.select(AppFont.alyamama);
    expect(prefs.getString(FontController.storageKey), 'alyamama');

    final FontController restored = FontController(preferences: prefs);
    expect(restored.value, AppFont.alyamama);
  });

  test('FontController falls back to Cairo for unknown values', () async {
    final SharedPreferences prefs = await _prefs(<String, Object>{
      FontController.storageKey: 'comic-sans',
    });
    expect(FontController(preferences: prefs).value, AppFont.cairo);
    expect(AppFont.fromName(null), AppFont.cairo);
  });

  testWidgets('app starts in light mode and can switch to dark', (
    WidgetTester tester,
  ) async {
    final SharedPreferences prefs = await _prefs();
    await _pumpApp(tester, prefs);

    final AppLocalizations l10n = await AppLocalizations.delegate.load(
      const Locale('en'),
    );

    expect(_brightness(tester), Brightness.light);

    await tester.tap(find.byIcon(Icons.brightness_auto_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.themeDark));
    await tester.pumpAndSettle();

    expect(_brightness(tester), Brightness.dark);
    expect(prefs.getString(ThemeController.storageKey), 'dark');
  });

  testWidgets('restores the saved dark mode on startup', (
    WidgetTester tester,
  ) async {
    final SharedPreferences prefs = await _prefs(<String, Object>{
      ThemeController.storageKey: 'dark',
    });
    await _pumpApp(tester, prefs);

    expect(_brightness(tester), Brightness.dark);
  });

  testWidgets('applies the default Cairo font to the whole theme', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester, await _prefs());

    final ThemeData theme = _theme(tester);
    expect(theme.textTheme.bodyMedium?.fontFamily, 'Cairo');
    expect(theme.textTheme.titleMedium?.fontFamily, 'Cairo');
    expect(theme.textTheme.displaySmall?.fontFamily, 'Cairo');
  });

  testWidgets('every bundled font can be selected and applied', (
    WidgetTester tester,
  ) async {
    final SharedPreferences prefs = await _prefs();
    await _pumpApp(tester, prefs);

    for (final AppFont font in AppFont.values) {
      await tester.tap(find.byIcon(Icons.text_format_rounded));
      await tester.pumpAndSettle();
      await tester.tap(find.text(font.label));
      await tester.pumpAndSettle();

      expect(
        _theme(tester).textTheme.bodyMedium?.fontFamily,
        font.family,
        reason: '${font.label} was not applied to body text',
      );
      expect(
        _theme(tester).textTheme.displaySmall?.fontFamily,
        font.family,
        reason: '${font.label} was not applied to display text',
      );
      expect(
        AppFont.fromName(prefs.getString(FontController.storageKey)),
        font,
        reason: '${font.label} was not persisted',
      );
    }
  });

  testWidgets('restores the saved font on startup', (
    WidgetTester tester,
  ) async {
    final SharedPreferences prefs = await _prefs(<String, Object>{
      FontController.storageKey: 'alyamama',
    });
    await _pumpApp(tester, prefs);

    expect(_theme(tester).textTheme.bodyMedium?.fontFamily, 'Alyamama');
  });

  testWidgets('home fits a narrow phone in every language without overflow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final Locale locale in kSupportedLocales) {
      final SharedPreferences prefs = await _prefs(<String, Object>{
        'app.locale': locale.languageCode,
      });
      await tester.pumpWidget(
        MizanApp(key: ValueKey<String>(locale.languageCode), preferences: prefs),
      );
      await tester.pumpAndSettle();

      expect(
        tester.takeException(),
        isNull,
        reason: 'Overflow or error in ${locale.languageCode}',
      );
    }
  });

  testWidgets('home lists the four calculators', (WidgetTester tester) async {
    await _pumpApp(tester, await _prefs());

    final AppLocalizations l10n = await AppLocalizations.delegate.load(
      const Locale('en'),
    );

    expect(find.text(l10n.serviceElectricity), findsOneWidget);
    expect(find.text(l10n.serviceGas), findsOneWidget);
    expect(find.text(l10n.serviceWater), findsOneWidget);
    expect(find.text(l10n.serviceSalary), findsOneWidget);
    expect(find.text(l10n.comingSoon), findsNWidgets(2));
    expect(find.text(l10n.homeSectionServices), findsOneWidget);
  });
}
