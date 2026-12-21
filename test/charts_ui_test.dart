import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mizan/app/app.dart';
import 'package:mizan/core/l10n/generated/app_localizations.dart';
import 'package:mizan/features/calculator/domain/bill_calculator.dart';
import 'package:mizan/features/calculator/domain/bill_input.dart';
import 'package:mizan/features/calculator/domain/bill_result.dart';
import 'package:mizan/features/calculator/domain/tariffs.dart';
import 'package:mizan/features/calculator/presentation/bill_formatter.dart';
import 'package:mizan/features/home/widgets/service_card.dart';

Future<AppLocalizations> _localizations(String code) =>
    AppLocalizations.delegate.load(Locale(code));

Future<void> _pumpApp(
  WidgetTester tester, {
  String locale = 'en',
  Size size = const Size(1080, 5000),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  SharedPreferences.setMockInitialValues(<String, Object>{
    'app.locale': locale,
  });
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(MizanApp(preferences: prefs));
  await tester.pumpAndSettle();
}

Future<void> _openCalculator(
  WidgetTester tester,
  String serviceTitle,
) async {
  await tester.tap(find.widgetWithText(ServiceCard, serviceTitle));
  await tester.pumpAndSettle();
}

Future<void> _calculate(WidgetTester tester, String fieldKey, String value) async {
  await tester.enterText(find.byKey(Key(fieldKey)), value);
  await tester.tap(find.byKey(const Key('calculate-button')));
  await tester.pumpAndSettle();
}

Future<void> _backToHome(WidgetTester tester) async {
  tester.state<NavigatorState>(find.byType(Navigator).first).pop();
  await tester.pumpAndSettle();
  tester.state<NavigatorState>(find.byType(Navigator).first).pop();
  await tester.pumpAndSettle();
}

Future<void> _openChartsFromHome(
  WidgetTester tester,
  AppLocalizations l10n,
) async {
  final Finder card = find.text(l10n.chartsTitle);
  if (card.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      card,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
  } else {
    await tester.ensureVisible(card);
    await tester.pumpAndSettle();
  }
  await tester.tap(card);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('empty history shows the charts placeholder', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    final AppLocalizations en = await _localizations('en');

    expect(find.text(en.chartsTitle), findsOneWidget);
    expect(find.text(en.chartsSubtitle), findsOneWidget);

    await _openChartsFromHome(tester, en);
    expect(find.text(en.chartsTitle), findsOneWidget);
    expect(find.text(en.chartsEmptyTitle), findsOneWidget);
    expect(find.text(en.chartsEmptyBody), findsOneWidget);
    expect(find.byKey(const Key('monthly-spend-chart')), findsNothing);
    expect(find.byKey(const Key('energy-mix-chart')), findsNothing);
  });

  testWidgets('charts render monthly spending and energy mix from history', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    final AppLocalizations en = await _localizations('en');
    final BillFormatter fmt = BillFormatter('en');

    await _openCalculator(tester, en.serviceElectricity);
    await _calculate(tester, 'electricity-kwh', '300');
    await _backToHome(tester);

    await _openCalculator(tester, en.serviceGas);
    await _calculate(tester, 'gas-volume', '250');
    await _backToHome(tester);

    final BillResult electricity = BillCalculator.calculate(
      BillInput(
        electricity: ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54M,
          pmd: 4,
          kwh: 300,
        ),
        usage: UsageCategory.household,
        location: BillingLocation.fromWilaya(wilayaCode: '16'),
      ),
    );
    final BillResult gas = BillCalculator.calculate(
      BillInput(
        gas: GasInput.cubicMeters(
          tariff: GasTariff.progressive23M,
          cubicMeters: 250,
        ),
        usage: UsageCategory.household,
        location: BillingLocation.fromWilaya(wilayaCode: '16'),
      ),
    );
    final double total = electricity.electricity!.totalTtc + gas.gas!.totalTtc;

    await _openChartsFromHome(tester, en);
    expect(find.byKey(const Key('monthly-spend-chart')), findsOneWidget);
    expect(find.byKey(const Key('energy-mix-chart')), findsOneWidget);
    expect(find.text(en.chartsMonthlyTitle), findsOneWidget);
    expect(find.text(en.chartsMonthlySubtitle), findsOneWidget);
    expect(find.text(en.chartsMonthlyTotal), findsOneWidget);
    expect(find.text(en.chartsMonthlyAverage), findsOneWidget);
    expect(find.text(en.chartsEnergyMixTitle), findsOneWidget);
    expect(find.text(en.chartsEnergyMixSubtitle), findsOneWidget);
    expect(find.text(en.serviceElectricity), findsWidgets);
    expect(find.text(en.serviceGas), findsWidgets);
    expect(find.text(en.chartsNoRecent), findsNothing);
    expect(fmt.money(total, en.currencyDa), isNotEmpty);
    expect(
      find.text(fmt.money(total, en.currencyDa)),
      findsWidgets,
    );
  });

  testWidgets('history app bar opens the charts screen', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    final AppLocalizations en = await _localizations('en');

    await _openCalculator(tester, en.serviceElectricity);
    await _calculate(tester, 'electricity-kwh', '300');
    await _backToHome(tester);

    await tester.tap(find.text(en.historyViewAll));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(en.chartsTitle));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('monthly-spend-chart')), findsOneWidget);
    expect(find.byKey(const Key('energy-mix-chart')), findsOneWidget);
  });

  testWidgets('charts render in Arabic with RTL layout', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester, locale: 'ar');
    final AppLocalizations ar = await _localizations('ar');

    await _openCalculator(tester, ar.serviceElectricity);
    await _calculate(tester, 'electricity-kwh', '300');
    await _backToHome(tester);

    await _openChartsFromHome(tester, ar);
    expect(find.byKey(const Key('monthly-spend-chart')), findsOneWidget);
    expect(find.byKey(const Key('energy-mix-chart')), findsOneWidget);
    expect(find.text(ar.chartsMonthlyTitle), findsOneWidget);
    expect(find.text(ar.chartsMonthlyTotal), findsOneWidget);
    expect(find.text(ar.chartsMonthlyAverage), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('charts lay out on a narrow screen without overflow', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester, size: const Size(320, 700));
    final AppLocalizations en = await _localizations('en');

    await _openCalculator(tester, en.serviceElectricity);
    await _calculate(tester, 'electricity-kwh', '300');
    await _backToHome(tester);

    await _openChartsFromHome(tester, en);

    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('monthly-spend-chart')), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byKey(const Key('energy-mix-chart')),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('energy-mix-chart')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
