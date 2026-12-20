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
  String get languageLabel => 'Sprache';

  @override
  String get languageSystem => 'Systemsprache';

  @override
  String get disclaimerShort =>
      'Nur eine Schätzung — keine offizielle Rechnung.';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }
}
