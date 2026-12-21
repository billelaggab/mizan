import 'package:flutter_test/flutter_test.dart';

import 'package:mizan/features/calculator/domain/bill_calculator.dart';
import 'package:mizan/features/calculator/domain/bill_history_entry.dart';
import 'package:mizan/features/calculator/domain/bill_input.dart';
import 'package:mizan/features/calculator/domain/history_stats.dart';
import 'package:mizan/features/calculator/domain/tariffs.dart';

BillHistoryEntry _entry(String id, DateTime createdAt, BillInput input) =>
    BillHistoryEntry(id: id, createdAt: createdAt, input: input);

BillInput _electricity(double kwh) => BillInput(
  electricity: ElectricityInput.progressive(
    tariff: ElectricityTariff.progressive54M,
    pmd: 4,
    kwh: kwh,
  ),
  usage: UsageCategory.household,
  location: BillingLocation.fromWilaya(wilayaCode: '19'),
);

BillInput _gas(double cubicMeters) => BillInput(
  gas: GasInput.cubicMeters(
    tariff: GasTariff.progressive23M,
    cubicMeters: cubicMeters,
  ),
  usage: UsageCategory.household,
  location: BillingLocation.fromWilaya(wilayaCode: '19'),
);

BillInput _combined() => BillInput(
  electricity: ElectricityInput.progressive(
    tariff: ElectricityTariff.progressive54M,
    pmd: 10,
    kwh: 400,
  ),
  gas: GasInput.cubicMeters(
    tariff: GasTariff.progressive23M,
    cubicMeters: 300,
  ),
  usage: UsageCategory.household,
  location: BillingLocation.fromWilaya(wilayaCode: '16'),
);

double _electricityTtc(BillInput input) =>
    BillCalculator.calculate(input).electricity?.totalTtc ?? 0;

double _gasTtc(BillInput input) =>
    BillCalculator.calculate(input).gas?.totalTtc ?? 0;

void main() {
  group('HistoryStats.monthlySpend', () {
    test('returns zero-filled buckets ending at the current month', () {
      final List<MonthlySpend> points = HistoryStats.monthlySpend(
        <BillHistoryEntry>[],
        now: DateTime(2026, 2, 15, 12),
      );
      expect(points, hasLength(6));
      expect(
        points.map((MonthlySpend p) => p.month).toList(),
        <DateTime>[
          DateTime(2025, 9),
          DateTime(2025, 10),
          DateTime(2025, 11),
          DateTime(2025, 12),
          DateTime(2026, 1),
          DateTime(2026, 2),
        ],
      );
      for (final MonthlySpend p in points) {
        expect(p.electricity, 0);
        expect(p.gas, 0);
        expect(p.total, 0);
      }
    });

    test('handles a zero or negative month count', () {
      expect(
        HistoryStats.monthlySpend(
          <BillHistoryEntry>[],
          now: DateTime(2026, 2, 15),
          months: 0,
        ),
        isEmpty,
      );
    });

    test('groups entries by month and separates electricity from gas', () {
      final BillInput decElec = _electricity(300);
      final BillInput decElec2 = _electricity(150);
      final BillInput decGas = _gas(250);
      final BillInput janCombined = _combined();
      final List<BillHistoryEntry> entries = <BillHistoryEntry>[
        _entry('a', DateTime(2026, 12, 3, 9), decElec),
        _entry('b', DateTime(2026, 12, 20, 18), decElec2),
        _entry('c', DateTime(2026, 12, 28, 11), decGas),
        _entry('d', DateTime(2027, 1, 5, 8), janCombined),
        // Older than the six-month window (Aug 2026 - Jan 2027).
        _entry('old', DateTime(2026, 7, 31, 23), decElec),
      ];

      final List<MonthlySpend> points = HistoryStats.monthlySpend(
        entries,
        now: DateTime(2027, 1, 15, 12),
      );
      expect(points, hasLength(6));
      expect(points.first.month, DateTime(2026, 8));
      expect(points.last.month, DateTime(2027, 1));

      final MonthlySpend dec = points[4];
      expect(dec.month, DateTime(2026, 12));
      expect(
        dec.electricity,
        closeTo(_electricityTtc(decElec) + _electricityTtc(decElec2), 1e-9),
      );
      expect(dec.gas, closeTo(_gasTtc(decGas), 1e-9));
      expect(dec.total, closeTo(dec.electricity + dec.gas, 1e-9));

      final MonthlySpend jan = points[5];
      expect(jan.month, DateTime(2027, 1));
      expect(jan.electricity, closeTo(_electricityTtc(janCombined), 1e-9));
      expect(jan.gas, closeTo(_gasTtc(janCombined), 1e-9));

      for (int i = 0; i < 4; i++) {
        expect(points[i].total, 0);
      }
    });

    test('honours a custom number of months', () {
      final List<MonthlySpend> points = HistoryStats.monthlySpend(
        <BillHistoryEntry>[
          _entry('e', DateTime(2026, 12, 10), _electricity(200)),
        ],
        now: DateTime(2027, 1, 10),
        months: 2,
      );
      expect(points, hasLength(2));
      expect(points.first.month, DateTime(2026, 12));
      expect(points.first.electricity, closeTo(_electricityTtc(_electricity(200)), 1e-9));
      expect(points.last.month, DateTime(2027, 1));
      expect(points.last.total, 0);
    });
  });

  group('HistoryStats.energyMix', () {
    test('is zero for an empty history', () {
      final EnergyMix mix = HistoryStats.energyMix(<BillHistoryEntry>[]);
      expect(mix.electricity, 0);
      expect(mix.gas, 0);
      expect(mix.total, 0);
      expect(mix.electricityShare, 0);
      expect(mix.gasShare, 0);
    });

    test('sums electricity and gas spending across entries', () {
      final BillInput elec = _electricity(300);
      final BillInput gas = _gas(250);
      final BillInput combined = _combined();
      final List<BillHistoryEntry> entries = <BillHistoryEntry>[
        _entry('1', DateTime(2026, 10, 1), elec),
        _entry('2', DateTime(2026, 11, 1), gas),
        _entry('3', DateTime(2026, 12, 1), combined),
      ];
      final EnergyMix mix = HistoryStats.energyMix(entries);
      expect(
        mix.electricity,
        closeTo(_electricityTtc(elec) + _electricityTtc(combined), 1e-9),
      );
      expect(mix.gas, closeTo(_gasTtc(gas) + _gasTtc(combined), 1e-9));
      expect(mix.total, closeTo(mix.electricity + mix.gas, 1e-9));
      expect(mix.electricityShare + mix.gasShare, closeTo(1, 1e-9));
    });

    test('electricity-only history has a 100% electricity share', () {
      final EnergyMix mix = HistoryStats.energyMix(<BillHistoryEntry>[
        _entry('1', DateTime(2026, 12, 1), _electricity(300)),
      ]);
      expect(mix.electricityShare, 1);
      expect(mix.gasShare, 0);
      expect(mix.gas, 0);
    });
  });
}
