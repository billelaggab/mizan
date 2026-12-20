import 'bill_input.dart';
import 'bill_result.dart';
import 'money.dart';
import 'tariffs.dart';

/// Pure billing engine for low-voltage electricity and low-pressure gas.
///
/// The rules are aligned with the official CREG bill simulator so that an
/// estimate reproduces the official breakdown for standard quarterly bills.
abstract final class BillCalculator {
  static const List<ChargeSlot> _trancheSlots = <ChargeSlot>[
    ChargeSlot.tranche1,
    ChargeSlot.tranche2,
    ChargeSlot.tranche3,
    ChargeSlot.tranche4,
  ];

  /// Computes the complete bill breakdown for [input].
  static BillResult calculate(BillInput input) {
    final EnergyCharges? electricity = input.electricity == null
        ? null
        : _electricityCharges(input.electricity!);
    final EnergyCharges? gas = input.gas == null
        ? null
        : _gasCharges(input.gas!);

    final double totalHt = Money.round(
      (electricity?.totalHt ?? 0) + (gas?.totalHt ?? 0),
    );
    final double totalVat9 = Money.round(
      (electricity?.totalVat9 ?? 0) + (gas?.totalVat9 ?? 0),
    );
    final double totalVat19 = Money.round(
      (electricity?.totalVat19 ?? 0) + (gas?.totalVat19 ?? 0),
    );
    final double totalVat = Money.round(totalVat9 + totalVat19);
    final double grossTtc = Money.round(totalHt + totalVat);

    final SupportAdjustment? support = _support(input, electricity);
    final double fixedDuty = _fixedDuty(input);
    final double housingTax = _housingTax(input);

    final double supportAmount = support?.amount ?? 0;
    final double netTtc = Money.round(
      grossTtc - supportAmount + fixedDuty + housingTax,
    );
    final double stampDuty = input.payment == PaymentChannel.cash
        ? _stampDuty(netTtc)
        : 0;
    final double totalDue = Money.round(netTtc + stampDuty);

    return BillResult(
      input: input,
      electricity: electricity,
      gas: gas,
      support: support,
      totalHt: totalHt,
      totalVat9: totalVat9,
      totalVat19: totalVat19,
      totalVat: totalVat,
      grossTtc: grossTtc,
      fixedDuty: fixedDuty,
      housingTax: housingTax,
      netTtc: netTtc,
      stampDuty: stampDuty,
      totalDue: totalDue,
    );
  }

  static EnergyCharges _electricityCharges(ElectricityInput input) {
    final ElectricityTariff tariff = input.tariff;
    final List<TariffLine> lines = tariff.isTimeOfUse
        ? _timeOfUseLines(input)
        : _progressiveLines(tariff.brackets, input.totalKwh!);

    // Quarterly prime fixe: three months of (redevance + PMD × MAD).
    final double primeFixeHt = Money.round(
      (tariff.monthlyRedevance + input.pmd * tariff.monthlyMad) *
          kBillingMonths,
    );
    final double primeFixeVat = Money.round(
      primeFixeHt * VatRate.reduced.rate,
    );

    return EnergyCharges(
      kind: EnergyKind.electricity,
      tariffLabel: tariff.label,
      consumption: input.consumptionKwh,
      lines: List<TariffLine>.unmodifiable(lines),
      primeFixeHt: primeFixeHt,
      primeFixeVat: primeFixeVat,
    );
  }

  static EnergyCharges _gasCharges(GasInput input) {
    final GasTariff tariff = input.tariff;
    final List<TariffLine> lines = _progressiveLines(
      tariff.brackets,
      input.thermies,
    );
    final double primeFixeHt = Money.round(
      tariff.monthlyFixedFee * kBillingMonths,
    );
    final double primeFixeVat = Money.round(
      primeFixeHt * VatRate.reduced.rate,
    );

    return EnergyCharges(
      kind: EnergyKind.gas,
      tariffLabel: tariff.label,
      consumption: input.thermies,
      lines: List<TariffLine>.unmodifiable(lines),
      primeFixeHt: primeFixeHt,
      primeFixeVat: primeFixeVat,
      cubicMeters: input.cubicMeters,
      pcs: input.pcs,
    );
  }

  /// Splits [consumption] across the progressive [brackets].
  ///
  /// Each line's HT is rounded to the cent before VAT is computed on it, which
  /// is how the official bill prints and sums its tranches.
  static List<TariffLine> _progressiveLines(
    List<TariffBracket> brackets,
    double consumption,
  ) {
    final List<TariffLine> lines = <TariffLine>[];
    double lowerBound = 0;
    for (int i = 0; i < brackets.length; i++) {
      final TariffBracket bracket = brackets[i];
      final double quantity;
      if (consumption <= lowerBound) {
        quantity = 0;
      } else if (bracket.upTo.isFinite && consumption > bracket.upTo) {
        quantity = bracket.upTo - lowerBound;
      } else {
        quantity = consumption - lowerBound;
      }

      final double roundedHt = Money.round(quantity * bracket.unitPrice);
      final bool reduced = bracket.vatRate == VatRate.reduced;
      final double ht9 = reduced ? roundedHt : 0;
      final double ht19 = reduced ? 0 : roundedHt;
      final double tva9 = reduced
          ? Money.round(ht9 * VatRate.reduced.rate)
          : 0;
      final double tva19 = reduced
          ? 0
          : Money.round(ht19 * VatRate.standard.rate);

      lines.add(
        TariffLine(
          slot: _trancheSlots[i],
          quantity: quantity,
          unitPrice: bracket.unitPrice,
          ht9: ht9,
          ht19: ht19,
          tva9: tva9,
          tva19: tva19,
        ),
      );
      lowerBound = bracket.upTo;
    }
    return lines;
  }

  /// Builds time-of-use lines.
  ///
  /// The reduced 9% VAT applies to the share of the first 250 kWh of the
  /// quarter; the remaining share is taxed at 19%. The share is applied
  /// proportionally to every time slot, as on the official simulator.
  static List<TariffLine> _timeOfUseLines(ElectricityInput input) {
    final ElectricityTariff tariff = input.tariff;
    final double total = input.consumptionKwh;
    final double reducedShare =
        (total <= 0 || total <= kReducedVatThresholdKwh)
        ? 1
        : kReducedVatThresholdKwh / total;

    final List<TariffLine> lines = <TariffLine>[];
    for (final MapEntry<ChargeSlot, double> entry in tariff.touPrices.entries) {
      final double quantity = input.kwhFor(entry.key);
      final double rawAmount = quantity * entry.value;
      final double ht9 = Money.round(rawAmount * reducedShare);
      final double ht19 = Money.round(rawAmount * (1 - reducedShare));
      final double tva9 = Money.round(ht9 * VatRate.reduced.rate);
      final double tva19 = Money.round(ht19 * VatRate.standard.rate);

      lines.add(
        TariffLine(
          slot: entry.key,
          quantity: quantity,
          unitPrice: entry.value,
          ht9: ht9,
          ht19: ht19,
          tva9: tva9,
          tva19: tva19,
        ),
      );
    }
    return lines;
  }

  /// State support deduction on the electricity portion of the bill.
  ///
  /// - South: 65% of (electricity consumption HT + prime fixe HT) for
  ///   households and farmers, 25% for other economic activities, deducted
  ///   after VAT. As in the official simulator, the annual kWh ceilings
  ///   (12,000 / 200,000 kWh) are not prorated on a single quarterly bill.
  /// - Hauts-Plateaux: 10% of the electricity consumption HT.
  ///
  /// Gas is never discounted.
  static SupportAdjustment? _support(
    BillInput input,
    EnergyCharges? electricity,
  ) {
    if (electricity == null || input.location.zone == SupportZone.none) {
      return null;
    }
    if (input.location.zone == SupportZone.south) {
      final double rate = switch (input.usage) {
        UsageCategory.household || UsageCategory.agriculture => 0.65,
        UsageCategory.economic => 0.25,
      };
      final double base = Money.round(
        electricity.consumptionHt + electricity.primeFixeHt,
      );
      return SupportAdjustment(
        zone: SupportZone.south,
        rate: rate,
        base: base,
        amount: Money.round(base * rate),
      );
    }
    final double base = electricity.consumptionHt;
    return SupportAdjustment(
      zone: SupportZone.highlands,
      rate: 0.10,
      base: base,
      amount: Money.round(base * 0.10),
    );
  }

  /// Fixed radio/TV duty based on the quarterly electricity consumption.
  ///
  /// Applies to household usage on household tariffs only:
  /// up to 70 kWh: 0; up to 190 kWh: 25 DA; up to 390 kWh: 100 DA; above:
  /// 200 DA.
  static double _fixedDuty(BillInput input) {
    final ElectricityInput? electricity = input.electricity;
    if (electricity == null) {
      return 0;
    }
    if (input.usage != UsageCategory.household ||
        !electricity.tariff.household) {
      return 0;
    }
    final double kwh = electricity.consumptionKwh;
    if (kwh <= 70) {
      return 0;
    }
    if (kwh <= 190) {
      return 25;
    }
    if (kwh <= 390) {
      return 100;
    }
    return 200;
  }

  /// Quarterly housing tax.
  ///
  /// The electricity tariff decides the class when electricity is billed
  /// (household 150/75 DA, non-household 600/300 DA for chef-lieu/other
  /// communes); a gas-only bill uses the gas tariff class.
  static double _housingTax(BillInput input) {
    final bool householdTariff =
        input.electricity?.tariff.household ?? input.gas!.tariff.household;
    if (householdTariff) {
      return input.location.isChefLieu ? 150 : 75;
    }
    return input.location.isChefLieu ? 600 : 300;
  }

  /// Stamp duty on cash payments: 1% of the net amount rounded up to the next
  /// dinar, with a minimum of 5 DA. Other payment channels pay none.
  static double _stampDuty(double netTtc) {
    if (netTtc <= 0) {
      return 0;
    }
    final int cents = Money.toCents(netTtc);
    final int units = (cents + 9999) ~/ 10000;
    return (units < kMinimumStampDutyDa ? kMinimumStampDutyDa : units)
        .toDouble();
  }
}
