import '../../../core/l10n/generated/app_localizations.dart';
import '../domain/bill_input.dart';
import '../domain/tariffs.dart';

/// Localized names for billing enums.
extension CalculatorLabels on AppLocalizations {
  /// Label of an electricity tariff option (for example `54M · …`).
  String electricityTariff(ElectricityTariff tariff) => switch (tariff) {
    ElectricityTariff.progressive54M => tariff54M,
    ElectricityTariff.progressive54NM => tariff54NM,
    ElectricityTariff.timeOfUse51M => tariff51M,
    ElectricityTariff.timeOfUse51NM => tariff51NM,
    ElectricityTariff.timeOfUse52M => tariff52M,
    ElectricityTariff.timeOfUse52NM => tariff52NM,
    ElectricityTariff.timeOfUse53M => tariff53M,
    ElectricityTariff.timeOfUse53NM => tariff53NM,
  };

  /// Label of a gas tariff option (`23M` / `23NM`).
  String gasTariff(GasTariff tariff) => switch (tariff) {
    GasTariff.progressive23M => tariff23M,
    GasTariff.progressive23NM => tariff23NM,
  };

  /// Name of a bracket or time-of-use slot.
  String chargeSlot(ChargeSlot slot) => switch (slot) {
    ChargeSlot.tranche1 => slotTranche1,
    ChargeSlot.tranche2 => slotTranche2,
    ChargeSlot.tranche3 => slotTranche3,
    ChargeSlot.tranche4 => slotTranche4,
    ChargeSlot.pointe => slotPointe,
    ChargeSlot.pleine => slotPleine,
    ChargeSlot.creux => slotCreux,
    ChargeSlot.horsPointe => slotHorsPointe,
    ChargeSlot.jour => slotJour,
    ChargeSlot.nuit => slotNuit,
  };

  /// Name of a usage category.
  String usageCategory(UsageCategory usage) => switch (usage) {
    UsageCategory.household => usageHousehold,
    UsageCategory.agriculture => usageAgriculture,
    UsageCategory.economic => usageEconomic,
  };

  /// Name of a payment channel.
  String paymentChannel(PaymentChannel payment) => switch (payment) {
    PaymentChannel.cash => paymentCash,
    PaymentChannel.other => paymentOther,
  };
}
