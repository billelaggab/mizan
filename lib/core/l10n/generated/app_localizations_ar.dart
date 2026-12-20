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
  String get homeSectionServices => 'الحاسبات';

  @override
  String get serviceElectricity => 'الكهرباء';

  @override
  String get serviceElectricityDescription =>
      'تقدير بالتعريفة التدريجية والمزدوجة';

  @override
  String get serviceGas => 'الغاز';

  @override
  String get serviceGasDescription => 'تقدير بالوحدة الحرارية (th)';

  @override
  String get serviceWater => 'المياه';

  @override
  String get serviceWaterDescription => 'تقدير فاتورة الاستهلاك';

  @override
  String get serviceSalary => 'الراتب والميزانية';

  @override
  String get serviceSalaryDescription => 'خطّط لمصاريفك الشهرية';

  @override
  String get comingSoon => 'قريباً';

  @override
  String get themeLabel => 'المظهر';

  @override
  String get themeSystem => 'حسب النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get languageSystem => 'حسب لغة النظام';

  @override
  String get fontLabel => 'الخط';

  @override
  String get disclaimerShort => 'تقدير فقط — ليست فاتورة رسمية.';

  @override
  String versionLabel(String version) {
    return 'الإصدار $version';
  }
}
