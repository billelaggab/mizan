// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Mizan';

  @override
  String get appTagline => 'Calculadora inteligente de facturas';

  @override
  String get homeSectionServices => 'Calculadoras';

  @override
  String get serviceElectricity => 'Electricidad';

  @override
  String get serviceElectricityDescription =>
      'Estimación por tramos y tarifas dobles';

  @override
  String get serviceGas => 'Gas';

  @override
  String get serviceGasDescription => 'Estimación en unidad térmica (th)';

  @override
  String get serviceWater => 'Agua';

  @override
  String get serviceWaterDescription => 'Estimación de la factura de consumo';

  @override
  String get serviceSalary => 'Salario y presupuesto';

  @override
  String get serviceSalaryDescription => 'Planifica tus gastos mensuales';

  @override
  String get comingSoon => 'Próximamente';

  @override
  String get themeLabel => 'Apariencia';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get languageLabel => 'Idioma';

  @override
  String get languageSystem => 'Idioma del sistema';

  @override
  String get fontLabel => 'Fuente';

  @override
  String get disclaimerShort =>
      'Solo una estimación — no es una factura oficial.';

  @override
  String versionLabel(String version) {
    return 'Versión $version';
  }
}
