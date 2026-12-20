import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/features/calculator/domain/bill_calculator.dart';
import 'package:mizan/features/calculator/domain/bill_input.dart';
import 'package:mizan/features/calculator/domain/bill_result.dart';
import 'package:mizan/features/calculator/domain/money.dart';
import 'package:mizan/features/calculator/domain/tariffs.dart';

BillingLocation _location(String wilaya, {bool chefLieu = true}) =>
    BillingLocation.fromWilaya(
      wilayaCode: wilaya,
      communeIsChefLieu: chefLieu,
    );

BillResult _elec({
  ElectricityTariff tariff = ElectricityTariff.progressive54M,
  double kwh = 0,
  Map<ChargeSlot, double>? slots,
  double pmd = 4,
  UsageCategory usage = UsageCategory.household,
  BillingLocation? location,
  PaymentChannel payment = PaymentChannel.cash,
}) {
  final ElectricityInput input = tariff.isTimeOfUse
      ? ElectricityInput.timeOfUse(
          tariff: tariff,
          pmd: pmd,
          kwhBySlot: slots ?? const <ChargeSlot, double>{},
        )
      : ElectricityInput.progressive(tariff: tariff, pmd: pmd, kwh: kwh);
  return BillCalculator.calculate(
    BillInput(
      electricity: input,
      usage: usage,
      location: location ?? _location('16'),
      payment: payment,
    ),
  );
}

BillResult _gas({
  GasTariff tariff = GasTariff.progressive23M,
  double cubicMeters = 0,
  double pcs = kDefaultPcs,
  UsageCategory usage = UsageCategory.household,
  BillingLocation? location,
  PaymentChannel payment = PaymentChannel.cash,
}) {
  return BillCalculator.calculate(
    BillInput(
      gas: GasInput.cubicMeters(
        tariff: tariff,
        cubicMeters: cubicMeters,
        pcs: pcs,
      ),
      usage: usage,
      location: location ?? _location('16'),
      payment: payment,
    ),
  );
}

void _expectMoney(double actual, double expected, [String? reason]) {
  expect(actual, closeTo(expected, 1e-6), reason: reason);
}

void _expectLine(
  EnergyCharges charges,
  ChargeSlot slot, {
  required double qty,
  required double unitPrice,
  required double ht9,
  required double ht19,
  required double tva9,
  required double tva19,
}) {
  final TariffLine? line = charges.lineFor(slot);
  expect(line, isNotNull, reason: 'Missing line for $slot');
  expect(line!.quantity, closeTo(qty, 1e-6), reason: '$slot quantity');
  expect(line.unitPrice, closeTo(unitPrice, 1e-6), reason: '$slot price');
  _expectMoney(line.ht9, ht9, '$slot HT 9%');
  _expectMoney(line.ht19, ht19, '$slot HT 19%');
  _expectMoney(line.tva9, tva9, '$slot VAT 9%');
  _expectMoney(line.tva19, tva19, '$slot VAT 19%');
}

void main() {
  group('Money rounding', () {
    test('rounds half up at the cent', () {
      _expectMoney(Money.round(222.3375), 222.34);
      _expectMoney(Money.round(189.225), 189.23);
      _expectMoney(Money.round(7.695), 7.70);
      _expectMoney(Money.round(252.525), 252.53);
      _expectMoney(Money.round(259.435), 259.44);
      _expectMoney(Money.round(208.945), 208.95);
      _expectMoney(Money.round(-1.005), -1.01);
      expect(Money.toCents(7.695), 770);
      expect(Money.round(double.nan).isNaN, isTrue);
      expect(Money.round(double.infinity), double.infinity);
    });
  });

  group('Algeria zones and locations', () {
    test('classifies wilayas and normalizes codes', () {
      expect(AlgeriaZones.normalizeWilayaCode('1'), '01');
      expect(AlgeriaZones.normalizeWilayaCode(' 16 '), '16');
      expect(AlgeriaZones.zoneForWilayaCode('01'), SupportZone.south);
      expect(AlgeriaZones.zoneForWilayaCode('30'), SupportZone.south);
      expect(AlgeriaZones.zoneForWilayaCode('50'), SupportZone.south);
      expect(AlgeriaZones.zoneForWilayaCode('58'), SupportZone.south);
      // 34 is Bordj Bou Arreridj, not a southern wilaya.
      expect(AlgeriaZones.zoneForWilayaCode('34'), SupportZone.none);
      expect(AlgeriaZones.zoneForWilayaCode('17'), SupportZone.highlands);
      expect(AlgeriaZones.zoneForWilayaCode('32'), SupportZone.highlands);
      expect(AlgeriaZones.zoneForWilayaCode('45'), SupportZone.highlands);
      expect(AlgeriaZones.zoneForWilayaCode('16'), SupportZone.none);
    });

    test('marks wilaya-seat communes as chef-lieu', () {
      expect(BillingLocation.fromWilaya(wilayaCode: '16').isChefLieu, isTrue);
      expect(BillingLocation.fromWilaya(wilayaCode: '23').isChefLieu, isTrue);
      expect(BillingLocation.fromWilaya(wilayaCode: '25').isChefLieu, isTrue);
      expect(BillingLocation.fromWilaya(wilayaCode: '31').isChefLieu, isTrue);
      expect(BillingLocation.fromWilaya(wilayaCode: '09').isChefLieu, isFalse);
      expect(
        BillingLocation.fromWilaya(
          wilayaCode: '09',
          communeIsChefLieu: true,
        ).isChefLieu,
        isTrue,
      );
    });

    test('rejects invalid wilaya codes', () {
      expect(() => AlgeriaZones.normalizeWilayaCode('0'), throwsArgumentError);
      expect(() => AlgeriaZones.normalizeWilayaCode('59'), throwsArgumentError);
      expect(
        () => AlgeriaZones.normalizeWilayaCode('abc'),
        throwsArgumentError,
      );
    });
  });

  group('Electricity 54M progressive', () {
    test('0 kWh in Alger (chef-lieu, cash)', () {
      final BillResult r = _elec(kwh: 0);
      final EnergyCharges e = r.electricity!;
      expect(e.consumption, 0);
      expect(e.lines, hasLength(4));
      expect(e.lines.every((TariffLine l) => l.quantity == 0), isTrue);
      _expectMoney(e.primeFixeHt, 52.44);
      _expectMoney(e.primeFixeVat, 4.72);
      _expectMoney(e.totalHt, 52.44);
      _expectMoney(e.totalVat, 4.72);
      _expectMoney(r.grossTtc, 57.16);
      _expectMoney(r.fixedDuty, 0);
      _expectMoney(r.housingTax, 150);
      _expectMoney(r.netTtc, 207.16);
      _expectMoney(r.stampDuty, 5);
      _expectMoney(r.totalDue, 212.16);
      expect(r.support, isNull);
    });

    test('non chef-lieu commune pays half housing tax', () {
      final BillResult r = _elec(
        pmd: 4,
        location: const BillingLocation(
          zone: SupportZone.none,
          isChefLieu: false,
        ),
      );
      _expectMoney(r.housingTax, 75);
      _expectMoney(r.netTtc, 132.16);
      _expectMoney(r.totalDue, 137.16);
    });

    test('70 kWh: fixed duty starts above 70 kWh', () {
      final BillResult r = _elec(kwh: 70);
      final EnergyCharges e = r.electricity!;
      _expectLine(
        e,
        ChargeSlot.tranche1,
        qty: 70,
        unitPrice: 1.7787,
        ht9: 124.51,
        ht19: 0,
        tva9: 11.21,
        tva19: 0,
      );
      _expectMoney(r.fixedDuty, 0);
      _expectMoney(r.totalDue, 347.88);
    });

    test('71 kWh: 25 DA fixed duty', () {
      final BillResult r = _elec(kwh: 71);
      _expectMoney(r.electricity!.consumptionHt, 126.29);
      _expectMoney(r.electricity!.consumptionTtc, 137.66);
      _expectMoney(r.fixedDuty, 25);
      _expectMoney(r.totalDue, 374.82);
    });

    test('190 kWh: 25 DA fixed duty', () {
      final BillResult r = _elec(kwh: 190);
      _expectMoney(r.electricity!.consumptionHt, 493.97);
      _expectMoney(r.electricity!.consumptionTtc, 538.43);
      _expectMoney(r.fixedDuty, 25);
      _expectMoney(r.totalDue, 778.59);
    });

    test('191 kWh: 100 DA fixed duty', () {
      final BillResult r = _elec(kwh: 191);
      _expectMoney(r.electricity!.consumptionHt, 498.15);
      _expectMoney(r.electricity!.consumptionTtc, 542.98);
      _expectMoney(r.fixedDuty, 100);
      _expectMoney(r.totalDue, 859.14);
    });

    test('200 kWh full breakdown', () {
      final BillResult r = _elec(kwh: 200);
      final EnergyCharges e = r.electricity!;
      _expectLine(
        e,
        ChargeSlot.tranche1,
        qty: 125,
        unitPrice: 1.7787,
        ht9: 222.34,
        ht19: 0,
        tva9: 20.01,
        tva19: 0,
      );
      _expectLine(
        e,
        ChargeSlot.tranche2,
        qty: 75,
        unitPrice: 4.1789,
        ht9: 313.42,
        ht19: 0,
        tva9: 28.21,
        tva19: 0,
      );
      _expectLine(
        e,
        ChargeSlot.tranche3,
        qty: 0,
        unitPrice: 4.812,
        ht9: 0,
        ht19: 0,
        tva9: 0,
        tva19: 0,
      );
      _expectLine(
        e,
        ChargeSlot.tranche4,
        qty: 0,
        unitPrice: 5.4796,
        ht9: 0,
        ht19: 0,
        tva9: 0,
        tva19: 0,
      );
      _expectMoney(e.primeFixeHt, 52.44);
      _expectMoney(e.primeFixeVat, 4.72);
      _expectMoney(e.primeFixeTtc, 57.16);
      _expectMoney(e.consumptionHt, 535.76);
      _expectMoney(e.consumptionTtc, 583.98);
      _expectMoney(r.grossTtc, 641.14);
      _expectMoney(r.fixedDuty, 100);
      _expectMoney(r.housingTax, 150);
      _expectMoney(r.netTtc, 891.14);
      _expectMoney(r.stampDuty, 9);
      _expectMoney(r.totalDue, 900.14);
    });

    test('rounding on small tranche 2 quantities', () {
      final BillResult r126 = _elec(kwh: 126);
      _expectLine(
        r126.electricity!,
        ChargeSlot.tranche2,
        qty: 1,
        unitPrice: 4.1789,
        ht9: 4.18,
        ht19: 0,
        tva9: 0.38,
        tva19: 0,
      );
      _expectMoney(r126.electricity!.consumptionTtc, 242.35 + 4.56);
      _expectMoney(r126.totalDue, 484.07);

      final BillResult r126_5 = _elec(kwh: 126.5);
      _expectLine(
        r126_5.electricity!,
        ChargeSlot.tranche2,
        qty: 1.5,
        unitPrice: 4.1789,
        ht9: 6.27,
        ht19: 0,
        tva9: 0.56,
        tva19: 0,
      );
      _expectMoney(r126_5.totalDue, 486.34);

      final BillResult r126_6 = _elec(kwh: 126.6);
      _expectLine(
        r126_6.electricity!,
        ChargeSlot.tranche2,
        qty: 1.6,
        unitPrice: 4.1789,
        ht9: 6.69,
        ht19: 0,
        tva9: 0.60,
        tva19: 0,
      );
      _expectMoney(r126_6.totalDue, 486.80);
    });

    test('300 kWh full breakdown and daily averages', () {
      final BillResult r = _elec(kwh: 300);
      final EnergyCharges e = r.electricity!;
      _expectLine(
        e,
        ChargeSlot.tranche1,
        qty: 125,
        unitPrice: 1.7787,
        ht9: 222.34,
        ht19: 0,
        tva9: 20.01,
        tva19: 0,
      );
      _expectLine(
        e,
        ChargeSlot.tranche2,
        qty: 125,
        unitPrice: 4.1789,
        ht9: 522.36,
        ht19: 0,
        tva9: 47.01,
        tva19: 0,
      );
      _expectLine(
        e,
        ChargeSlot.tranche3,
        qty: 50,
        unitPrice: 4.812,
        ht9: 0,
        ht19: 240.60,
        tva9: 0,
        tva19: 45.71,
      );
      _expectLine(
        e,
        ChargeSlot.tranche4,
        qty: 0,
        unitPrice: 5.4796,
        ht9: 0,
        ht19: 0,
        tva9: 0,
        tva19: 0,
      );
      _expectMoney(e.consumptionHt, 985.30);
      _expectMoney(e.consumptionVat9, 67.02);
      _expectMoney(e.consumptionVat19, 45.71);
      _expectMoney(e.consumptionTtc, 1098.03);
      _expectMoney(e.totalVat9, 67.02 + 4.72);
      _expectMoney(e.totalVat19, 45.71);
      _expectMoney(e.totalTtc, 1155.19);
      _expectMoney(e.dailyConsumption, 3.33);
      _expectMoney(e.dailyCost, 12.20);
      _expectMoney(r.totalVat, 112.73 + 4.72);
      _expectMoney(r.grossTtc, 1155.19);
      _expectMoney(r.netTtc, 1405.19);
      _expectMoney(r.stampDuty, 15);
      _expectMoney(r.totalDue, 1420.19);
    });

    test('390 kWh boundary keeps 100 DA fixed duty', () {
      final BillResult r = _elec(kwh: 390);
      _expectMoney(r.electricity!.consumptionHt, 1418.38);
      _expectMoney(r.electricity!.consumptionTtc, 1613.40);
      _expectMoney(r.fixedDuty, 100);
      _expectMoney(r.totalDue, 1940.56);
    });

    test('391 kWh switches fixed duty to 200 DA', () {
      final BillResult r = _elec(kwh: 391);
      _expectMoney(r.electricity!.consumptionHt, 1423.19);
      _expectMoney(r.electricity!.consumptionTtc, 1619.12);
      _expectMoney(r.fixedDuty, 200);
      _expectMoney(r.totalDue, 2047.28);
    });

    test('1000 kWh with PMD 10', () {
      final BillResult r = _elec(kwh: 1000, pmd: 10);
      final EnergyCharges e = r.electricity!;
      _expectLine(
        e,
        ChargeSlot.tranche3,
        qty: 750,
        unitPrice: 4.812,
        ht9: 0,
        ht19: 3609.00,
        tva9: 0,
        tva19: 685.71,
      );
      _expectMoney(e.primeFixeHt, 131.10);
      _expectMoney(e.primeFixeVat, 11.80);
      _expectMoney(e.primeFixeTtc, 142.90);
      _expectMoney(e.consumptionHt, 4353.70);
      _expectMoney(e.consumptionTtc, 5106.43);
      _expectMoney(r.grossTtc, 5249.33);
      _expectMoney(r.fixedDuty, 200);
      _expectMoney(r.netTtc, 5599.33);
      _expectMoney(r.stampDuty, 56);
      _expectMoney(r.totalDue, 5655.33);
    });

    test('1200 kWh uses tranche 4 at 19% VAT', () {
      final BillResult r = _elec(kwh: 1200);
      final EnergyCharges e = r.electricity!;
      _expectLine(
        e,
        ChargeSlot.tranche4,
        qty: 200,
        unitPrice: 5.4796,
        ht9: 0,
        ht19: 1095.92,
        tva9: 0,
        tva19: 208.22,
      );
      _expectMoney(e.consumptionHt, 5449.62);
      _expectMoney(e.consumptionVat19, 685.71 + 208.22);
      _expectMoney(e.consumptionTtc, 6410.57);
      _expectMoney(r.netTtc, 6817.73);
      _expectMoney(r.stampDuty, 69);
      _expectMoney(r.totalDue, 6886.73);
    });

    test('paying by other channels removes stamp duty', () {
      final BillResult r = _elec(kwh: 300, payment: PaymentChannel.other);
      _expectMoney(r.stampDuty, 0);
      _expectMoney(r.totalDue, 1405.19);
    });

    test('transparency contribution is display only', () {
      final BillResult r = _elec(kwh: 300);
      _expectMoney(r.electricity!.transparencyContribution, 210.00);
      _expectMoney(r.totalDue, 1420.19);
    });
  });

  group('Electricity 54NM progressive', () {
    test('300 kWh charges from the first kWh at 4.1789', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.progressive54NM,
        kwh: 300,
      );
      final EnergyCharges e = r.electricity!;
      _expectLine(
        e,
        ChargeSlot.tranche1,
        qty: 250,
        unitPrice: 4.1789,
        ht9: 1044.73,
        ht19: 0,
        tva9: 94.03,
        tva19: 0,
      );
      _expectLine(
        e,
        ChargeSlot.tranche2,
        qty: 50,
        unitPrice: 4.812,
        ht9: 0,
        ht19: 240.60,
        tva9: 0,
        tva19: 45.71,
      );
      _expectMoney(e.consumptionHt, 1285.33);
      _expectMoney(e.consumptionTtc, 1425.07);
      _expectMoney(r.fixedDuty, 0);
      _expectMoney(r.housingTax, 600);
      _expectMoney(r.grossTtc, 1482.23);
      _expectMoney(r.netTtc, 2082.23);
      _expectMoney(r.stampDuty, 21);
      _expectMoney(r.totalDue, 2103.23);
    });

    test('50 kWh and 100 kWh do not trigger fixed duty on NM tariff', () {
      final BillResult r50 = _elec(
        tariff: ElectricityTariff.progressive54NM,
        kwh: 50,
      );
      _expectMoney(r50.electricity!.consumptionHt, 208.95);
      _expectMoney(r50.electricity!.primeFixeTtc, 57.16);
      _expectMoney(r50.fixedDuty, 0);
      _expectMoney(r50.totalDue, 893.92);

      final BillResult r100 = _elec(
        tariff: ElectricityTariff.progressive54NM,
        kwh: 100,
      );
      _expectMoney(r100.electricity!.consumptionHt, 417.89);
      _expectMoney(r100.electricity!.consumptionTtc, 455.50);
      _expectMoney(r100.fixedDuty, 0);
      _expectMoney(r100.totalDue, 1124.66);
    });

    test('residential usage on NM tariff still pays no fixed duty', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.progressive54NM,
        kwh: 300,
        usage: UsageCategory.household,
      );
      _expectMoney(r.fixedDuty, 0);
      _expectMoney(r.totalDue, 2103.23);
    });

    test('non-household usage on 54M pays 54M housing tax and no fixed duty',
        () {
      final BillResult r = _elec(
        kwh: 300,
        usage: UsageCategory.economic,
      );
      _expectMoney(r.fixedDuty, 0);
      _expectMoney(r.housingTax, 150);
      _expectMoney(r.netTtc, 1155.19 + 150);
      _expectMoney(r.totalDue, 1319.19);
    });
  });

  group('Electricity time-of-use', () {
    test('51M 600 kWh splits the reduced VAT proportionally', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.timeOfUse51M,
        slots: const <ChargeSlot, double>{
          ChargeSlot.pleine: 200,
          ChargeSlot.creux: 300,
          ChargeSlot.pointe: 100,
        },
      );
      final EnergyCharges e = r.electricity!;
      expect(e.consumption, closeTo(600, 1e-6));
      _expectLine(
        e,
        ChargeSlot.pleine,
        qty: 200,
        unitPrice: 2.1645,
        ht9: 180.38,
        ht19: 252.53,
        tva9: 16.23,
        tva19: 47.98,
      );
      _expectLine(
        e,
        ChargeSlot.creux,
        qty: 300,
        unitPrice: 1.205,
        ht9: 150.63,
        ht19: 210.88,
        tva9: 13.56,
        tva19: 40.07,
      );
      _expectLine(
        e,
        ChargeSlot.pointe,
        qty: 100,
        unitPrice: 8.1147,
        ht9: 338.11,
        ht19: 473.36,
        tva9: 30.43,
        tva19: 89.94,
      );
      _expectMoney(e.consumptionHt, 1605.89);
      _expectMoney(e.consumptionTtc, 1844.10);
      _expectMoney(e.primeFixeHt, 1217.52);
      _expectMoney(e.primeFixeVat, 109.58);
      _expectMoney(e.primeFixeTtc, 1327.10);
      _expectMoney(e.dailyConsumption, 6.67);
      _expectMoney(e.dailyCost, 20.49);
      _expectMoney(r.grossTtc, 3171.20);
      _expectMoney(r.fixedDuty, 200);
      _expectMoney(r.housingTax, 150);
      _expectMoney(r.netTtc, 3521.20);
      _expectMoney(r.stampDuty, 36);
      _expectMoney(r.totalDue, 3557.20);
    });

    test('51M 400 kWh uses the 5/8 - 3/8 split', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.timeOfUse51M,
        slots: const <ChargeSlot, double>{
          ChargeSlot.pleine: 100,
          ChargeSlot.creux: 200,
          ChargeSlot.pointe: 100,
        },
      );
      final EnergyCharges e = r.electricity!;
      _expectLine(
        e,
        ChargeSlot.pleine,
        qty: 100,
        unitPrice: 2.1645,
        ht9: 135.28,
        ht19: 81.17,
        tva9: 12.18,
        tva19: 15.42,
      );
      _expectLine(
        e,
        ChargeSlot.creux,
        qty: 200,
        unitPrice: 1.205,
        ht9: 150.63,
        ht19: 90.38,
        tva9: 13.56,
        tva19: 17.17,
      );
      _expectLine(
        e,
        ChargeSlot.pointe,
        qty: 100,
        unitPrice: 8.1147,
        ht9: 507.17,
        ht19: 304.30,
        tva9: 45.65,
        tva19: 57.82,
      );
      _expectMoney(e.consumptionHt, 1268.93);
      _expectMoney(e.consumptionTtc, 1430.73);
    });

    test('51M up to 250 kWh is entirely at 9% VAT', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.timeOfUse51M,
        kwh: 0,
        slots: const <ChargeSlot, double>{
          ChargeSlot.pleine: 30,
          ChargeSlot.creux: 50,
          ChargeSlot.pointe: 20,
        },
      );
      final EnergyCharges e = r.electricity!;
      _expectLine(
        e,
        ChargeSlot.pleine,
        qty: 30,
        unitPrice: 2.1645,
        ht9: 64.94,
        ht19: 0,
        tva9: 5.84,
        tva19: 0,
      );
      _expectLine(
        e,
        ChargeSlot.creux,
        qty: 50,
        unitPrice: 1.205,
        ht9: 60.25,
        ht19: 0,
        tva9: 5.42,
        tva19: 0,
      );
      _expectLine(
        e,
        ChargeSlot.pointe,
        qty: 20,
        unitPrice: 8.1147,
        ht9: 162.29,
        ht19: 0,
        tva9: 14.61,
        tva19: 0,
      );
      _expectMoney(e.consumptionTtc, 313.35);
      _expectMoney(r.fixedDuty, 25);
      _expectMoney(r.totalDue, 1834.45);
    });

    test('51NM professional 600 kWh pays NM housing tax and no fixed duty',
        () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.timeOfUse51NM,
        slots: const <ChargeSlot, double>{
          ChargeSlot.pleine: 200,
          ChargeSlot.creux: 300,
          ChargeSlot.pointe: 100,
        },
        usage: UsageCategory.economic,
      );
      final EnergyCharges e = r.electricity!;
      _expectMoney(e.consumptionTtc, 1844.10);
      _expectMoney(e.primeFixeTtc, 1327.10);
      _expectMoney(r.fixedDuty, 0);
      _expectMoney(r.housingTax, 600);
      _expectMoney(r.netTtc, 3771.20);
      _expectMoney(r.stampDuty, 38);
      _expectMoney(r.totalDue, 3809.20);
    });

    test('52M 300 kWh two-slot tariff', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.timeOfUse52M,
        slots: const <ChargeSlot, double>{
          ChargeSlot.pointe: 100,
          ChargeSlot.horsPointe: 200,
        },
      );
      final EnergyCharges e = r.electricity!;
      _expectLine(
        e,
        ChargeSlot.pointe,
        qty: 100,
        unitPrice: 8.1147,
        ht9: 676.23,
        ht19: 135.25,
        tva9: 60.86,
        tva19: 25.70,
      );
      _expectLine(
        e,
        ChargeSlot.horsPointe,
        qty: 200,
        unitPrice: 1.7807,
        ht9: 296.78,
        ht19: 59.36,
        tva9: 26.71,
        tva19: 11.28,
      );
      _expectMoney(e.consumptionHt, 1167.62);
      _expectMoney(e.consumptionTtc, 1292.17);
      _expectMoney(e.primeFixeHt, 557.40);
      _expectMoney(e.primeFixeVat, 50.17);
      _expectMoney(e.primeFixeTtc, 607.57);
      _expectMoney(r.fixedDuty, 100);
      _expectMoney(r.housingTax, 150);
      _expectMoney(r.netTtc, 2149.74);
      _expectMoney(r.stampDuty, 22);
      _expectMoney(r.totalDue, 2171.74);
    });

    test('52M 200 kWh stays under the reduced VAT threshold', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.timeOfUse52M,
        slots: const <ChargeSlot, double>{
          ChargeSlot.pointe: 50,
          ChargeSlot.horsPointe: 150,
        },
      );
      final EnergyCharges e = r.electricity!;
      _expectLine(
        e,
        ChargeSlot.pointe,
        qty: 50,
        unitPrice: 8.1147,
        ht9: 405.74,
        ht19: 0,
        tva9: 36.52,
        tva19: 0,
      );
      _expectLine(
        e,
        ChargeSlot.horsPointe,
        qty: 150,
        unitPrice: 1.7807,
        ht9: 267.11,
        ht19: 0,
        tva9: 24.04,
        tva19: 0,
      );
      _expectMoney(e.consumptionTtc, 733.41);
      _expectMoney(r.totalDue, 1606.98);
    });

    test('52M 251 kWh puts only the 251st kWh at 19% VAT', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.timeOfUse52M,
        slots: const <ChargeSlot, double>{ChargeSlot.pointe: 251},
      );
      final EnergyCharges e = r.electricity!;
      _expectLine(
        e,
        ChargeSlot.pointe,
        qty: 251,
        unitPrice: 8.1147,
        ht9: 2028.68,
        ht19: 8.11,
        tva9: 182.58,
        tva19: 1.54,
      );
      _expectMoney(e.consumptionHt, 2036.79);
      _expectMoney(e.consumptionTtc, 2220.91);
      _expectMoney(r.netTtc, 3078.48);
      _expectMoney(r.stampDuty, 31);
      _expectMoney(r.totalDue, 3109.48);
    });

    test('53M 300 kWh day/night tariff', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.timeOfUse53M,
        slots: const <ChargeSlot, double>{
          ChargeSlot.jour: 100,
          ChargeSlot.nuit: 200,
        },
      );
      final EnergyCharges e = r.electricity!;
      _expectLine(
        e,
        ChargeSlot.jour,
        qty: 100,
        unitPrice: 4.8698,
        ht9: 405.82,
        ht19: 81.16,
        tva9: 36.52,
        tva19: 15.42,
      );
      _expectLine(
        e,
        ChargeSlot.nuit,
        qty: 200,
        unitPrice: 1.205,
        ht9: 200.83,
        ht19: 40.17,
        tva9: 18.07,
        tva19: 7.63,
      );
      _expectMoney(e.consumptionHt, 727.98);
      _expectMoney(e.consumptionTtc, 805.62);
      _expectMoney(e.primeFixeHt, 376.92);
      _expectMoney(e.primeFixeVat, 33.92);
      _expectMoney(e.primeFixeTtc, 410.84);
      _expectMoney(r.fixedDuty, 100);
      _expectMoney(r.housingTax, 150);
      _expectMoney(r.netTtc, 1466.46);
      _expectMoney(r.stampDuty, 15);
      _expectMoney(r.totalDue, 1481.46);
    });

    test('53NM professional 300 kWh', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.timeOfUse53NM,
        slots: const <ChargeSlot, double>{
          ChargeSlot.jour: 100,
          ChargeSlot.nuit: 200,
        },
        usage: UsageCategory.economic,
      );
      final EnergyCharges e = r.electricity!;
      _expectMoney(e.primeFixeTtc, 410.84);
      _expectMoney(r.fixedDuty, 0);
      _expectMoney(r.housingTax, 600);
      _expectMoney(r.netTtc, 1816.46);
      _expectMoney(r.stampDuty, 19);
      _expectMoney(r.totalDue, 1835.46);
    });
  });

  group('Southern support', () {
    test('household 300 kWh in Adrar gets 65% off energy and fixed fee', () {
      final BillResult r = _elec(kwh: 300, location: _location('01'));
      final SupportAdjustment s = r.support!;
      expect(s.zone, SupportZone.south);
      expect(s.rate, 0.65);
      _expectMoney(s.base, 1037.74);
      _expectMoney(s.amount, 674.53);
      _expectMoney(r.grossTtc, 1155.19);
      _expectMoney(r.amountAfterSupport, 480.66);
      _expectMoney(r.fixedDuty, 100);
      _expectMoney(r.housingTax, 150);
      _expectMoney(r.netTtc, 730.66);
      _expectMoney(r.stampDuty, 8);
      _expectMoney(r.totalDue, 738.66);
    });

    test('0 kWh in Adrar still discounts the prime fixe', () {
      final BillResult r = _elec(kwh: 0, location: _location('01'));
      _expectMoney(r.support!.base, 52.44);
      _expectMoney(r.support!.amount, 34.09);
      _expectMoney(r.netTtc, 173.07);
      _expectMoney(r.totalDue, 178.07);
    });

    test('very high consumption is not capped in a single quarter (simulator)',
        () {
      final BillResult r = _elec(kwh: 3500, location: _location('01'));
      _expectMoney(r.electricity!.consumptionHt, 18052.70);
      _expectMoney(r.electricity!.consumptionTtc, 21408.24);
      _expectMoney(r.support!.base, 18105.14);
      _expectMoney(r.support!.amount, 11768.34);
      _expectMoney(r.netTtc, 10047.06);
      _expectMoney(r.stampDuty, 101);
      _expectMoney(r.totalDue, 10148.06);
    });

    test('economic activity gets 25% off', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.progressive54NM,
        kwh: 300,
        usage: UsageCategory.economic,
        location: _location('01'),
      );
      _expectMoney(r.support!.base, 1337.77);
      expect(r.support!.rate, 0.25);
      _expectMoney(r.support!.amount, 334.44);
      _expectMoney(r.netTtc, 1747.79);
      _expectMoney(r.stampDuty, 18);
      _expectMoney(r.totalDue, 1765.79);
    });

    test('25% support on 54M rounds exact half-cent up', () {
      // The calculator's documented convention is half-up rounding at the
      // cent; the web simulator's floating-point arithmetic happens to print
      // 1,056.76 DA instead of 1,056.75 DA on this exact tie.
      final BillResult r = _elec(
        kwh: 300,
        usage: UsageCategory.economic,
        location: _location('01'),
      );
      _expectMoney(r.support!.amount, 259.44);
      _expectMoney(r.netTtc, 1045.75);
      _expectMoney(r.totalDue, 1056.75);
    });

    test('agriculture gets 65% on the NM tariff as well', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.progressive54NM,
        kwh: 300,
        usage: UsageCategory.agriculture,
        location: _location('01'),
      );
      expect(r.support!.rate, 0.65);
      _expectMoney(r.support!.amount, 869.55);
      _expectMoney(r.fixedDuty, 0);
      _expectMoney(r.netTtc, 1212.68);
      _expectMoney(r.stampDuty, 13);
      _expectMoney(r.totalDue, 1225.68);
    });

    test('agriculture on 54M gets 65% and pays M housing tax', () {
      final BillResult r = _elec(
        kwh: 300,
        usage: UsageCategory.agriculture,
        location: _location('01'),
      );
      _expectMoney(r.support!.amount, 674.53);
      _expectMoney(r.fixedDuty, 0);
      _expectMoney(r.housingTax, 150);
      _expectMoney(r.netTtc, 630.66);
      _expectMoney(r.stampDuty, 7);
      _expectMoney(r.totalDue, 637.66);
    });

    test('agriculture in Alger has no support', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.progressive54NM,
        kwh: 300,
        usage: UsageCategory.agriculture,
      );
      expect(r.support, isNull);
      _expectMoney(r.totalDue, 2103.23);
    });

    test('time-of-use 51M support uses both energy and fixed fee HT', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.timeOfUse51M,
        slots: const <ChargeSlot, double>{
          ChargeSlot.pleine: 200,
          ChargeSlot.creux: 300,
          ChargeSlot.pointe: 100,
        },
        location: _location('01'),
      );
      _expectMoney(r.support!.base, 2823.41);
      _expectMoney(r.support!.amount, 1835.22);
      _expectMoney(r.amountAfterSupport, 1335.98);
      _expectMoney(r.netTtc, 1685.98);
      _expectMoney(r.stampDuty, 17);
      _expectMoney(r.totalDue, 1702.98);
    });

    test('Ouargla and other southern wilayas follow the same rule', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.progressive54NM,
        kwh: 300,
        usage: UsageCategory.economic,
        location: _location('30'),
      );
      _expectMoney(r.support!.amount, 334.44);
      _expectMoney(r.totalDue, 1765.79);
    });
  });

  group('Highlands support', () {
    test('54M 300 kWh in Djelfa: 10% of electricity consumption HT', () {
      final BillResult r = _elec(kwh: 300, location: _location('17'));
      final SupportAdjustment s = r.support!;
      expect(s.zone, SupportZone.highlands);
      expect(s.rate, 0.10);
      _expectMoney(s.base, 985.30);
      _expectMoney(s.amount, 98.53);
      _expectMoney(r.grossTtc, 1155.19);
      _expectMoney(r.fixedDuty, 100);
      _expectMoney(r.housingTax, 150);
      _expectMoney(r.netTtc, 1306.66);
      _expectMoney(r.stampDuty, 14);
      _expectMoney(r.totalDue, 1320.66);
    });

    test('54NM professional 300 kWh in Djelfa', () {
      final BillResult r = _elec(
        tariff: ElectricityTariff.progressive54NM,
        kwh: 300,
        usage: UsageCategory.economic,
        location: _location('17'),
      );
      _expectMoney(r.electricity!.consumptionHt, 1285.33);
      _expectMoney(r.support!.base, 1285.33);
      _expectMoney(r.support!.amount, 128.53);
      _expectMoney(r.housingTax, 600);
      _expectMoney(r.netTtc, 1953.70);
      _expectMoney(r.stampDuty, 20);
      _expectMoney(r.totalDue, 1973.70);
    });

    test('0 kWh in El Bayadh and Naama has no support amount', () {
      for (final String wilaya in <String>['32', '45']) {
        final BillResult r = _elec(kwh: 0, location: _location(wilaya));
        expect(r.support!.zone, SupportZone.highlands);
        _expectMoney(r.support!.base, 0);
        _expectMoney(r.support!.amount, 0);
        _expectMoney(r.netTtc, 207.16);
        _expectMoney(r.totalDue, 212.16);
      }
    });
  });

  group('Gas 23M progressive', () {
    test('10 m3 (94.5 th) with fixed fee and housing tax', () {
      final BillResult r = _gas(cubicMeters: 10);
      final EnergyCharges g = r.gas!;
      expect(g.kind, EnergyKind.gas);
      expect(g.cubicMeters, closeTo(10, 1e-9));
      expect(g.pcs, kDefaultPcs);
      _expectMoney(g.consumption, 94.5);
      _expectLine(
        g,
        ChargeSlot.tranche1,
        qty: 94.5,
        unitPrice: 0.1682,
        ht9: 15.89,
        ht19: 0,
        tva9: 1.43,
        tva19: 0,
      );
      _expectMoney(g.primeFixeHt, 85.50);
      _expectMoney(g.primeFixeVat, 7.70);
      _expectMoney(g.primeFixeTtc, 93.20);
      _expectMoney(g.consumptionTtc, 17.32);
      _expectMoney(r.grossTtc, 110.52);
      _expectMoney(r.fixedDuty, 0);
      _expectMoney(r.housingTax, 150);
      _expectMoney(r.netTtc, 260.52);
      _expectMoney(r.stampDuty, 5);
      _expectMoney(r.totalDue, 265.52);
    });

    test('100 m3 (945 th) stays in the first bracket', () {
      final BillResult r = _gas(cubicMeters: 100);
      final EnergyCharges g = r.gas!;
      _expectLine(
        g,
        ChargeSlot.tranche1,
        qty: 945,
        unitPrice: 0.1682,
        ht9: 158.95,
        ht19: 0,
        tva9: 14.31,
        tva19: 0,
      );
      _expectMoney(g.consumptionHt, 158.95);
      _expectMoney(g.consumptionTtc, 173.26);
      _expectMoney(g.totalVat9, 14.31 + 7.70);
      _expectMoney(g.dailyConsumption, 10.5);
      _expectMoney(g.dailyCost, 1.93);
      _expectMoney(g.transparencyContribution, 0.66);
      _expectMoney(r.grossTtc, 266.46);
      _expectMoney(r.netTtc, 416.46);
      _expectMoney(r.stampDuty, 5);
      _expectMoney(r.totalDue, 421.46);
    });

    test('other payment channel removes stamp duty', () {
      final BillResult r = _gas(
        cubicMeters: 100,
        payment: PaymentChannel.other,
      );
      _expectMoney(r.stampDuty, 0);
      _expectMoney(r.totalDue, 416.46);
    });

    test('gas is never supported in southern wilayas', () {
      final BillResult r = _gas(cubicMeters: 100, location: _location('01'));
      expect(r.support, isNull);
      _expectMoney(r.totalDue, 421.46);
    });

    test('300 m3 (2835 th) spans three brackets', () {
      final BillResult r = _gas(cubicMeters: 300);
      final EnergyCharges g = r.gas!;
      _expectLine(
        g,
        ChargeSlot.tranche1,
        qty: 1125,
        unitPrice: 0.1682,
        ht9: 189.23,
        ht19: 0,
        tva9: 17.03,
        tva19: 0,
      );
      _expectLine(
        g,
        ChargeSlot.tranche2,
        qty: 1375,
        unitPrice: 0.3245,
        ht9: 446.19,
        ht19: 0,
        tva9: 40.16,
        tva19: 0,
      );
      _expectLine(
        g,
        ChargeSlot.tranche3,
        qty: 335,
        unitPrice: 0.4025,
        ht9: 0,
        ht19: 134.84,
        tva9: 0,
        tva19: 25.62,
      );
      _expectLine(
        g,
        ChargeSlot.tranche4,
        qty: 0,
        unitPrice: 0.4599,
        ht9: 0,
        ht19: 0,
        tva9: 0,
        tva19: 0,
      );
      _expectMoney(g.consumptionHt, 770.26);
      _expectMoney(g.consumptionTtc, 853.07);
      _expectMoney(g.dailyConsumption, 31.5);
      _expectMoney(g.dailyCost, 9.48);
      _expectMoney(r.grossTtc, 946.27);
      _expectMoney(r.netTtc, 1096.27);
      _expectMoney(r.stampDuty, 11);
      _expectMoney(r.totalDue, 1107.27);
    });

    test('custom PCS 9.7 on 123 m3 and meter indexes', () {
      final BillResult rIndex = BillCalculator.calculate(
        BillInput(
          gas: GasInput.fromMeterIndex(
            tariff: GasTariff.progressive23M,
            previousIndex: 100,
            currentIndex: 223,
            pcs: 9.7,
          ),
          usage: UsageCategory.household,
          location: _location('16'),
        ),
      );
      final EnergyCharges g = rIndex.gas!;
      expect(g.cubicMeters, closeTo(123, 1e-9));
      _expectMoney(g.consumption, 1193.1);
      _expectLine(
        g,
        ChargeSlot.tranche1,
        qty: 1125,
        unitPrice: 0.1682,
        ht9: 189.23,
        ht19: 0,
        tva9: 17.03,
        tva19: 0,
      );
      _expectLine(
        g,
        ChargeSlot.tranche2,
        qty: 68.1,
        unitPrice: 0.3245,
        ht9: 22.10,
        ht19: 0,
        tva9: 1.99,
        tva19: 0,
      );
      _expectMoney(g.consumptionHt, 211.33);
      _expectMoney(g.consumptionTtc, 230.35);
      _expectMoney(g.dailyConsumption, 13.26);
      _expectMoney(g.dailyCost, 2.56);
      _expectMoney(rIndex.grossTtc, 323.55);
      _expectMoney(rIndex.netTtc, 473.55);
      _expectMoney(rIndex.totalDue, 478.55);
    });

    test('1000 m3 (9450 th) spans all four 23M brackets', () {
      final BillResult r = _gas(cubicMeters: 1000);
      final EnergyCharges g = r.gas!;
      _expectLine(
        g,
        ChargeSlot.tranche1,
        qty: 1125,
        unitPrice: 0.1682,
        ht9: 189.23,
        ht19: 0,
        tva9: 17.03,
        tva19: 0,
      );
      _expectLine(
        g,
        ChargeSlot.tranche2,
        qty: 1375,
        unitPrice: 0.3245,
        ht9: 446.19,
        ht19: 0,
        tva9: 40.16,
        tva19: 0,
      );
      _expectLine(
        g,
        ChargeSlot.tranche3,
        qty: 5000,
        unitPrice: 0.4025,
        ht9: 0,
        ht19: 2012.50,
        tva9: 0,
        tva19: 382.38,
      );
      _expectLine(
        g,
        ChargeSlot.tranche4,
        qty: 1950,
        unitPrice: 0.4599,
        ht9: 0,
        ht19: 896.81,
        tva9: 0,
        tva19: 170.39,
      );
      _expectMoney(g.consumptionHt, 3544.73);
      _expectMoney(g.consumptionTtc, 4154.69);
      _expectMoney(r.grossTtc, 4247.89);
      _expectMoney(r.netTtc, 4397.89);
      _expectMoney(r.stampDuty, 44);
      _expectMoney(r.totalDue, 4441.89);
    });

    test('0 m3 still bills the quarterly fixed fee', () {
      final BillResult r = _gas(cubicMeters: 0);
      _expectMoney(r.gas!.consumptionHt, 0);
      _expectMoney(r.gas!.primeFixeTtc, 93.20);
      _expectMoney(r.grossTtc, 93.20);
      _expectMoney(r.netTtc, 243.20);
      _expectMoney(r.totalDue, 248.20);
    });
  });

  group('Gas 23NM progressive', () {
    test('300 m3 professional (Alger)', () {
      final BillResult r = _gas(
        tariff: GasTariff.progressive23NM,
        cubicMeters: 300,
        usage: UsageCategory.economic,
      );
      final EnergyCharges g = r.gas!;
      _expectLine(
        g,
        ChargeSlot.tranche1,
        qty: 2500,
        unitPrice: 0.3245,
        ht9: 811.25,
        ht19: 0,
        tva9: 73.01,
        tva19: 0,
      );
      _expectLine(
        g,
        ChargeSlot.tranche2,
        qty: 335,
        unitPrice: 0.4025,
        ht9: 0,
        ht19: 134.84,
        tva9: 0,
        tva19: 25.62,
      );
      _expectMoney(g.consumptionHt, 946.09);
      _expectMoney(g.consumptionTtc, 1044.72);
      _expectMoney(g.totalVat9, 73.01 + 7.70);
      _expectMoney(g.totalVat19, 25.62);
      _expectMoney(r.grossTtc, 1137.92);
      _expectMoney(r.fixedDuty, 0);
      _expectMoney(r.housingTax, 600);
      _expectMoney(r.netTtc, 1737.92);
      _expectMoney(r.stampDuty, 18);
      _expectMoney(r.totalDue, 1755.92);
    });

    test('1000 m3 (9450 th) spans three NM brackets', () {
      final BillResult r = _gas(
        tariff: GasTariff.progressive23NM,
        cubicMeters: 1000,
        usage: UsageCategory.economic,
      );
      final EnergyCharges g = r.gas!;
      _expectLine(
        g,
        ChargeSlot.tranche1,
        qty: 2500,
        unitPrice: 0.3245,
        ht9: 811.25,
        ht19: 0,
        tva9: 73.01,
        tva19: 0,
      );
      _expectLine(
        g,
        ChargeSlot.tranche2,
        qty: 5000,
        unitPrice: 0.4025,
        ht9: 0,
        ht19: 2012.50,
        tva9: 0,
        tva19: 382.38,
      );
      _expectLine(
        g,
        ChargeSlot.tranche3,
        qty: 1950,
        unitPrice: 0.4599,
        ht9: 0,
        ht19: 896.81,
        tva9: 0,
        tva19: 170.39,
      );
      expect(g.lineFor(ChargeSlot.tranche4), isNull);
      _expectMoney(g.consumptionHt, 3720.56);
      _expectMoney(g.consumptionVat, 625.78);
      _expectMoney(g.consumptionTtc, 4346.34);
      _expectMoney(r.grossTtc, 4439.54);
      _expectMoney(r.housingTax, 600);
      _expectMoney(r.netTtc, 5039.54);
      _expectMoney(r.stampDuty, 51);
      _expectMoney(r.totalDue, 5090.54);
    });

    test('residential usage on 23NM keeps NM housing tax', () {
      final BillResult r = _gas(
        tariff: GasTariff.progressive23NM,
        cubicMeters: 100,
        usage: UsageCategory.household,
      );
      final EnergyCharges g = r.gas!;
      _expectMoney(g.consumptionHt, 306.65);
      _expectMoney(g.consumptionTtc, 334.25);
      _expectMoney(r.housingTax, 600);
      _expectMoney(r.netTtc, 1027.45);
      _expectMoney(r.stampDuty, 11);
      _expectMoney(r.totalDue, 1038.45);
    });
  });

  group('Combined electricity and gas bills', () {
    BillResult combo({
      required ElectricityInput electricity,
      required GasInput gas,
      UsageCategory usage = UsageCategory.household,
      BillingLocation? location,
      PaymentChannel payment = PaymentChannel.cash,
    }) {
      return BillCalculator.calculate(
        BillInput(
          electricity: electricity,
          gas: gas,
          usage: usage,
          location: location ?? _location('16'),
          payment: payment,
        ),
      );
    }

    test('54M 200 kWh + 23M 100 m3 has one fixed duty and one housing tax',
        () {
      final BillResult r = combo(
        electricity: ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54M,
          pmd: 4,
          kwh: 200,
        ),
        gas: GasInput.cubicMeters(
          tariff: GasTariff.progressive23M,
          cubicMeters: 100,
        ),
      );
      _expectMoney(r.electricity!.consumptionTtc, 583.98);
      _expectMoney(r.electricity!.primeFixeTtc, 57.16);
      _expectMoney(r.gas!.consumptionTtc, 173.26);
      _expectMoney(r.gas!.primeFixeTtc, 93.20);
      _expectMoney(r.totalHt, 535.76 + 52.44 + 158.95 + 85.50);
      _expectMoney(r.totalVat, 48.22 + 4.72 + 14.31 + 7.70);
      _expectMoney(r.grossTtc, 907.60);
      expect(r.support, isNull);
      _expectMoney(r.fixedDuty, 100);
      _expectMoney(r.housingTax, 150);
      _expectMoney(r.netTtc, 1157.60);
      _expectMoney(r.stampDuty, 12);
      _expectMoney(r.totalDue, 1169.60);
    });

    test('54NM 300 kWh + 23NM 100 m3 professional', () {
      final BillResult r = combo(
        electricity: ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54NM,
          pmd: 4,
          kwh: 300,
        ),
        gas: GasInput.cubicMeters(
          tariff: GasTariff.progressive23NM,
          cubicMeters: 100,
        ),
        usage: UsageCategory.economic,
      );
      _expectMoney(r.electricity!.totalTtc, 1482.23);
      _expectMoney(r.gas!.totalTtc, 427.45);
      _expectMoney(r.grossTtc, 1909.68);
      _expectMoney(r.fixedDuty, 0);
      _expectMoney(r.housingTax, 600);
      _expectMoney(r.netTtc, 2509.68);
      _expectMoney(r.stampDuty, 26);
      _expectMoney(r.totalDue, 2535.68);
    });

    test('electricity tariff decides housing tax on mismatched options', () {
      final BillResult pro = combo(
        electricity: ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54M,
          pmd: 4,
          kwh: 300,
        ),
        gas: GasInput.cubicMeters(
          tariff: GasTariff.progressive23NM,
          cubicMeters: 100,
        ),
        usage: UsageCategory.economic,
      );
      _expectMoney(pro.grossTtc, 1155.19 + 427.45);
      _expectMoney(pro.fixedDuty, 0);
      _expectMoney(pro.housingTax, 150);
      _expectMoney(pro.netTtc, 1732.64);
      _expectMoney(pro.totalDue, 1750.64);

      final BillResult res = combo(
        electricity: ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54NM,
          pmd: 4,
          kwh: 300,
        ),
        gas: GasInput.cubicMeters(
          tariff: GasTariff.progressive23M,
          cubicMeters: 100,
        ),
      );
      _expectMoney(res.grossTtc, 1482.23 + 266.46);
      _expectMoney(res.fixedDuty, 0);
      _expectMoney(res.housingTax, 600);
      _expectMoney(res.netTtc, 2348.69);
      _expectMoney(res.totalDue, 2372.69);
    });

    test('southern support applies to electricity only', () {
      final BillResult r = combo(
        electricity: ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54M,
          pmd: 4,
          kwh: 300,
        ),
        gas: GasInput.cubicMeters(
          tariff: GasTariff.progressive23M,
          cubicMeters: 300,
        ),
        location: _location('01'),
      );
      final SupportAdjustment s = r.support!;
      _expectMoney(s.base, 1037.74);
      _expectMoney(s.amount, 674.53);
      _expectMoney(r.grossTtc, 1155.19 + 946.27);
      _expectMoney(r.fixedDuty, 100);
      _expectMoney(r.housingTax, 150);
      _expectMoney(r.netTtc, 1676.93);
      _expectMoney(r.stampDuty, 17);
      // The official simulator prints 1,693.92 DA for this combination; the
      // 0.01 DA gap comes from its internal float rounding across energies.
      _expectMoney(r.totalDue, 1693.93);
    });

    test('fixed duty thresholds follow total electricity kWh across slots',
        () {
      final BillResult r = combo(
        electricity: ElectricityInput.timeOfUse(
          tariff: ElectricityTariff.timeOfUse52M,
          pmd: 4,
          kwhBySlot: const <ChargeSlot, double>{ChargeSlot.pointe: 391},
        ),
        gas: GasInput.cubicMeters(
          tariff: GasTariff.progressive23M,
          cubicMeters: 10,
        ),
      );
      _expectMoney(r.fixedDuty, 200);
    });
  });

  group('Input validation', () {
    test('progressive and time-of-use constructors are not interchangeable', () {
      expect(
        () => ElectricityInput.progressive(
          tariff: ElectricityTariff.timeOfUse51M,
          pmd: 4,
          kwh: 100,
        ),
        throwsArgumentError,
      );
      expect(
        () => ElectricityInput.timeOfUse(
          tariff: ElectricityTariff.progressive54M,
          pmd: 4,
          kwhBySlot: const <ChargeSlot, double>{ChargeSlot.tranche1: 100},
        ),
        throwsArgumentError,
      );
    });

    test('rejects negative or non-finite electricity input', () {
      expect(
        () => ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54M,
          pmd: 0,
          kwh: 100,
        ),
        throwsArgumentError,
      );
      expect(
        () => ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54M,
          pmd: -4,
          kwh: 100,
        ),
        throwsArgumentError,
      );
      expect(
        () => ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54M,
          pmd: 4,
          kwh: -1,
        ),
        throwsArgumentError,
      );
      expect(
        () => ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54M,
          pmd: 4,
          kwh: double.nan,
        ),
        throwsArgumentError,
      );
      expect(
        () => ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54M,
          pmd: 4,
          kwh: double.infinity,
        ),
        throwsArgumentError,
      );
    });

    test('rejects slots that are not part of the selected tariff', () {
      expect(
        () => ElectricityInput.timeOfUse(
          tariff: ElectricityTariff.timeOfUse51M,
          pmd: 4,
          kwhBySlot: const <ChargeSlot, double>{ChargeSlot.jour: 10},
        ),
        throwsArgumentError,
      );
      // A zero quantity for an unused slot is tolerated.
      final ElectricityInput input = ElectricityInput.timeOfUse(
        tariff: ElectricityTariff.timeOfUse51M,
        pmd: 4,
        kwhBySlot: const <ChargeSlot, double>{ChargeSlot.jour: 0},
      );
      expect(input.consumptionKwh, 0);
    });

    test('rejects invalid gas inputs', () {
      expect(
        () => GasInput.cubicMeters(
          tariff: GasTariff.progressive23M,
          cubicMeters: -1,
        ),
        throwsArgumentError,
      );
      expect(
        () => GasInput.cubicMeters(
          tariff: GasTariff.progressive23M,
          cubicMeters: 10,
          pcs: 7.99,
        ),
        throwsArgumentError,
      );
      expect(
        () => GasInput.cubicMeters(
          tariff: GasTariff.progressive23M,
          cubicMeters: 10,
          pcs: 12.01,
        ),
        throwsArgumentError,
      );
      expect(
        () => GasInput.fromMeterIndex(
          tariff: GasTariff.progressive23M,
          previousIndex: 200,
          currentIndex: 100,
        ),
        throwsArgumentError,
      );
    });

    test('bill requires at least one energy', () {
      expect(
        () => BillInput(
          usage: UsageCategory.household,
          location: _location('16'),
        ),
        throwsArgumentError,
      );
    });
  });
}
