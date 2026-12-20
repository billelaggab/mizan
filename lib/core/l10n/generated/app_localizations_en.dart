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
  String get languageLabel => 'Language';

  @override
  String get languageSystem => 'System default';

  @override
  String get disclaimerShort => 'Estimates only — not an official invoice.';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }
}
