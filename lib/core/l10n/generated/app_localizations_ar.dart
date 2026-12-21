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

  @override
  String get calculatorTitle => 'حاسبة الفاتورة';

  @override
  String get energyBoth => 'كهرباء + غاز';

  @override
  String get sectionElectricity => 'الكهرباء';

  @override
  String get sectionGas => 'الغاز';

  @override
  String get tariffLabel => 'خيار التعريفة';

  @override
  String get tariff54M => '54M · تدريجية (منزلي)';

  @override
  String get tariff54NM => '54NM · تدريجية (غير منزلي)';

  @override
  String get tariff51M => '51M · حسب الأوقات: ذروة / ممتلئة / منخفضة (منزلي)';

  @override
  String get tariff51NM =>
      '51NM · حسب الأوقات: ذروة / ممتلئة / منخفضة (غير منزلي)';

  @override
  String get tariff52M => '52M · حسب الأوقات: ذروة / خارج الذروة (منزلي)';

  @override
  String get tariff52NM => '52NM · حسب الأوقات: ذروة / خارج الذروة (غير منزلي)';

  @override
  String get tariff53M => '53M · حسب الأوقات: نهار / ليل (منزلي)';

  @override
  String get tariff53NM => '53NM · حسب الأوقات: نهار / ليل (غير منزلي)';

  @override
  String get tariff23M => '23M · تدريجية (منزلي)';

  @override
  String get tariff23NM => '23NM · تدريجية (غير منزلي)';

  @override
  String get consumptionKwhLabel => 'الاستهلاك (ك.و.س)';

  @override
  String get consumptionHelper => 'إجمالي الفصل (3 أشهر)';

  @override
  String get pmdLabel => 'القدرة المشتركة (PMD)';

  @override
  String get pmdHelper => 'بالكيلوواط (kW) كما هو مذكور في الفاتورة أو العداد';

  @override
  String get slotTranche1 => 'الشريحة 1';

  @override
  String get slotTranche2 => 'الشريحة 2';

  @override
  String get slotTranche3 => 'الشريحة 3';

  @override
  String get slotTranche4 => 'الشريحة 4';

  @override
  String get slotPointe => 'الذروة (Pointe)';

  @override
  String get slotPleine => 'ممتلئة (Pleine)';

  @override
  String get slotCreux => 'منخفضة (Creux)';

  @override
  String get slotHorsPointe => 'خارج الذروة (Hors-Pointe)';

  @override
  String get slotJour => 'نهار (Jour)';

  @override
  String get slotNuit => 'ليل (Nuit)';

  @override
  String get gasInputModeVolume => 'الحجم (م³)';

  @override
  String get gasInputModeThermies => 'الطاقة (th)';

  @override
  String get gasInputModeMeter => 'قراءة العداد';

  @override
  String get gasVolumeLabel => 'حجم الغاز (م³)';

  @override
  String get gasThermiesLabel => 'الطاقة (th)';

  @override
  String get gasPreviousIndexLabel => 'القراءة السابقة (م³)';

  @override
  String get gasCurrentIndexLabel => 'القراءة الحالية (م³)';

  @override
  String get gasMeterHelper => 'الاستهلاك = القراءة الحالية − القراءة السابقة';

  @override
  String get gasPcsLabel => 'PCS (th/م³)';

  @override
  String get gasPcsHelper => 'القيمة الافتراضية 9,45 — المدى المسموح 8 إلى 12';

  @override
  String get sectionBillSettings => 'إعدادات الفاتورة';

  @override
  String get usageLabel => 'نوع الاستعمال';

  @override
  String get usageHousehold => 'منزلي';

  @override
  String get usageAgriculture => 'فلاحي';

  @override
  String get usageEconomic => 'مهني';

  @override
  String get locationLabel => 'الولاية';

  @override
  String get communeTypeLabel => 'نوع البلدية';

  @override
  String get communeChefLieu => 'مقرّ دائرة أو ولاية';

  @override
  String get communeOther => 'بلدية أخرى';

  @override
  String get communeHelper => 'بلديات المقرّ تدفع الضريبة على السكن الأعلى.';

  @override
  String get communeAlwaysChefLieu =>
      'جميع بلديات هذه الولاية تطبّق سعر المقرّ.';

  @override
  String get paymentLabel => 'طريقة الدفع';

  @override
  String get paymentCash => 'نقداً في الوكالة';

  @override
  String get paymentOther => 'شيك / تحويل / دفع إلكتروني';

  @override
  String get zoneSouthNote =>
      'ولاية جنوبية: الكهرباء تشملها مساعدة الدولة (65% للمنزليين والفلاحين، 25% للمهنيين).';

  @override
  String get zoneHighlandsNote =>
      'ولاية من الهضاب العليا: الكهرباء تشملها مساعدة الدولة بنسبة 10%.';

  @override
  String get calculateButton => 'احسب الفاتورة';

  @override
  String get errorRequired => 'مطلوب';

  @override
  String get errorInvalidNumber => 'أدخل رقماً صحيحاً';

  @override
  String get errorNegativeNumber => 'القيمة لا يمكن أن تكون سالبة';

  @override
  String get errorPcsRange => 'يجب أن يكون PCS بين 8 و12';

  @override
  String get errorIndexOrder =>
      'يجب أن تكون القراءة الحالية أكبر من أو تساوي القراءة السابقة';

  @override
  String get errorFixFields => 'يرجى تصحيح الحقول المحدّدة.';

  @override
  String get resultTitle => 'الفاتورة التقديرية';

  @override
  String get resultTotalDue => 'المجموع للدفع';

  @override
  String get resultPeriod => 'تقدير ربع سنوي · 3 أشهر (90 يوماً)';

  @override
  String resultPerMonth(String amount) {
    return 'حوالي $amount شهرياً';
  }

  @override
  String get resultConsumption => 'الاستهلاك';

  @override
  String get resultPrimeFixe => 'الرسم الثابت (prime fixe)';

  @override
  String get resultConsumptionHt => 'الاستهلاك بدون رسم';

  @override
  String get resultVat9 => 'الرسم على القيمة المضافة 9%';

  @override
  String get resultVat19 => 'الرسم على القيمة المضافة 19%';

  @override
  String get resultTotalHt => 'المجموع بدون رسم (HT)';

  @override
  String get resultTotalVat => 'الرسم على القيمة المضافة';

  @override
  String get resultTotalTtc => 'المجموع مع الرسم (TTC)';

  @override
  String resultSupport(String rate) {
    return 'مساعدة الدولة ($rate%)';
  }

  @override
  String get resultFixedDuty => 'الرسم الثابت للإذاعة/التلفزيون';

  @override
  String get resultHousingTax => 'الضريبة على السكن';

  @override
  String get resultNet => 'المبلغ الصافي';

  @override
  String get resultStampDuty => 'رسم الطابع';

  @override
  String get resultAverages => 'المعدلات والمؤشرات';

  @override
  String get resultDailyConsumption => 'متوسط الاستهلاك اليومي';

  @override
  String get resultDailyCost => 'متوسط تكلفة الطاقة اليومية';

  @override
  String get resultTransparency => 'مساهمة الشفافية (غير محتسبة)';

  @override
  String get resultMonthlyEstimate => 'التقدير الشهري';

  @override
  String get resultTariff => 'التعريفة';

  @override
  String get resultVolume => 'الحجم';

  @override
  String get resultPcs => 'PCS';

  @override
  String get resultNoConsumption => 'لا يوجد استهلاك — الرسوم الثابتة فقط.';

  @override
  String get currencyDa => 'دج';

  @override
  String get unitKwh => 'ك.و.س';

  @override
  String get unitTh => 'ث.ح';

  @override
  String get unitM3 => 'م³';

  @override
  String get unitKw => 'ك.و';

  @override
  String perDayKwh(String value) {
    return '$value ك.و.س/يوم';
  }

  @override
  String perDayTh(String value) {
    return '$value ث.ح/يوم';
  }

  @override
  String get historyTitle => 'السجل';

  @override
  String get historyRecent => 'آخر التقديرات';

  @override
  String get historyViewAll => 'عرض الكل';

  @override
  String get historyEmptyTitle => 'لا توجد تقديرات محفوظة بعد';

  @override
  String get historyEmptyBody => 'يُحفظ هنا على جهازك كل حساب تقوم به.';

  @override
  String get historyDelete => 'حذف';

  @override
  String get historyClearAll => 'حذف الكل';

  @override
  String get historyClearConfirmTitle => 'حذف السجل؟';

  @override
  String get historyClearConfirmBody =>
      'ستُحذف جميع التقديرات المحفوظة من هذا الجهاز.';

  @override
  String get historyCancel => 'إلغاء';

  @override
  String get historyClear => 'حذف';

  @override
  String get historyDeleted => 'تم حذف التقدير';

  @override
  String get chartsTitle => 'الرسوم البيانية';

  @override
  String get chartsSubtitle => 'المصاريف الشهرية ومزيج الطاقة';

  @override
  String get chartsMonthlyTitle => 'المصاريف الشهرية المقدّرة';

  @override
  String get chartsMonthlySubtitle => 'آخر 6 أشهر، الكهرباء والغاز';

  @override
  String get chartsMonthlyTotal => 'مجموع 6 أشهر';

  @override
  String get chartsMonthlyAverage => 'المتوسط الشهري';

  @override
  String get chartsEnergyMixTitle => 'توزيع مصاريف الطاقة';

  @override
  String get chartsEnergyMixSubtitle => 'حصة المصاريف المقدّرة حسب الطاقة';

  @override
  String get chartsTotal => 'الإجمالي';

  @override
  String get chartsNoRecent => 'لا توجد تقديرات في آخر 6 أشهر.';

  @override
  String get chartsEmptyTitle => 'لا توجد بيانات للرسم بعد';

  @override
  String get chartsEmptyBody => 'احسب فاتورة وستظهر هنا اتجاهات مصاريفك.';

  @override
  String get privacyOptions => 'خيارات الخصوصية';

  @override
  String get advertisement => 'إعلان';

  @override
  String get privacyPolicyTitle => 'سياسة الخصوصية';

  @override
  String privacyEffectiveDate(String date) {
    return 'تاريخ السريان: $date';
  }

  @override
  String get privacyIntro =>
      'ميزان تطبيق مجاني ومستقل لتقدير فواتير الاستهلاك. توضّح هذه السياسة المعلومات المخزّنة على جهازك وكيف تعمل الإعلانات في التطبيق. لا نملك حسابات ولا خوادم.';

  @override
  String get privacyIndependentBody =>
      'ميزان أداة تقدير مستقلة، وليست فاتورة رسمية، ولا ترتبط بأي جهة حكومية أو مزوّد خدمة ولا تحظى بتأييدها.';

  @override
  String get privacyLocalTitle => 'بيانات مخزّنة على جهازك';

  @override
  String get privacyLocalBody =>
      'تُخزَّن مدخلات الفواتير وتقديراتك المحفوظة (حتى 50) واختيارات اللغة والمظهر والخط على جهازك فقط، ولا تُرسل إلينا أبداً. يمكنك حذف أي تقدير أو مسح السجل كاملاً من داخل التطبيق، كما يؤدي حذف التطبيق إلى إزالة ما تبقّى من البيانات المحلية.';

  @override
  String get privacyAdsTitle => 'الإعلانات والموافقة';

  @override
  String get privacyAdsBody =>
      'التطبيق مجاني ومدعوم بإعلانات Google AdMob. قد يجمع Google Mobile Ads SDK تلقائياً ويشارك عنوان IP (لاستنتاج الموقع العام)، وتفاعلات التطبيق (مثل الفتح واللمس والمشاهدة)، ومعلومات التشخيص (سجلات الأعطال ووقت الإقلاع وبطء الاستجابة واستهلاك الطاقة)، ومعرّفات الجهاز أو الحساب (معرّف الإعلان في أندرويد ومعرّف مجموعة التطبيقات app set ID). تُستخدم هذه البيانات للإعلان والتحليلات ومنع الاحتيال وتُشفَّر أثناء النقل عبر TLS. حيثما يقتضي القانون، يطلب التطبيق الموافقة عبر منصة Google User Messaging Platform قبل طلب الإعلانات، ويظهر زر «خيارات الخصوصية» في الشاشة الرئيسية لتغيير اختيارك. لا تُطلب الإعلانات عند رفض الموافقة أو تعذّر الحصول على المعلومات المطلوبة.';

  @override
  String get privacyGoogleBody =>
      'يعالج Google البيانات التي يجمعها Mobile Ads SDK وفق سياسة الخصوصية الخاصة به: https://policies.google.com/privacy. ويمكنك إعادة تعيين معرّف الإعلان أو حذفه من إعدادات أندرويد في جهازك.';

  @override
  String get privacyNoCollectTitle => 'بيانات لا نجمعها';

  @override
  String get privacyNoCollectBody =>
      'لا يملك ميزان حسابات أو تسجيل دخول، ولا يطلب اسمك أو بريدك الإلكتروني أو رقم هاتفك أو جهات اتصالك أو صورك أو ملفاتك أو موقعك الدقيق. لا نبيع البيانات الشخصية ولا نضمّن أدوات تحليلات أو إبلاغ عن الأعطال من طرف ثالث عدا Google Mobile Ads SDK.';

  @override
  String get privacyChildrenTitle => 'خصوصية الأطفال';

  @override
  String get privacyChildrenBody =>
      'ميزان موجّه للجمهور العام وليس للأطفال دون 13 عاماً. لا نجمع عن قصد أي معلومات شخصية من الأطفال. إذا اعتقدت أن طفلاً قدّم معلومات، فتواصل معنا لمساعدتك في إزالتها.';

  @override
  String get privacyRetentionTitle => 'الاحتفاظ والحذف';

  @override
  String get privacyRetentionBody =>
      'يبقى السجل المحلي على جهازك حتى تحذفه أو تحذف التطبيق. يحتفظ Google بالبيانات التي يجمعها وفق سياساته. يمكنك استخدام زر «خيارات الخصوصية» عند توفره، أو إعادة تعيين معرّف الإعلان، أو فتح تذكرة لسؤالنا عن هذه السياسة.';

  @override
  String get privacyChangesTitle => 'تغييرات هذه السياسة';

  @override
  String get privacyChangesBody =>
      'قد نحدّث هذه السياسة عند تغيّر التطبيق أو المتطلبات القانونية. ستعرض النسخة المعدّلة تاريخ سريان جديداً داخل التطبيق وفي صفحة السياسة على الإنترنت.';

  @override
  String get privacyContactTitle => 'التواصل';

  @override
  String get privacyContactBody =>
      'لأي أسئلة أو طلبات أو مخاوف تتعلق بالخصوصية، افتح تذكرة على https://github.com/billelaggab/mizan/issues.';
}
