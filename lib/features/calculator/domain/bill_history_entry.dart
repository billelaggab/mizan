import 'bill_input.dart';
import 'tariffs.dart';

/// One saved bill estimate, stored offline in the local history.
class BillHistoryEntry {
  const BillHistoryEntry({
    required this.id,
    required this.createdAt,
    required this.input,
  });

  /// Unique identifier within the history list.
  final String id;

  /// Instant when the estimate was saved (UTC).
  final DateTime createdAt;

  /// Complete bill input, enough to recompute the estimate at any time.
  final BillInput input;

  /// JSON-safe representation.
  Map<String, Object?> toJson() => <String, Object?>{
    'id': id,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'input': _encodeInput(input),
  };

  /// Parses a stored entry; throws [FormatException] or [ArgumentError] when
  /// the payload is malformed.
  factory BillHistoryEntry.fromJson(Map<String, dynamic> json) {
    final Object? id = json['id'];
    final Object? createdAtRaw = json['createdAt'];
    final Object? inputRaw = json['input'];
    if (id is! String || id.isEmpty) {
      throw const FormatException('History entry id is missing.');
    }
    if (createdAtRaw is! String) {
      throw const FormatException('History entry date is missing.');
    }
    final DateTime? createdAt = DateTime.tryParse(createdAtRaw);
    if (createdAt == null) {
      throw const FormatException('History entry date is invalid.');
    }
    if (inputRaw is! Map<String, dynamic>) {
      throw const FormatException('History entry input is missing.');
    }
    return BillHistoryEntry(
      id: id,
      createdAt: createdAt.toUtc(),
      input: _decodeInput(inputRaw),
    );
  }
}

Map<String, Object?> _encodeInput(BillInput input) {
  final ElectricityInput? electricity = input.electricity;
  final GasInput? gas = input.gas;
  final BillingLocation location = input.location;

  return <String, Object?>{
    if (electricity != null) 'electricity': _encodeElectricity(electricity),
    if (gas != null) 'gas': _encodeGas(gas),
    'usage': input.usage.name,
    'location': <String, Object?>{
      'wilayaCode': location.wilayaCode,
      'zone': location.zone.name,
      'communeIsChefLieu': location.isChefLieu,
    },
    'payment': input.payment.name,
  };
}

Map<String, Object?> _encodeElectricity(ElectricityInput input) {
  if (input.tariff.isTimeOfUse) {
    return <String, Object?>{
      'tariff': input.tariff.name,
      'pmd': input.pmd,
      'slots': <String, double>{
        for (final MapEntry<ChargeSlot, double> entry
            in input.touKwh.entries)
          entry.key.name: entry.value,
      },
    };
  }
  return <String, Object?>{
    'tariff': input.tariff.name,
    'pmd': input.pmd,
    'kwh': input.totalKwh,
  };
}

Map<String, Object?> _encodeGas(GasInput gas) {
  return <String, Object?>{
    'tariff': gas.tariff.name,
    'thermies': gas.thermies,
    'pcs': gas.pcs,
    'cubicMeters': gas.cubicMeters,
  };
}

BillInput _decodeInput(Map<String, dynamic> json) {
  final Object? electricityRaw = json['electricity'];
  final Object? gasRaw = json['gas'];
  final ElectricityInput? electricity = electricityRaw == null
      ? null
      : _decodeElectricity(_expectMap(electricityRaw, 'electricity'));
  final GasInput? gas = gasRaw == null
      ? null
      : _decodeGas(_expectMap(gasRaw, 'gas'));

  return BillInput(
    electricity: electricity,
    gas: gas,
    usage: _enumByName(UsageCategory.values, json['usage'], 'usage'),
    location: _decodeLocation(_expectMap(json['location'], 'location')),
    payment: _enumByName(PaymentChannel.values, json['payment'], 'payment'),
  );
}

ElectricityInput _decodeElectricity(Map<String, dynamic> json) {
  final ElectricityTariff tariff = _enumByName(
    ElectricityTariff.values,
    json['tariff'],
    'electricity.tariff',
  );
  final double pmd = _expectNumber(json['pmd'], 'electricity.pmd');

  if (tariff.isTimeOfUse) {
    final Map<String, dynamic> slots = _expectMap(
      json['slots'],
      'electricity.slots',
    );
    final Map<ChargeSlot, double> bySlot = <ChargeSlot, double>{};
    for (final MapEntry<String, dynamic> entry in slots.entries) {
      final ChargeSlot? slot = _tryEnumByName(
        ChargeSlot.values,
        entry.key,
      );
      if (slot == null) {
        throw FormatException('Unknown time-of-use slot ${entry.key}.');
      }
      bySlot[slot] = _expectNumber(
        entry.value,
        'electricity.slots.${entry.key}',
      );
    }
    return ElectricityInput.timeOfUse(
      tariff: tariff,
      pmd: pmd,
      kwhBySlot: bySlot,
    );
  }

  return ElectricityInput.progressive(
    tariff: tariff,
    pmd: pmd,
    kwh: _expectNumber(json['kwh'], 'electricity.kwh'),
  );
}

GasInput _decodeGas(Map<String, dynamic> json) {
  final GasTariff tariff = _enumByName(
    GasTariff.values,
    json['tariff'],
    'gas.tariff',
  );
  final double thermies = _expectNumber(json['thermies'], 'gas.thermies');
  final double pcs = _expectNumber(json['pcs'], 'gas.pcs');
  final Object? cubicRaw = json['cubicMeters'];
  if (cubicRaw != null) {
    final double cubicMeters = _expectNumber(cubicRaw, 'gas.cubicMeters');
    // Preserve the original m³ figure when it reproduces the stored energy
    // exactly; otherwise the estimate was entered directly in thermies.
    if (cubicMeters * pcs == thermies) {
      return GasInput.cubicMeters(
        tariff: tariff,
        cubicMeters: cubicMeters,
        pcs: pcs,
      );
    }
  }
  return GasInput.thermies(tariff: tariff, thermies: thermies, pcs: pcs);
}

BillingLocation _decodeLocation(Map<String, dynamic> json) {
  final Object? wilayaRaw = json['wilayaCode'];
  final Object? chefRaw = json['communeIsChefLieu'];
  if (chefRaw is! bool) {
    throw const FormatException('location.communeIsChefLieu must be a bool.');
  }
  if (wilayaRaw is String && wilayaRaw.isNotEmpty) {
    return BillingLocation.fromWilaya(
      wilayaCode: wilayaRaw,
      communeIsChefLieu: chefRaw,
    );
  }
  return BillingLocation(
    zone: _enumByName(SupportZone.values, json['zone'], 'location.zone'),
    isChefLieu: chefRaw,
  );
}

Map<String, dynamic> _expectMap(Object? raw, String field) {
  if (raw is Map<String, dynamic>) {
    return raw;
  }
  throw FormatException('$field must be an object.');
}

double _expectNumber(Object? raw, String field) {
  if (raw is num) {
    return raw.toDouble();
  }
  throw FormatException('$field must be a number.');
}

T _enumByName<T extends Enum>(List<T> values, Object? raw, String field) {
  final T? value = raw is String ? _tryEnumByName(values, raw) : null;
  if (value == null) {
    throw FormatException('$field has an unknown value.');
  }
  return value;
}

T? _tryEnumByName<T extends Enum>(List<T> values, String name) {
  for (final T value in values) {
    if (value.name == name) {
      return value;
    }
  }
  return null;
}
