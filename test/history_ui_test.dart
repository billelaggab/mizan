import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mizan/app/app.dart';
import 'package:mizan/core/l10n/generated/app_localizations.dart';
import 'package:mizan/features/calculator/domain/bill_calculator.dart';
import 'package:mizan/features/calculator/domain/bill_input.dart';
import 'package:mizan/features/calculator/domain/tariffs.dart';
import 'package:mizan/features/calculator/presentation/bill_formatter.dart';
import 'package:mizan/features/calculator/presentation/history_page.dart';
import 'package:mizan/features/calculator/presentation/widgets/history_card.dart';
import 'package:mizan/features/home/widgets/service_card.dart';

Future<AppLocalizations> _localizations(String code) =>
    AppLocalizations.delegate.load(Locale(code));

Future<SharedPreferences> _pumpApp(
  WidgetTester tester, {
  String locale = 'en',
  SharedPreferences? existing,
  Map<String, Object> extra = const <String, Object>{},
}) async {
  tester.view.physicalSize = const Size(1080, 5000);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  SharedPreferences prefs;
  if (existing != null) {
    prefs = existing;
  } else {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'app.locale': locale,
      ...extra,
    });
    prefs = await SharedPreferences.getInstance();
  }
  await tester.pumpWidget(MizanApp(preferences: prefs));
  await tester.pumpAndSettle();
  return prefs;
}

Future<void> _openCalculator(WidgetTester tester, String serviceTitle) async {
  await tester.tap(find.widgetWithText(ServiceCard, serviceTitle));
  await tester.pumpAndSettle();
}

Future<void> _calculateElectricity(
  WidgetTester tester,
  String kwh,
) async {
  final AppLocalizations en = await _localizations('en');
  await _openCalculator(tester, en.serviceElectricity);
  await tester.enterText(find.byKey(const Key('electricity-kwh')), kwh);
  await tester.tap(find.byKey(const Key('calculate-button')));
  await tester.pumpAndSettle();
}

Future<void> _popRoute(WidgetTester tester) async {
  tester.state<NavigatorState>(find.byType(Navigator).first).pop();
  await tester.pumpAndSettle();
}

Future<void> _backToHome(WidgetTester tester) async {
  await _popRoute(tester);
  await _popRoute(tester);
}

void main() {
  testWidgets('home starts with an empty history placeholder', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    final AppLocalizations en = await _localizations('en');

    expect(find.text(en.historyRecent), findsOneWidget);
    expect(find.text(en.historyEmptyTitle), findsOneWidget);
    expect(find.text(en.historyViewAll), findsNothing);
    expect(find.byType(HistoryCard), findsNothing);
  });

  testWidgets('a calculated bill is saved and can be reopened from history', (
    WidgetTester tester,
  ) async {
    final SharedPreferences prefs = await _pumpApp(tester);
    final AppLocalizations en = await _localizations('en');
    final BillFormatter fmt = BillFormatter('en');
    final double expectedTotal = BillCalculator.calculate(
      BillInput(
        electricity: ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54M,
          pmd: 4,
          kwh: 300,
        ),
        usage: UsageCategory.household,
        location: BillingLocation.fromWilaya(wilayaCode: '16'),
        payment: PaymentChannel.cash,
      ),
    ).totalDue;

    await _calculateElectricity(tester, '300');
    expect(find.text(en.resultTitle), findsOneWidget);

    await _backToHome(tester);
    expect(find.text(en.historyEmptyTitle), findsNothing);
    expect(find.text(en.historyViewAll), findsOneWidget);
    expect(find.byType(HistoryCard), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(HistoryCard),
        matching: find.text(fmt.money(expectedTotal, en.currencyDa)),
      ),
      findsOneWidget,
    );

    // The entry survives an app restart using the same preferences.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
    await tester.pumpWidget(
      MizanApp(key: UniqueKey(), preferences: prefs),
    );
    await tester.pumpAndSettle();
    expect(find.byType(HistoryCard), findsOneWidget);

    await tester.tap(find.text(en.historyViewAll));
    await tester.pumpAndSettle();
    expect(find.text(en.historyTitle), findsOneWidget);
    expect(find.byType(HistoryCard), findsOneWidget);

    await tester.tap(find.byType(HistoryCard));
    await tester.pumpAndSettle();
    expect(find.text(en.resultTitle), findsOneWidget);
    expect(find.text(fmt.money(expectedTotal, en.currencyDa)), findsWidgets);

    await _popRoute(tester);
    expect(find.text(en.historyTitle), findsOneWidget);
  });

  testWidgets('deleting one entry and clearing all update the history', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    final AppLocalizations en = await _localizations('en');

    await _calculateElectricity(tester, '100');
    await _backToHome(tester);
    await _calculateElectricity(tester, '250');
    await _backToHome(tester);

    expect(find.byType(HistoryCard), findsNWidgets(2));

    await tester.tap(find.text(en.historyViewAll));
    await tester.pumpAndSettle();
    expect(find.byType(HistoryCard), findsNWidgets(2));

    await tester.tap(find.byTooltip(en.historyDelete).first);
    await tester.pumpAndSettle();
    expect(find.byType(HistoryCard), findsOneWidget);
    expect(find.text(en.historyDeleted), findsOneWidget);

    await tester.tap(find.byTooltip(en.historyClearAll));
    await tester.pumpAndSettle();
    expect(find.text(en.historyClearConfirmTitle), findsOneWidget);
    expect(find.text(en.historyClearConfirmBody), findsOneWidget);

    await tester.tap(find.text(en.historyCancel));
    await tester.pumpAndSettle();
    expect(find.byType(HistoryCard), findsOneWidget);

    await tester.tap(find.byTooltip(en.historyClearAll));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, en.historyClear));
    await tester.pumpAndSettle();

    expect(find.byType(HistoryCard), findsNothing);
    expect(find.text(en.historyEmptyTitle), findsOneWidget);
    expect(find.text(en.historyEmptyBody), findsOneWidget);
    expect(find.byTooltip(en.historyClearAll), findsNothing);

    await _popRoute(tester);
    expect(find.text(en.historyEmptyTitle), findsOneWidget);
    expect(find.text(en.historyViewAll), findsNothing);
  });

  testWidgets('history screen renders in Arabic with RTL layout', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester, locale: 'ar');
    final AppLocalizations ar = await _localizations('ar');

    await _openCalculator(tester, ar.serviceElectricity);
    await tester.enterText(find.byKey(const Key('electricity-kwh')), '300');
    await tester.tap(find.byKey(const Key('calculate-button')));
    await tester.pumpAndSettle();
    await _backToHome(tester);

    expect(find.text(ar.historyRecent), findsOneWidget);
    expect(find.text(ar.historyViewAll), findsOneWidget);

    await tester.tap(find.text(ar.historyViewAll));
    await tester.pumpAndSettle();
    expect(find.text(ar.historyTitle), findsOneWidget);
    expect(find.byType(HistoryCard), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('history page shows its empty state', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    final AppLocalizations en = await _localizations('en');

    // The home page hides "View all" when empty; open the page directly.
    final NavigatorState navigator = tester.state<NavigatorState>(
      find.byType(Navigator).first,
    );
    navigator.push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const HistoryPage(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(en.historyTitle), findsOneWidget);
    expect(find.text(en.historyEmptyTitle), findsOneWidget);
    expect(find.text(en.historyEmptyBody), findsOneWidget);
    expect(find.byTooltip(en.historyClearAll), findsNothing);
  });
}
