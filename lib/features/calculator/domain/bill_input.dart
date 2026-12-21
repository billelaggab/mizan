import 'tariffs.dart';

/// How the customer uses the energy; drives support reductions and duties.
enum UsageCategory {
  /// Household (ménage) usage.
  household,

  /// Farming / agricultural usage.
  agriculture,

  /// Professional or commercial usage outside agriculture.
  economic,
}

/// Payment channel; cash payments at an agency carry stamp duty.
enum PaymentChannel {
  /// Cash payment at a commercial agency: stamp duty applies.
  cash,

  /// Cheque, bank transfer, postal or online payment: no stamp duty.
  other,
}

/// State support zone of a wilaya.
enum SupportZone {
  /// No support.
  none,

  /// Southern wilayas: 65% for households/farmers, 25% for other businesses.
  south,

  /// Hauts-Plateaux wilayas: 10% of electricity consumption.
  highlands,
}

/// Geographic reference data used to derive billing advantages.
abstract final class AlgeriaZones {
  /// Southern wilayas: the ten historical southern wilayas plus the southern
  /// wilayas created in 2019 (49..58).
  ///
  /// Note: the CREG simulator's configuration lists wilaya 34 (Bordj Bou
  /// Arreridj) instead of 50 (Bordj Badji Mokhtar); this list follows the
  /// actual geography.
  static const Set<String> southWilayas = <String>{
    '01', // Adrar
    '03', // Laghouat
    '07', // Biskra
    '08', // Béchar
    '11', // Tamanrasset
    '30', // Ouargla
    '33', // Illizi
    '37', // Tindouf
    '39', // El Oued
    '47', // Ghardaïa
    '49', // Timimoun
    '50', // Bordj Badji Mokhtar
    '51', // Ouled Djellal
    '52', // Béni Abbès
    '53', // In Salah
    '54', // In Guezzam
    '55', // Touggourt
    '56', // Djanet
    '57', // El M'Ghair
    '58', // El Meniaa
  };

  /// Hauts-Plateaux wilayas: Djelfa, El Bayadh and Naâma.
  static const Set<String> highlandsWilayas = <String>{'17', '32', '45'};

  /// Wilayas whose every commune has the chef-lieu housing-tax rate.
  static const Set<String> alwaysChefLieuWilayas = <String>{
    '16', // Alger
    '23', // Annaba
    '25', // Constantine
    '31', // Oran
  };

  /// Returns the two-digit wilaya code, padding single-digit codes.
  static String normalizeWilayaCode(String code) {
    final String trimmed = code.trim();
    final String digits = trimmed.length == 1 ? '0$trimmed' : trimmed;
    if (!RegExp(r'^\d{2}$').hasMatch(digits)) {
      throw ArgumentError.value(
        code,
        'code',
        'Wilaya code must be a number between 01 and 58.',
      );
    }
    final int value = int.parse(digits);
    if (value < 1 || value > 58) {
      throw ArgumentError.value(
        code,
        'code',
        'Wilaya code must be a number between 01 and 58.',
      );
    }
    return digits;
  }

  /// State support zone of [code], or [SupportZone.none].
  static SupportZone zoneForWilayaCode(String code) {
    final String normalized = normalizeWilayaCode(code);
    if (southWilayas.contains(normalized)) {
      return SupportZone.south;
    }
    if (highlandsWilayas.contains(normalized)) {
      return SupportZone.highlands;
    }
    return SupportZone.none;
  }
}

/// Billing location: support zone and housing-tax class of the commune.
class BillingLocation {
  const BillingLocation({
    required this.zone,
    required this.isChefLieu,
    this.wilayaCode,
  });

  /// Builds a location from a wilaya code.
  ///
  /// [communeIsChefLieu] should be true when the commune is a chef-lieu de
  /// daïra (or otherwise uses the higher housing-tax rate). All communes of
  /// Alger, Annaba, Constantine and Oran are always chef-lieux.
  factory BillingLocation.fromWilaya({
    required String wilayaCode,
    bool communeIsChefLieu = false,
  }) {
    final String code = AlgeriaZones.normalizeWilayaCode(wilayaCode);
    return BillingLocation(
      zone: AlgeriaZones.zoneForWilayaCode(code),
      isChefLieu:
          AlgeriaZones.alwaysChefLieuWilayas.contains(code) ||
          communeIsChefLieu,
      wilayaCode: code,
    );
  }

  /// Support zone of the wilaya.
  final SupportZone zone;

  /// Whether the commune has the higher housing-tax rate (chef-lieu de daïra,
  /// or any commune of Alger, Annaba, Constantine and Oran).
  final bool isChefLieu;

  /// Two-digit wilaya code when the location was built from a wilaya.
  final String? wilayaCode;
}

/// Electricity consumption input.
///
/// Use [ElectricityInput.progressive] for the `54M`/`54NM` tariffs and
/// [ElectricityInput.timeOfUse] for `51M`/`51NM`/`52M`/`52NM`/`53M`/`53NM`.
class ElectricityInput {
  /// Progressive (single-register) electricity consumption in kWh.
  ///
  /// [pmd] is the subscribed power "puissance mise à disposition" in kW.
  ElectricityInput.progressive({
    required this.tariff,
    required this.pmd,
    required double kwh,
  }) : totalKwh = kwh,
       touKwh = const <ChargeSlot, double>{} {
    if (tariff.isTimeOfUse) {
      throw ArgumentError.value(
        tariff,
        'tariff',
        'Progressive input requires a progressive tariff (54M or 54NM).',
      );
    }
    _validatePmd(pmd);
    _validateNonNegative(kwh, 'kwh');
  }

  /// Time-of-use consumption in kWh per slot (missing slots are treated as 0).
  ///
  /// [pmd] is the subscribed power "puissance mise à disposition" in kW.
  ElectricityInput.timeOfUse({
    required this.tariff,
    required this.pmd,
    required Map<ChargeSlot, double> kwhBySlot,
  }) : totalKwh = null,
       touKwh = Map<ChargeSlot, double>.unmodifiable(kwhBySlot) {
    if (!tariff.isTimeOfUse) {
      throw ArgumentError.value(
        tariff,
        'tariff',
        'Time-of-use input requires a time-of-use tariff (51, 52 or 53).',
      );
    }
    _validatePmd(pmd);
    for (final MapEntry<ChargeSlot, double> entry in kwhBySlot.entries) {
      if (!tariff.touPrices.containsKey(entry.key) && entry.value != 0) {
        throw ArgumentError.value(
          entry.key,
          'kwhBySlot',
          'Slot is not part of tariff ${tariff.label}.',
        );
      }
      _validateNonNegative(entry.value, 'kwhBySlot[${entry.key.name}]');
    }
  }

  final ElectricityTariff tariff;

  /// Subscribed power in kW.
  final double pmd;

  /// Total kWh for progressive tariffs; null for time-of-use tariffs.
  final double? totalKwh;

  /// kWh per time-of-use slot; empty for progressive tariffs.
  final Map<ChargeSlot, double> touKwh;

  bool get isTimeOfUse => tariff.isTimeOfUse;

  /// Consumption for [slot] in kWh (0 when not provided).
  double kwhFor(ChargeSlot slot) => touKwh[slot] ?? 0;

  /// Total quarterly consumption in kWh.
  double get consumptionKwh {
    if (!tariff.isTimeOfUse) {
      return totalKwh!;
    }
    double total = 0;
    for (final ChargeSlot slot in tariff.touPrices.keys) {
      total += kwhFor(slot);
    }
    return total;
  }
}

/// Natural gas consumption input.
class GasInput {
  GasInput._(this.tariff, this.thermies, this.pcs, this._cubicMeters);

  /// Consumption given directly in thermies.
  factory GasInput.thermies({
    required GasTariff tariff,
    required double thermies,
    double pcs = kDefaultPcs,
  }) {
    _validatePcs(pcs);
    _validateNonNegative(thermies, 'thermies');
    return GasInput._(tariff, thermies, pcs, null);
  }

  /// Consumption given in cubic metres; converted with [pcs] (thermies/m³).
  factory GasInput.cubicMeters({
    required GasTariff tariff,
    required double cubicMeters,
    double pcs = kDefaultPcs,
  }) {
    _validatePcs(pcs);
    _validateNonNegative(cubicMeters, 'cubicMeters');
    return GasInput._(tariff, cubicMeters * pcs, pcs, cubicMeters);
  }

  /// Consumption from two meter readings: `(currentIndex - previousIndex)` m³.
  factory GasInput.fromMeterIndex({
    required GasTariff tariff,
    required double previousIndex,
    required double currentIndex,
    double pcs = kDefaultPcs,
  }) {
    _validatePcs(pcs);
    _validateNonNegative(previousIndex, 'previousIndex');
    _validateNonNegative(currentIndex, 'currentIndex');
    if (currentIndex < previousIndex) {
      throw ArgumentError.value(
        currentIndex,
        'currentIndex',
        'Current meter index must be greater than or equal to the previous one.',
      );
    }
    return GasInput.cubicMeters(
      tariff: tariff,
      cubicMeters: currentIndex - previousIndex,
      pcs: pcs,
    );
  }

  final GasTariff tariff;

  /// Billed energy in thermies.
  final double thermies;

  /// Higher heating value used for the m³ → thermies conversion.
  final double pcs;

  final double? _cubicMeters;

  /// Gas volume in m³.
  double get cubicMeters => _cubicMeters ?? thermies / pcs;
}

/// Complete input for one quarterly bill (electricity, gas, or both).
class BillInput {
  BillInput({
    this.electricity,
    this.gas,
    required this.usage,
    required this.location,
    this.payment = PaymentChannel.cash,
  }) {
    if (electricity == null && gas == null) {
      throw ArgumentError(
        'At least one of electricity or gas must be provided.',
      );
    }
  }

  final ElectricityInput? electricity;
  final GasInput? gas;
  final UsageCategory usage;
  final BillingLocation location;
  final PaymentChannel payment;
}

void _validatePmd(double pmd) {
  if (!pmd.isFinite || pmd <= 0) {
    throw ArgumentError.value(pmd, 'pmd', 'PMD must be a finite value > 0.');
  }
}

void _validatePcs(double pcs) {
  if (!pcs.isFinite || pcs < kMinPcs || pcs > kMaxPcs) {
    throw ArgumentError.value(
      pcs,
      'pcs',
      'PCS must be between $kMinPcs and $kMaxPcs thermies/m³.',
    );
  }
}

void _validateNonNegative(double value, String name) {
  if (!value.isFinite || value < 0) {
    throw ArgumentError.value(
      value,
      name,
      'Value must be finite and greater than or equal to 0.',
    );
  }
}
