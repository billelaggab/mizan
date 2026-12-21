import 'bill_calculator.dart';
import 'bill_history_entry.dart';
import 'money.dart';

/// Estimated spending for one calendar month.
class MonthlySpend {
  const MonthlySpend({
    required this.month,
    required this.electricity,
    required this.gas,
  });

  /// First day of the month (local time).
  final DateTime month;

  /// Estimated electricity spending in DA (energy TTC).
  final double electricity;

  /// Estimated gas spending in DA (energy TTC).
  final double gas;

  /// Combined estimated spending in DA.
  double get total => Money.round(electricity + gas);
}

/// Total estimated spending by energy over the whole history.
class EnergyMix {
  const EnergyMix({required this.electricity, required this.gas});

  final double electricity;
  final double gas;

  double get total => Money.round(electricity + gas);

  /// Share of electricity in the mix, 0..1 (0 when the total is zero).
  double get electricityShare => total <= 0 ? 0 : electricity / total;

  /// Share of gas in the mix, 0..1 (0 when the total is zero).
  double get gasShare => total <= 0 ? 0 : gas / total;
}

/// Pure-Dart aggregations of the saved bill history for the charts screen.
abstract final class HistoryStats {
  /// Number of months shown in the monthly spending chart.
  static const int defaultMonths = 6;

  /// Sums the estimated energy spending of [entries] per calendar month,
  /// returning [months] buckets ending with the month of [now].
  ///
  /// Entries outside the window are ignored. Each bucket is rounded to the
  /// cent; the returned list is ordered oldest month first.
  static List<MonthlySpend> monthlySpend(
    List<BillHistoryEntry> entries, {
    DateTime? now,
    int months = defaultMonths,
  }) {
    if (months <= 0) {
      return const <MonthlySpend>[];
    }
    final DateTime localNow = (now ?? DateTime.now()).toLocal();
    final List<DateTime> monthStarts = <DateTime>[
      for (int i = months - 1; i >= 0; i--)
        DateTime(localNow.year, localNow.month - i),
    ];
    final Map<int, int> indexByKey = <int, int>{
      for (int i = 0; i < monthStarts.length; i++)
        _monthKey(monthStarts[i]): i,
    };
    final List<double> electricity = List<double>.filled(months, 0);
    final List<double> gas = List<double>.filled(months, 0);

    for (final BillHistoryEntry entry in entries) {
      final DateTime local = entry.createdAt.toLocal();
      final int? index = indexByKey[_monthKey(local)];
      if (index == null) {
        continue;
      }
      final _Spend spend = _spendOf(entry);
      electricity[index] += spend.electricity;
      gas[index] += spend.gas;
    }

    return <MonthlySpend>[
      for (int i = 0; i < months; i++)
        MonthlySpend(
          month: monthStarts[i],
          electricity: Money.round(electricity[i]),
          gas: Money.round(gas[i]),
        ),
    ];
  }

  /// Sums the estimated electricity and gas spending across [entries].
  static EnergyMix energyMix(List<BillHistoryEntry> entries) {
    double electricity = 0;
    double gas = 0;
    for (final BillHistoryEntry entry in entries) {
      final _Spend spend = _spendOf(entry);
      electricity += spend.electricity;
      gas += spend.gas;
    }
    return EnergyMix(
      electricity: Money.round(electricity),
      gas: Money.round(gas),
    );
  }

  static _Spend _spendOf(BillHistoryEntry entry) {
    final result = BillCalculator.calculate(entry.input);
    return _Spend(
      electricity: result.electricity?.totalTtc ?? 0,
      gas: result.gas?.totalTtc ?? 0,
    );
  }

  static int _monthKey(DateTime month) => month.year * 12 + month.month;
}

class _Spend {
  const _Spend({required this.electricity, required this.gas});

  final double electricity;
  final double gas;
}
