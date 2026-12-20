import 'bill_input.dart';
import 'money.dart';
import 'tariffs.dart';

/// One charged line of an energy bill (a tranche or a time-of-use slot).
class TariffLine {
  const TariffLine({
    required this.slot,
    required this.quantity,
    required this.unitPrice,
    required this.ht9,
    required this.ht19,
    required this.tva9,
    required this.tva19,
  });

  /// Bracket or time-of-use slot.
  final ChargeSlot slot;

  /// Quantity in kWh or thermies.
  final double quantity;

  /// Unit price in DA per kWh or per therm (excluding tax).
  final double unitPrice;

  /// Amount excluding tax taxed at the reduced 9% rate.
  final double ht9;

  /// Amount excluding tax taxed at the standard 19% rate.
  final double ht19;

  /// Reduced-rate VAT (9%).
  final double tva9;

  /// Standard-rate VAT (19%).
  final double tva19;

  /// Total amount excluding tax for this line (`ht9 + ht19`).
  double get amountHt => Money.round(ht9 + ht19);

  /// Total VAT for this line.
  double get vat => Money.round(tva9 + tva19);

  /// Total including tax for this line.
  double get totalTtc => Money.round(amountHt + vat);
}

/// Energy charges for one energy family (electricity or gas).
class EnergyCharges {
  const EnergyCharges({
    required this.kind,
    required this.tariffLabel,
    required this.consumption,
    required this.lines,
    required this.primeFixeHt,
    required this.primeFixeVat,
    this.cubicMeters,
    this.pcs,
  });

  final EnergyKind kind;

  /// Official tariff code (for example `54M` or `23M`).
  final String tariffLabel;

  /// kWh for electricity, thermies for gas.
  final double consumption;

  /// Charged lines (all brackets or time-of-use slots of the tariff).
  final List<TariffLine> lines;

  /// Prime fixe excluding tax for the quarter.
  final double primeFixeHt;

  /// Reduced-rate VAT on the prime fixe.
  final double primeFixeVat;

  /// Gas volume in m³ (gas only).
  final double? cubicMeters;

  /// PCS used for conversion (gas only).
  final double? pcs;

  /// Line for [slot], or null when the tariff has no such slot.
  TariffLine? lineFor(ChargeSlot slot) {
    for (final TariffLine line in lines) {
      if (line.slot == slot) {
        return line;
      }
    }
    return null;
  }

  double get primeFixeTtc => Money.round(primeFixeHt + primeFixeVat);

  /// Consumption amount excluding tax (lines only, without prime fixe).
  double get consumptionHt =>
      Money.round(lines.fold(0, (double sum, TariffLine l) => sum + l.amountHt));

  double get consumptionVat9 =>
      Money.round(lines.fold(0, (double sum, TariffLine l) => sum + l.tva9));

  double get consumptionVat19 =>
      Money.round(lines.fold(0, (double sum, TariffLine l) => sum + l.tva19));

  /// Total VAT on consumption.
  double get consumptionVat => Money.round(consumptionVat9 + consumptionVat19);

  /// Consumption amount including tax (lines only, without prime fixe).
  double get consumptionTtc => Money.round(consumptionHt + consumptionVat);

  /// Total VAT at 9% including the prime fixe VAT.
  double get totalVat9 => Money.round(consumptionVat9 + primeFixeVat);

  /// Total VAT at 19%.
  double get totalVat19 => consumptionVat19;

  /// Total VAT including the prime fixe VAT.
  double get totalVat => Money.round(totalVat9 + totalVat19);

  /// Total excluding tax including the prime fixe.
  double get totalHt => Money.round(consumptionHt + primeFixeHt);

  /// Total including tax including the prime fixe.
  double get totalTtc => Money.round(totalHt + totalVat);

  /// Average daily consumption over the 90-day quarter (kWh/day or th/day).
  double get dailyConsumption => Money.round(consumption / kBillingDays);

  /// Average daily energy cost: consumption TTC divided by 90 days.
  double get dailyCost => Money.round(consumptionTtc / kBillingDays);

  /// Transparency contribution (display only, never added to the bill).
  double get transparencyContribution => Money.round(
    consumption *
        (kind == EnergyKind.electricity
            ? kTransparencyElectricityDaPerKwh
            : kTransparencyGasDaPerTherm),
  );
}

/// State support deduction applied to an electricity bill.
class SupportAdjustment {
  const SupportAdjustment({
    required this.zone,
    required this.rate,
    required this.base,
    required this.amount,
  });

  /// [SupportZone.south] or [SupportZone.highlands].
  final SupportZone zone;

  /// Applied reduction rate (0.65, 0.25 or 0.10).
  final double rate;

  /// Excluding-tax base amount of the reduction.
  final double base;

  /// Positive deduction amount in DA, subtracted after VAT.
  final double amount;
}

/// Full result of a bill estimate.
class BillResult {
  const BillResult({
    required this.input,
    this.electricity,
    this.gas,
    this.support,
    required this.totalHt,
    required this.totalVat9,
    required this.totalVat19,
    required this.totalVat,
    required this.grossTtc,
    required this.fixedDuty,
    required this.housingTax,
    required this.netTtc,
    required this.stampDuty,
    required this.totalDue,
  });

  final BillInput input;
  final EnergyCharges? electricity;
  final EnergyCharges? gas;

  /// Support deduction (null when the location has no support zone).
  final SupportAdjustment? support;

  /// Total excluding tax: consumption + prime fixe (electricity + gas).
  final double totalHt;

  /// Total VAT at 9% (consumption + prime fixe).
  final double totalVat9;

  /// Total VAT at 19% (consumption only).
  final double totalVat19;

  /// Total VAT (9% + 19%).
  final double totalVat;

  /// Total including tax before support, duties and housing tax.
  final double grossTtc;

  /// Fixed duty on radio/TV broadcasting (droit fixe), in DA.
  final double fixedDuty;

  /// Quarterly housing tax (taxe d'habitation), in DA.
  final double housingTax;

  /// Net amount payable including tax, after support and duties.
  final double netTtc;

  /// Stamp duty (droit de timbre), charged on cash payments only.
  final double stampDuty;

  /// Final amount to pay: [netTtc] + [stampDuty].
  final double totalDue;

  /// Positive support deduction amount (0 when none).
  double get supportAmount => support?.amount ?? 0;

  /// [grossTtc] after the support deduction, before duties.
  double get amountAfterSupport => Money.round(grossTtc - supportAmount);
}
