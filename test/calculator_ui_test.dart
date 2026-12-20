import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mizan/app/app.dart';
import 'package:mizan/core/l10n/generated/app_localizations.dart';
import 'package:mizan/features/calculator/domain/bill_calculator.dart';
import 'package:mizan/features/calculator/domain/bill_input.dart';
import 'package:mizan/features/calculator/domain/money.dart';
import 'package:mizan/features/calculator/domain/bill_result.dart';
import 'package:mizan/features/calculator/domain/tariffs.dart';
import 'package:mizan/features/calculator/presentation/bill_formatter.dart';

Future<AppLocalizations> _localizations(String code) =>
    AppLocalizations.delegate.load(Locale(code));

Future<void> _pumpApp(
  WidgetTester tester, {
  String locale = 'en',
}) async {
  tester.view.physicalSize = const Size(1080, 5000);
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
  await tester.tap(find.text(serviceTitle));
  await tester.pumpAndSettle();
}

Future<void> _tapCalculate(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('calculate-button')));
  await tester.pumpAndSettle();
}

Future<void> _chooseFromDropdown(
  WidgetTester tester,
  Key dropdownKey,
  String itemText, {
  double scrollDelta = 0,
}) async {
  await tester.tap(find.byKey(dropdownKey));
  await tester.pumpAndSettle();
  final Finder item = find.text(itemText);
  if (item.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      item,
      scrollDelta,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
  }
  await tester.ensureVisible(item.last);
  await tester.pumpAndSettle();
  await tester.tap(item.last);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('home cards open electricity and gas calculators only', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    final AppLocalizations en = await _localizations('en');

    await _openCalculator(tester, en.serviceElectricity);
    expect(find.text(en.calculatorTitle), findsOneWidget);
    expect(find.byKey(const Key('electricity-kwh')), findsOneWidget);
    expect(find.byKey(const Key('gas-volume')), findsNothing);
    expect(
      tester
          .widget<ChoiceChip>(
            find.widgetWithText(ChoiceChip, en.serviceElectricity),
          )
          .selected,
      isTrue,
    );

    await tester.pageBack();
    await tester.pumpAndSettle();
    await _openCalculator(tester, en.serviceGas);
    expect(find.text(en.calculatorTitle), findsOneWidget);
    expect(find.byKey(const Key('gas-volume')), findsOneWidget);
    expect(find.byKey(const Key('electricity-kwh')), findsNothing);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text(en.serviceWater));
    await tester.pumpAndSettle();
    expect(find.text(en.calculatorTitle), findsNothing);
    await tester.tap(find.text(en.serviceSalary));
    await tester.pumpAndSettle();
    expect(find.text(en.calculatorTitle), findsNothing);
  });

  testWidgets('calculates a progressive electricity bill in English', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    final AppLocalizations en = await _localizations('en');
    await _openCalculator(tester, en.serviceElectricity);

    await tester.enterText(find.byKey(const Key('electricity-kwh')), '300');
    await _tapCalculate(tester);

    final BillResult expected = BillCalculator.calculate(
      BillInput(
        electricity: ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54M,
          pmd: 4,
          kwh: 300,
        ),
        usage: UsageCategory.household,
        location: BillingLocation.fromWilaya(
          wilayaCode: '16',
          communeIsChefLieu: false,
        ),
        payment: PaymentChannel.cash,
      ),
    );
    final BillFormatter fmt = BillFormatter('en');
    final EnergyCharges charges = expected.electricity!;

    expect(find.text(en.resultTitle), findsOneWidget);
    expect(find.text(en.resultPeriod), findsOneWidget);
    expect(
      find.text(fmt.money(expected.totalDue, en.currencyDa)),
      findsWidgets,
    );
    expect(find.text(en.resultConsumptionHt), findsOneWidget);
    expect(
      find.text(fmt.money(charges.consumptionHt, en.currencyDa)),
      findsOneWidget,
    );
    expect(find.text(en.resultPrimeFixe), findsOneWidget);
    expect(find.text(en.resultVat9), findsWidgets);
    expect(find.text(en.resultTotalTtc), findsNWidgets(2));
    expect(find.textContaining(en.resultSupport('').split('(').first.trim()), findsNothing);
    expect(find.text(en.resultFixedDuty), findsOneWidget);
    expect(find.text(en.resultStampDuty), findsOneWidget);
    expect(find.text(en.resultAverages), findsOneWidget);
    expect(
      find.text(
        en.perDayKwh(fmt.quantity(charges.dailyConsumption)),
      ),
      findsOneWidget,
    );
    expect(
      find.text(fmt.money(charges.dailyCost, en.currencyDa)),
      findsOneWidget,
    );
    expect(find.text(en.resultTransparency), findsOneWidget);
    expect(find.text(en.disclaimerShort), findsOneWidget);
  });

  testWidgets('form validation reports missing, invalid and negative values', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    final AppLocalizations en = await _localizations('en');
    await _openCalculator(tester, en.serviceElectricity);

    await _tapCalculate(tester);
    expect(find.text(en.errorRequired), findsOneWidget);
    expect(find.text(en.errorFixFields), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('electricity-kwh')), 'abc');
    await tester.pump();
    expect(find.text(en.errorInvalidNumber), findsOneWidget);

    await tester.enterText(find.byKey(const Key('electricity-kwh')), '-5');
    await tester.pump();
    expect(find.text(en.errorNegativeNumber), findsOneWidget);

    await tester.enterText(find.byKey(const Key('electricity-kwh')), '0');
    await _tapCalculate(tester);
    expect(find.text(en.resultTitle), findsOneWidget);
  });

  testWidgets('gas validation covers PCS range and meter order', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    final AppLocalizations en = await _localizations('en');
    await _openCalculator(tester, en.serviceGas);

    await tester.enterText(find.byKey(const Key('gas-volume')), '1000');
    await tester.enterText(find.byKey(const Key('gas-pcs')), '20');
    await _tapCalculate(tester);
    expect(find.text(en.errorPcsRange), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('gas-pcs')), '9.45');
    await tester.tap(
      find.widgetWithText(ChoiceChip, en.gasInputModeMeter),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('gas-previous')), '200');
    await tester.enterText(find.byKey(const Key('gas-current')), '100');
    await _tapCalculate(tester);
    expect(find.text(en.errorIndexOrder), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('gas-current')), '250');
    await _tapCalculate(tester);

    final BillResult expected = BillCalculator.calculate(
      BillInput(
        gas: GasInput.fromMeterIndex(
          tariff: GasTariff.progressive23M,
          previousIndex: 200,
          currentIndex: 250,
        ),
        usage: UsageCategory.household,
        location: BillingLocation.fromWilaya(wilayaCode: '16'),
        payment: PaymentChannel.cash,
      ),
    );
    final BillFormatter fmt = BillFormatter('en');
    expect(find.text(en.resultTitle), findsOneWidget);
    expect(
      find.text(fmt.money(expected.totalDue, en.currencyDa)),
      findsWidgets,
    );
    expect(
      find.text(
        '${en.resultConsumption}: ${fmt.quantity(50 * kDefaultPcs)} '
        '${en.unitTh} · '
        '${en.resultVolume}: ${fmt.quantity(50)} ${en.unitM3} · '
        '${en.resultPcs}: ${fmt.quantity(9.45)} ${en.unitTh}/${en.unitM3}',
      ),
      findsOneWidget,
    );
  });

  testWidgets('combined TOU bill in Arabic with southern support', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester, locale: 'ar');
    final AppLocalizations ar = await _localizations('ar');
    await _openCalculator(tester, ar.serviceElectricity);
    expect(
      Directionality.of(tester.element(find.byType(Scaffold).last)),
      TextDirection.rtl,
    );

    await tester.tap(find.widgetWithText(ChoiceChip, ar.energyBoth));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('gas-volume')), findsOneWidget);

    await _chooseFromDropdown(
      tester,
      const Key('electricity-tariff'),
      ar.tariff51M,
    );

    await tester.enterText(
      find.byKey(const Key('electricity-slot-pointe')),
      '50',
    );
    await tester.enterText(
      find.byKey(const Key('electricity-slot-pleine')),
      '100',
    );
    await tester.enterText(
      find.byKey(const Key('electricity-slot-creux')),
      '200',
    );
    await tester.enterText(find.byKey(const Key('gas-volume')), '800');

    await _chooseFromDropdown(
      tester,
      const Key('wilaya-dropdown'),
      '01 · أدرار',
      scrollDelta: -300,
    );
    expect(find.text(ar.zoneSouthNote), findsOneWidget);

    await tester.tap(
      find.widgetWithText(ChoiceChip, ar.paymentOther),
    );
    await tester.pumpAndSettle();

    await _tapCalculate(tester);

    final BillResult expected = BillCalculator.calculate(
      BillInput(
        electricity: ElectricityInput.timeOfUse(
          tariff: ElectricityTariff.timeOfUse51M,
          pmd: 4,
          kwhBySlot: <ChargeSlot, double>{
            ChargeSlot.pointe: 50,
            ChargeSlot.pleine: 100,
            ChargeSlot.creux: 200,
          },
        ),
        gas: GasInput.cubicMeters(
          tariff: GasTariff.progressive23M,
          cubicMeters: 800,
          pcs: kDefaultPcs,
        ),
        usage: UsageCategory.household,
        location: BillingLocation.fromWilaya(wilayaCode: '01'),
        payment: PaymentChannel.other,
      ),
    );
    final BillFormatter fmt = BillFormatter('ar');

    expect(find.text(ar.resultTitle), findsOneWidget);
    expect(find.text(ar.resultSupport('65')), findsOneWidget);
    expect(find.text(ar.slotPointe), findsOneWidget);
    expect(find.text(ar.resultNoConsumption), findsNothing);
    expect(
      find.text(fmt.money(expected.totalDue, ar.currencyDa)),
      findsWidgets,
    );
    expect(
      find.text(
        ar.resultPerMonth(
          fmt.money(Money.round(expected.totalDue / kBillingMonths), ar.currencyDa),
        ),
      ),
      findsOneWidget,
    );
  });

  testWidgets('narrow Arabic screen lays out combined input and results', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    SharedPreferences.setMockInitialValues(<String, Object>{
      'app.locale': 'ar',
    });
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(MizanApp(preferences: prefs));
    await tester.pumpAndSettle();
    final AppLocalizations ar = await _localizations('ar');

    await _openCalculator(tester, ar.serviceElectricity);
    await tester.tap(find.widgetWithText(ChoiceChip, ar.energyBoth));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.byKey(const Key('electricity-kwh')),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.enterText(find.byKey(const Key('electricity-kwh')), '300');
    await tester.scrollUntilVisible(
      find.byKey(const Key('gas-volume')),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.enterText(find.byKey(const Key('gas-volume')), '800');

    await _tapCalculate(tester);
    expect(find.text(ar.resultTitle), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text(ar.disclaimerShort),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text(ar.disclaimerShort), findsOneWidget);
    expect(find.text(ar.resultAverages), findsOneWidget);
  });

  testWidgets('always chef-lieu wilaya forces the housing tax class', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);
    final AppLocalizations en = await _localizations('en');
    await _openCalculator(tester, en.serviceElectricity);

    expect(find.text(en.communeAlwaysChefLieu), findsOneWidget);
    expect(find.text(en.communeChefLieu), findsNothing);
    expect(find.text(en.communeOther), findsNothing);

    await _chooseFromDropdown(
      tester,
      const Key('wilaya-dropdown'),
      '02 · Chlef',
      scrollDelta: -300,
    );
    expect(find.text(en.communeAlwaysChefLieu), findsNothing);
    expect(find.text(en.communeChefLieu), findsOneWidget);
    expect(find.text(en.communeOther), findsOneWidget);

    await _chooseFromDropdown(
      tester,
      const Key('electricity-tariff'),
      en.tariff54NM,
    );
    await tester.enterText(find.byKey(const Key('electricity-kwh')), '300');
    await tester.tap(find.widgetWithText(ChoiceChip, en.communeChefLieu));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, en.usageEconomic));
    await tester.pumpAndSettle();
    await _tapCalculate(tester);

    final BillResult expected = BillCalculator.calculate(
      BillInput(
        electricity: ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54NM,
          pmd: 4,
          kwh: 300,
        ),
        usage: UsageCategory.economic,
        location: BillingLocation.fromWilaya(
          wilayaCode: '02',
          communeIsChefLieu: true,
        ),
        payment: PaymentChannel.cash,
      ),
    );
    final BillFormatter fmt = BillFormatter('en');
    expect(
      find.text(fmt.money(expected.housingTax, en.currencyDa)),
      findsOneWidget,
    );
    expect(find.text(fmt.money(600, en.currencyDa)), findsOneWidget);
    expect(find.text(en.resultFixedDuty), findsOneWidget);
    expect(
      find.text(fmt.money(expected.totalDue, en.currencyDa)),
      findsWidgets,
    );
  });
}
