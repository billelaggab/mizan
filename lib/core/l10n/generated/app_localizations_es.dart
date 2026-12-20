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
  String get languageLabel => 'Idioma';

  @override
  String get languageSystem => 'Idioma del sistema';

  @override
  String get disclaimerShort =>
      'Solo una estimación — no es una factura oficial.';

  @override
  String versionLabel(String version) {
    return 'Versión $version';
  }
}
