// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Mizan';

  @override
  String get appTagline => 'Smart utility bill calculator';

  @override
  String get homeSectionServices => 'Calculators';

  @override
  String get serviceElectricity => 'Electricity';

  @override
  String get serviceElectricityDescription =>
      'Progressive and dual-tariff estimates';

  @override
  String get serviceGas => 'Gas';

  @override
  String get serviceGasDescription => 'Estimates in thermal units (th)';

  @override
  String get serviceWater => 'Water';

  @override
  String get serviceWaterDescription => 'Consumption bill estimates';

  @override
  String get serviceSalary => 'Salary & budget';

  @override
  String get serviceSalaryDescription => 'Plan your monthly expenses';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get themeLabel => 'Appearance';

  @override
  String get themeSystem => 'System default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageLabel => 'Language';

  @override
  String get languageSystem => 'System default';

  @override
  String get fontLabel => 'Font';

  @override
  String get disclaimerShort => 'Estimates only — not an official invoice.';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }
}
