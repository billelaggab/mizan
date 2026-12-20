/// Tariff catalogue for low-voltage electricity and low-pressure natural gas.
///
/// Constants follow CREG decision D/22-15/CD (tariffs effective 1 January
/// 2016) and the official CREG bill simulator (`mouhakat.creg.dz`). Prices
/// are excluding tax (HT) in Algerian dinars.
library;

/// Energy family being billed.
enum EnergyKind { electricity, gas }

/// Value-added tax rate applied to a tariff bracket.
enum VatRate {
  /// Reduced rate (9%): first tranches of household/non-household usage and
  /// every fixed fee.
  reduced(0.09),

  /// Standard rate (19%): upper progressive tranches.
  standard(0.19);

  const VatRate(this.rate);

  final double rate;
}

/// A line category on an energy bill.
///
/// Progressive tariffs use [tranche1]..[tranche4]; time-of-use tariffs use
/// [pointe], [pleine], [creux], [horsPointe], [jour] and [nuit].
enum ChargeSlot {
  tranche1,
  tranche2,
  tranche3,
  tranche4,
  pointe,
  pleine,
  creux,
  horsPointe,
  jour,
  nuit,
}

/// One bracket of a progressive tariff.
class TariffBracket {
  const TariffBracket({
    required this.upTo,
    required this.unitPrice,
    required this.vatRate,
  });

  /// Inclusive upper bound in kWh (electricity) or thermies (gas).
  /// The last bracket uses [double.infinity].
  final double upTo;

  /// Unit price in DA per kWh or per therm, excluding tax.
  final double unitPrice;

  /// VAT rate applied to the amount of this bracket.
  final VatRate vatRate;
}

/// Base tariff options for low-voltage electricity.
///
/// `M` options are household (ménage) tariffs; `NM` options are non-household
/// (non-ménage) tariffs. `54` is a single progressive tariff, while `51`, `52`
/// and `53` are time-of-use options with three, two and two slots.
enum ElectricityTariff {
  progressive54M(
    label: '54M',
    household: true,
    monthlyRedevance: 0,
    monthlyMad: 4.37,
    brackets: <TariffBracket>[
      TariffBracket(upTo: 125, unitPrice: 1.7787, vatRate: VatRate.reduced),
      TariffBracket(upTo: 250, unitPrice: 4.1789, vatRate: VatRate.reduced),
      TariffBracket(upTo: 1000, unitPrice: 4.8120, vatRate: VatRate.standard),
      TariffBracket(
        upTo: double.infinity,
        unitPrice: 5.4796,
        vatRate: VatRate.standard,
      ),
    ],
  ),
  progressive54NM(
    label: '54NM',
    household: false,
    monthlyRedevance: 0,
    monthlyMad: 4.37,
    brackets: <TariffBracket>[
      TariffBracket(upTo: 250, unitPrice: 4.1789, vatRate: VatRate.reduced),
      TariffBracket(upTo: 1000, unitPrice: 4.8120, vatRate: VatRate.standard),
      TariffBracket(
        upTo: double.infinity,
        unitPrice: 5.4796,
        vatRate: VatRate.standard,
      ),
    ],
  ),
  timeOfUse51M(
    label: '51M',
    household: true,
    monthlyRedevance: 286.44,
    monthlyMad: 29.85,
    touPrices: <ChargeSlot, double>{
      ChargeSlot.pointe: 8.1147,
      ChargeSlot.pleine: 2.1645,
      ChargeSlot.creux: 1.2050,
    },
  ),
  timeOfUse51NM(
    label: '51NM',
    household: false,
    monthlyRedevance: 286.44,
    monthlyMad: 29.85,
    touPrices: <ChargeSlot, double>{
      ChargeSlot.pointe: 8.1147,
      ChargeSlot.pleine: 2.1645,
      ChargeSlot.creux: 1.2050,
    },
  ),
  timeOfUse52M(
    label: '52M',
    household: true,
    monthlyRedevance: 66.40,
    monthlyMad: 29.85,
    touPrices: <ChargeSlot, double>{
      ChargeSlot.pointe: 8.1147,
      ChargeSlot.horsPointe: 1.7807,
    },
  ),
  timeOfUse52NM(
    label: '52NM',
    household: false,
    monthlyRedevance: 66.40,
    monthlyMad: 29.85,
    touPrices: <ChargeSlot, double>{
      ChargeSlot.pointe: 8.1147,
      ChargeSlot.horsPointe: 1.7807,
    },
  ),
  timeOfUse53M(
    label: '53M',
    household: true,
    monthlyRedevance: 66.40,
    monthlyMad: 14.81,
    touPrices: <ChargeSlot, double>{
      ChargeSlot.jour: 4.8698,
      ChargeSlot.nuit: 1.2050,
    },
  ),
  timeOfUse53NM(
    label: '53NM',
    household: false,
    monthlyRedevance: 66.40,
    monthlyMad: 14.81,
    touPrices: <ChargeSlot, double>{
      ChargeSlot.jour: 4.8698,
      ChargeSlot.nuit: 1.2050,
    },
  );

  const ElectricityTariff({
    required this.label,
    required this.household,
    required this.monthlyRedevance,
    required this.monthlyMad,
    this.brackets = const <TariffBracket>[],
    this.touPrices = const <ChargeSlot, double>{},
  });

  /// Official option code shown on bills (for example `54M`).
  final String label;

  /// Whether this is a household (ménage) tariff.
  final bool household;

  /// Fixed part of the quarterly prime fixe per month (DA/month).
  final double monthlyRedevance;

  /// Price per kW of subscribed power per month (DA/kW/month).
  final double monthlyMad;

  /// Progressive brackets (empty for time-of-use tariffs).
  final List<TariffBracket> brackets;

  /// Time-of-use prices per slot (empty for progressive tariffs).
  final Map<ChargeSlot, double> touPrices;

  bool get isTimeOfUse => touPrices.isNotEmpty;
}

/// Base tariff options for low-pressure natural gas.
enum GasTariff {
  progressive23M(
    label: '23M',
    household: true,
    monthlyFixedFee: 28.5,
    brackets: <TariffBracket>[
      TariffBracket(upTo: 1125, unitPrice: 0.1682, vatRate: VatRate.reduced),
      TariffBracket(upTo: 2500, unitPrice: 0.3245, vatRate: VatRate.reduced),
      TariffBracket(upTo: 7500, unitPrice: 0.4025, vatRate: VatRate.standard),
      TariffBracket(
        upTo: double.infinity,
        unitPrice: 0.4599,
        vatRate: VatRate.standard,
      ),
    ],
  ),
  progressive23NM(
    label: '23NM',
    household: false,
    monthlyFixedFee: 28.5,
    brackets: <TariffBracket>[
      TariffBracket(upTo: 2500, unitPrice: 0.3245, vatRate: VatRate.reduced),
      // The official simulator prints this bracket's HT amount in its "9%"
      // row but actually computes 19% VAT on it (verified on 2,835 and
      // 9,450 th bills); the billed total therefore matches the standard rate.
      TariffBracket(upTo: 7500, unitPrice: 0.4025, vatRate: VatRate.standard),
      TariffBracket(
        upTo: double.infinity,
        unitPrice: 0.4599,
        vatRate: VatRate.standard,
      ),
    ],
  );

  const GasTariff({
    required this.label,
    required this.household,
    required this.monthlyFixedFee,
    required this.brackets,
  });

  /// Official option code shown on bills (for example `23M`).
  final String label;

  /// Whether this is a household (ménage) tariff.
  final bool household;

  /// Flat quarterly fixed fee per month (DA/month).
  final double monthlyFixedFee;

  /// Progressive brackets in thermies.
  final List<TariffBracket> brackets;
}

/// Default higher heating value of distributed natural gas (thermies per m³).
const double kDefaultPcs = 9.45;

/// Subscribed power options offered on low-voltage household meters (kW).
const List<double> kPmdOptions = <double>[4, 6, 12, 20, 40, 60, 80];

/// Inclusive bounds accepted for the PCS (thermies per m³).
const double kMinPcs = 8;
const double kMaxPcs = 12;

/// A quarterly bill covers three months / 90 days.
const int kBillingMonths = 3;
const int kBillingDays = 90;

/// The first 250 kWh of a quarterly time-of-use bill are taxed at the reduced
/// VAT rate; the rest is taxed at the standard rate.
const double kReducedVatThresholdKwh = 250;

/// Transparency contribution shown on bills but never added to the total:
/// 70 cDA/kWh (electricity) and 0.07 cDA/therm (gas).
const double kTransparencyElectricityDaPerKwh = 0.70;
const double kTransparencyGasDaPerTherm = 0.0007;

/// Minimum stamp duty (droit de timbre) charged on cash payments, in DA.
const int kMinimumStampDutyDa = 5;
