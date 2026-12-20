// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Mizan';

  @override
  String get appTagline => 'Calculateur intelligent de factures';

  @override
  String get homeSectionServices => 'Calculateurs';

  @override
  String get serviceElectricity => 'Électricité';

  @override
  String get serviceElectricityDescription =>
      'Estimation par tranches et tarifs doubles';

  @override
  String get serviceGas => 'Gaz';

  @override
  String get serviceGasDescription => 'Estimation en unité thermique (th)';

  @override
  String get serviceWater => 'Eau';

  @override
  String get serviceWaterDescription =>
      'Estimation de la facture de consommation';

  @override
  String get serviceSalary => 'Salaire et budget';

  @override
  String get serviceSalaryDescription => 'Planifiez vos dépenses mensuelles';

  @override
  String get comingSoon => 'Bientôt';

  @override
  String get themeLabel => 'Apparence';

  @override
  String get themeSystem => 'Système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get languageLabel => 'Langue';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get fontLabel => 'Police';

  @override
  String get disclaimerShort =>
      'Estimation uniquement — pas une facture officielle.';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }
}
