// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Mizan';

  @override
  String get appTagline => 'Intelligenter Rechnungsrechner';

  @override
  String get homeSectionServices => 'Rechner';

  @override
  String get serviceElectricity => 'Strom';

  @override
  String get serviceElectricityDescription =>
      'Schätzung nach Stufen- und Doppeltarifen';

  @override
  String get serviceGas => 'Gas';

  @override
  String get serviceGasDescription => 'Schätzung in Wärmeeinheit (th)';

  @override
  String get serviceWater => 'Wasser';

  @override
  String get serviceWaterDescription => 'Schätzung der Verbrauchsrechnung';

  @override
  String get serviceSalary => 'Gehalt & Budget';

  @override
  String get serviceSalaryDescription => 'Monatliche Ausgaben planen';

  @override
  String get comingSoon => 'Demnächst';

  @override
  String get themeLabel => 'Erscheinungsbild';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get languageLabel => 'Sprache';

  @override
  String get languageSystem => 'Systemsprache';

  @override
  String get fontLabel => 'Schriftart';

  @override
  String get disclaimerShort =>
      'Nur eine Schätzung — keine offizielle Rechnung.';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }
}
