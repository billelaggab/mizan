import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mizan/features/calculator/data/history_controller.dart';
import 'package:mizan/features/calculator/domain/bill_calculator.dart';
import 'package:mizan/features/calculator/domain/bill_history_entry.dart';
import 'package:mizan/features/calculator/domain/bill_input.dart';
import 'package:mizan/features/calculator/domain/bill_result.dart';
import 'package:mizan/features/calculator/domain/tariffs.dart';

BillInput _electricityInput({
  ElectricityTariff tariff = ElectricityTariff.progressive54M,
  double kwh = 300,
  String wilaya = '16',
  bool chefLieu = false,
  PaymentChannel payment = PaymentChannel.cash,
}) {
  return BillInput(
    electricity: tariff.isTimeOfUse
        ? ElectricityInput.timeOfUse(
            tariff: tariff,
            pmd: 10,
            kwhBySlot: const <ChargeSlot, double>{
              ChargeSlot.pointe: 50,
              ChargeSlot.pleine: 100,
              ChargeSlot.creux: 200,
            },
          )
        : ElectricityInput.progressive(tariff: tariff, pmd: 10, kwh: kwh),
    usage: UsageCategory.household,
    location: BillingLocation.fromWilaya(
      wilayaCode: wilaya,
      communeIsChefLieu: chefLieu,
    ),
    payment: payment,
  );
}

BillInput _combinedInput() {
  return BillInput(
    electricity: ElectricityInput.progressive(
      tariff: ElectricityTariff.progressive54M,
      pmd: 10,
      kwh: 300,
    ),
    gas: GasInput.cubicMeters(
      tariff: GasTariff.progressive23M,
      cubicMeters: 250,
    ),
    usage: UsageCategory.agriculture,
    location: BillingLocation.fromWilaya(wilayaCode: '01'),
    payment: PaymentChannel.other,
  );
}

void main() {
  group('BillHistoryEntry', () {
    test('round-trips a progressive electricity input', () {
      final BillInput input = _electricityInput(
        wilaya: '19',
        chefLieu: true,
        payment: PaymentChannel.other,
      );
      final BillHistoryEntry entry = BillHistoryEntry(
        id: 'one',
        createdAt: DateTime.utc(2026, 12, 20, 10, 30),
        input: input,
      );

      final Map<String, dynamic> json =
          jsonDecode(jsonEncode(entry.toJson())) as Map<String, dynamic>;
      final BillHistoryEntry decoded = BillHistoryEntry.fromJson(json);

      expect(decoded.id, 'one');
      expect(decoded.createdAt, DateTime.utc(2026, 12, 20, 10, 30));
      expect(decoded.input.electricity?.tariff, ElectricityTariff.progressive54M);
      expect(decoded.input.electricity?.totalKwh, 300);
      expect(decoded.input.electricity?.pmd, 10);
      expect(decoded.input.usage, UsageCategory.household);
      expect(decoded.input.location.wilayaCode, '19');
      expect(decoded.input.location.zone, SupportZone.none);
      expect(decoded.input.location.isChefLieu, isTrue);
      expect(decoded.input.payment, PaymentChannel.other);
      expect(
        BillCalculator.calculate(decoded.input).totalDue,
        BillCalculator.calculate(input).totalDue,
      );
    });

    test('round-trips a time-of-use electricity input', () {
      final BillInput input = _electricityInput(
        tariff: ElectricityTariff.timeOfUse51M,
      );
      final BillHistoryEntry entry = BillHistoryEntry(
        id: 'tou',
        createdAt: DateTime.utc(2026, 12, 20),
        input: input,
      );
      final BillHistoryEntry decoded = BillHistoryEntry.fromJson(
        jsonDecode(jsonEncode(entry.toJson())) as Map<String, dynamic>,
      );

      expect(decoded.input.electricity?.tariff, ElectricityTariff.timeOfUse51M);
      expect(decoded.input.electricity?.kwhFor(ChargeSlot.pointe), 50);
      expect(decoded.input.electricity?.kwhFor(ChargeSlot.pleine), 100);
      expect(decoded.input.electricity?.kwhFor(ChargeSlot.creux), 200);
      expect(decoded.input.electricity?.totalKwh, isNull);
      expect(
        BillCalculator.calculate(decoded.input).totalDue,
        BillCalculator.calculate(input).totalDue,
      );
    });

    test('round-trips gas volume, thermies and combined bills', () {
      final BillInput combined = _combinedInput();
      final BillHistoryEntry entry = BillHistoryEntry(
        id: 'combo',
        createdAt: DateTime.utc(2026, 12, 20),
        input: combined,
      );
      final BillHistoryEntry decoded = BillHistoryEntry.fromJson(
        jsonDecode(jsonEncode(entry.toJson())) as Map<String, dynamic>,
      );

      expect(decoded.input.electricity, isNotNull);
      expect(decoded.input.gas?.tariff, GasTariff.progressive23M);
      expect(decoded.input.gas?.cubicMeters, 250);
      expect(decoded.input.gas?.thermies, 250 * kDefaultPcs);
      expect(decoded.input.gas?.pcs, kDefaultPcs);
      expect(decoded.input.usage, UsageCategory.agriculture);
      expect(decoded.input.location.zone, SupportZone.south);
      expect(decoded.input.payment, PaymentChannel.other);
      expect(
        BillCalculator.calculate(decoded.input).totalDue,
        BillCalculator.calculate(combined).totalDue,
      );

      final BillInput thermiesOnly = BillInput(
        gas: GasInput.thermies(
          tariff: GasTariff.progressive23NM,
          thermies: 2000,
          pcs: 10.5,
        ),
        usage: UsageCategory.economic,
        location: BillingLocation.fromWilaya(
          wilayaCode: '16',
          communeIsChefLieu: true,
        ),
      );
      final BillHistoryEntry thermiesEntry = BillHistoryEntry(
        id: 'gas',
        createdAt: DateTime.utc(2026, 12, 20),
        input: thermiesOnly,
      );
      final BillHistoryEntry thermiesDecoded = BillHistoryEntry.fromJson(
        jsonDecode(jsonEncode(thermiesEntry.toJson())) as Map<String, dynamic>,
      );
      expect(thermiesDecoded.input.electricity, isNull);
      expect(thermiesDecoded.input.gas?.thermies, 2000);
      expect(thermiesDecoded.input.gas?.pcs, 10.5);
      expect(
        BillCalculator.calculate(thermiesDecoded.input).totalDue,
        BillCalculator.calculate(thermiesOnly).totalDue,
      );
    });

    test('preserves a location that has no wilaya code', () {
      final BillInput input = BillInput(
        gas: GasInput.thermies(tariff: GasTariff.progressive23M, thermies: 500),
        usage: UsageCategory.household,
        location: const BillingLocation(
          zone: SupportZone.highlands,
          isChefLieu: true,
        ),
      );
      final BillHistoryEntry entry = BillHistoryEntry(
        id: 'zone',
        createdAt: DateTime.utc(2026, 12, 20),
        input: input,
      );
      final BillHistoryEntry decoded = BillHistoryEntry.fromJson(
        jsonDecode(jsonEncode(entry.toJson())) as Map<String, dynamic>,
      );
      expect(decoded.input.location.wilayaCode, isNull);
      expect(decoded.input.location.zone, SupportZone.highlands);
      expect(decoded.input.location.isChefLieu, isTrue);
    });

    test('rejects malformed payloads', () {
      expect(
        () => BillHistoryEntry.fromJson(<String, dynamic>{}),
        throwsFormatException,
      );
      expect(
        () => BillHistoryEntry.fromJson(<String, dynamic>{
          'id': 'x',
          'createdAt': 'not-a-date',
          'input': <String, dynamic>{},
        }),
        throwsFormatException,
      );
      expect(
        () => BillHistoryEntry.fromJson(<String, dynamic>{
          'id': 'x',
          'createdAt': '2026-12-20T10:00:00Z',
          'input': <String, dynamic>{
            'electricity': <String, dynamic>{
              'tariff': 'unknown',
              'pmd': 10,
              'kwh': 100,
            },
            'usage': 'household',
            'location': <String, dynamic>{
              'zone': 'none',
              'communeIsChefLieu': false,
            },
            'payment': 'cash',
          },
        }),
        throwsFormatException,
      );
    });
  });

  group('HistoryController', () {
    Future<SharedPreferences> prefs([Map<String, Object> values = const <String, Object>{}]) async {
      SharedPreferences.setMockInitialValues(values);
      return SharedPreferences.getInstance();
    }

    test('keeps entries newest first and persists them', () async {
      final SharedPreferences preferences = await prefs();
      final HistoryController controller = HistoryController(
        preferences: preferences,
        clock: () => DateTime.utc(2026, 12, 20, 12),
      );

      expect(controller.isEmpty, isTrue);
      await controller.add(
        _electricityInput(kwh: 100),
        createdAt: DateTime.utc(2026, 12, 20, 10),
      );
      await controller.add(
        _electricityInput(kwh: 300),
        createdAt: DateTime.utc(2026, 12, 20, 11),
      );

      expect(controller.entries, hasLength(2));
      expect(controller.entries.first.input.electricity?.totalKwh, 300);
      expect(controller.entries.last.input.electricity?.totalKwh, 100);

      final HistoryController reloaded = HistoryController(
        preferences: preferences,
      );
      expect(reloaded.entries, hasLength(2));
      expect(reloaded.entries.first.input.electricity?.totalKwh, 300);
      expect(reloaded.entries.first.createdAt, DateTime.utc(2026, 12, 20, 11));
    });

    test('skips corrupt entries and keeps the valid ones', () async {
      final BillInput input = _combinedInput();
      final BillHistoryEntry entry = BillHistoryEntry(
        id: 'valid',
        createdAt: DateTime.utc(2026, 12, 20),
        input: input,
      );
      final SharedPreferences preferences = await prefs(<String, Object>{
        HistoryController.storageKey: <String>[
          'not json',
          jsonEncode(<String, Object?>{'id': 'broken'}),
          jsonEncode(entry.toJson()),
        ],
      });
      final HistoryController controller = HistoryController(
        preferences: preferences,
      );
      expect(controller.entries, hasLength(1));
      expect(controller.entries.single.id, 'valid');
    });

    test('removes a single entry and clears the whole history', () async {
      final SharedPreferences preferences = await prefs();
      final HistoryController controller = HistoryController(
        preferences: preferences,
      );
      await controller.add(
        _electricityInput(kwh: 100),
        createdAt: DateTime.utc(2026, 12, 20, 10),
      );
      await controller.add(
        _electricityInput(kwh: 200),
        createdAt: DateTime.utc(2026, 12, 20, 11),
      );
      final String firstId = controller.entries.first.id;

      int notifications = 0;
      controller.addListener(() => notifications++);

      await controller.remove('missing');
      expect(controller.entries, hasLength(2));
      expect(notifications, 0);

      await controller.remove(firstId);
      expect(controller.entries, hasLength(1));
      expect(notifications, 1);

      await controller.clear();
      expect(controller.isEmpty, isTrue);
      expect(notifications, 2);

      final HistoryController reloaded = HistoryController(
        preferences: preferences,
      );
      expect(reloaded.isEmpty, isTrue);
    });

    test('caps the stored history at maxEntries', () async {
      final SharedPreferences preferences = await prefs();
      final HistoryController controller = HistoryController(
        preferences: preferences,
      );
      for (int i = 0; i < HistoryController.maxEntries + 3; i++) {
        await controller.add(
          _electricityInput(kwh: i.toDouble()),
          createdAt: DateTime.utc(2026, 12, 20).add(Duration(minutes: i)),
        );
      }
      expect(controller.entries, hasLength(HistoryController.maxEntries));
      expect(
        controller.entries.first.input.electricity?.totalKwh,
        (HistoryController.maxEntries + 2).toDouble(),
      );
      final HistoryController reloaded = HistoryController(
        preferences: preferences,
      );
      expect(reloaded.entries, hasLength(HistoryController.maxEntries));
    });

    test('works without persistent storage', () async {
      final HistoryController controller = HistoryController();
      await controller.add(_electricityInput());
      expect(controller.entries, hasLength(1));
      await controller.remove(controller.entries.first.id);
      expect(controller.isEmpty, isTrue);
    });
  });

  test('recomputed saved bills keep the exact engine result', () {
    final BillInput input = _combinedInput();
    final BillResult first = BillCalculator.calculate(input);
    final BillHistoryEntry entry = BillHistoryEntry.fromJson(
      jsonDecode(
            jsonEncode(
              BillHistoryEntry(
                id: 'x',
                createdAt: DateTime.utc(2026, 12, 20),
                input: input,
              ).toJson(),
            ),
          )
          as Map<String, dynamic>,
    );
    final BillResult second = BillCalculator.calculate(entry.input);
    expect(second.totalDue, first.totalDue);
    expect(second.netTtc, first.netTtc);
    expect(second.totalVat, first.totalVat);
    expect(second.supportAmount, first.supportAmount);
    expect(second.housingTax, first.housingTax);
    expect(second.stampDuty, first.stampDuty);
  });
}
