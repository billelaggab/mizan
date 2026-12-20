// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'ميزان';

  @override
  String get appTagline => 'حاسبة الفواتير الذكية';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get languageSystem => 'حسب لغة النظام';

  @override
  String get disclaimerShort => 'تقدير فقط — ليست فاتورة رسمية.';

  @override
  String versionLabel(String version) {
    return 'الإصدار $version';
  }
}
