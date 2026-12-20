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
  String get languageLabel => 'Langue';

  @override
  String get languageSystem => 'Langue du système';

  @override
  String get disclaimerShort =>
      'Estimation uniquement — pas une facture officielle.';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }
}
