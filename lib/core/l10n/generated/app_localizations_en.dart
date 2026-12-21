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

  @override
  String get calculatorTitle => 'Bill calculator';

  @override
  String get energyBoth => 'Electricity + Gas';

  @override
  String get sectionElectricity => 'Electricity';

  @override
  String get sectionGas => 'Gas';

  @override
  String get tariffLabel => 'Tariff option';

  @override
  String get tariff54M => '54M · Progressive (household)';

  @override
  String get tariff54NM => '54NM · Progressive (non-household)';

  @override
  String get tariff51M =>
      '51M · Time-of-use: peak / full / off-peak (household)';

  @override
  String get tariff51NM =>
      '51NM · Time-of-use: peak / full / off-peak (non-household)';

  @override
  String get tariff52M => '52M · Time-of-use: peak / off-peak (household)';

  @override
  String get tariff52NM =>
      '52NM · Time-of-use: peak / off-peak (non-household)';

  @override
  String get tariff53M => '53M · Time-of-use: day / night (household)';

  @override
  String get tariff53NM => '53NM · Time-of-use: day / night (non-household)';

  @override
  String get tariff23M => '23M · Progressive (household)';

  @override
  String get tariff23NM => '23NM · Progressive (non-household)';

  @override
  String get consumptionKwhLabel => 'Consumption (kWh)';

  @override
  String get consumptionHelper => 'Total for the quarter (3 months)';

  @override
  String get pmdLabel => 'Subscribed power (PMD)';

  @override
  String get pmdHelper => 'In kilowatts (kW), as shown on your bill or meter';

  @override
  String get slotTranche1 => 'Tranche 1';

  @override
  String get slotTranche2 => 'Tranche 2';

  @override
  String get slotTranche3 => 'Tranche 3';

  @override
  String get slotTranche4 => 'Tranche 4';

  @override
  String get slotPointe => 'Peak (Pointe)';

  @override
  String get slotPleine => 'Full (Pleine)';

  @override
  String get slotCreux => 'Off-peak (Creux)';

  @override
  String get slotHorsPointe => 'Off-peak (Hors-Pointe)';

  @override
  String get slotJour => 'Day (Jour)';

  @override
  String get slotNuit => 'Night (Nuit)';

  @override
  String get gasInputModeVolume => 'Volume (m³)';

  @override
  String get gasInputModeThermies => 'Energy (th)';

  @override
  String get gasInputModeMeter => 'Meter index';

  @override
  String get gasVolumeLabel => 'Gas volume (m³)';

  @override
  String get gasThermiesLabel => 'Energy (th)';

  @override
  String get gasPreviousIndexLabel => 'Previous index (m³)';

  @override
  String get gasCurrentIndexLabel => 'Current index (m³)';

  @override
  String get gasMeterHelper => 'Consumption = current index − previous index';

  @override
  String get gasPcsLabel => 'PCS (th/m³)';

  @override
  String get gasPcsHelper => 'Default 9.45 — allowed range 8 to 12';

  @override
  String get sectionBillSettings => 'Bill settings';

  @override
  String get usageLabel => 'Usage type';

  @override
  String get usageHousehold => 'Household';

  @override
  String get usageAgriculture => 'Agriculture';

  @override
  String get usageEconomic => 'Professional';

  @override
  String get locationLabel => 'Wilaya';

  @override
  String get communeTypeLabel => 'Commune type';

  @override
  String get communeChefLieu => 'Chef-lieu';

  @override
  String get communeOther => 'Other commune';

  @override
  String get communeHelper => 'Chef-lieu communes pay the higher housing tax.';

  @override
  String get communeAlwaysChefLieu =>
      'All communes of this wilaya use the chef-lieu rate.';

  @override
  String get paymentLabel => 'Payment method';

  @override
  String get paymentCash => 'Cash at agency';

  @override
  String get paymentOther => 'Cheque / transfer / online';

  @override
  String get zoneSouthNote =>
      'Southern wilaya: electricity gets state support (65% for households and agriculture, 25% for businesses).';

  @override
  String get zoneHighlandsNote =>
      'Hauts-Plateaux wilaya: electricity gets 10% state support.';

  @override
  String get calculateButton => 'Calculate bill';

  @override
  String get errorRequired => 'Required';

  @override
  String get errorInvalidNumber => 'Enter a valid number';

  @override
  String get errorNegativeNumber => 'Value cannot be negative';

  @override
  String get errorPcsRange => 'PCS must be between 8 and 12';

  @override
  String get errorIndexOrder =>
      'Current index must be greater than or equal to the previous index';

  @override
  String get errorFixFields => 'Please correct the highlighted fields.';

  @override
  String get resultTitle => 'Estimated bill';

  @override
  String get resultTotalDue => 'Total to pay';

  @override
  String get resultPeriod => 'Quarterly estimate · 3 months (90 days)';

  @override
  String resultPerMonth(String amount) {
    return 'About $amount per month';
  }

  @override
  String get resultConsumption => 'Consumption';

  @override
  String get resultPrimeFixe => 'Fixed fee (prime fixe)';

  @override
  String get resultConsumptionHt => 'Consumption excl. tax';

  @override
  String get resultVat9 => 'VAT 9%';

  @override
  String get resultVat19 => 'VAT 19%';

  @override
  String get resultTotalHt => 'Total excl. tax';

  @override
  String get resultTotalVat => 'VAT';

  @override
  String get resultTotalTtc => 'Total incl. tax';

  @override
  String resultSupport(String rate) {
    return 'State support ($rate%)';
  }

  @override
  String get resultFixedDuty => 'Radio/TV fixed duty';

  @override
  String get resultHousingTax => 'Housing tax';

  @override
  String get resultNet => 'Net amount';

  @override
  String get resultStampDuty => 'Stamp duty';

  @override
  String get resultAverages => 'Averages & indicators';

  @override
  String get resultDailyConsumption => 'Daily average consumption';

  @override
  String get resultDailyCost => 'Daily average energy cost';

  @override
  String get resultTransparency => 'Transparency contribution (not billed)';

  @override
  String get resultMonthlyEstimate => 'Monthly estimate';

  @override
  String get resultTariff => 'Tariff';

  @override
  String get resultVolume => 'Volume';

  @override
  String get resultPcs => 'PCS';

  @override
  String get resultNoConsumption => 'No consumption — fixed charges only.';

  @override
  String get currencyDa => 'DA';

  @override
  String get unitKwh => 'kWh';

  @override
  String get unitTh => 'th';

  @override
  String get unitM3 => 'm³';

  @override
  String get unitKw => 'kW';

  @override
  String perDayKwh(String value) {
    return '$value kWh/day';
  }

  @override
  String perDayTh(String value) {
    return '$value th/day';
  }

  @override
  String get historyTitle => 'History';

  @override
  String get historyRecent => 'Recent estimates';

  @override
  String get historyViewAll => 'View all';

  @override
  String get historyEmptyTitle => 'No saved estimates yet';

  @override
  String get historyEmptyBody =>
      'Every bill you calculate is saved here on your device.';

  @override
  String get historyDelete => 'Delete';

  @override
  String get historyClearAll => 'Clear all';

  @override
  String get historyClearConfirmTitle => 'Clear history?';

  @override
  String get historyClearConfirmBody =>
      'All saved estimates will be removed from this device.';

  @override
  String get historyCancel => 'Cancel';

  @override
  String get historyClear => 'Clear';

  @override
  String get historyDeleted => 'Estimate deleted';

  @override
  String get chartsTitle => 'Charts';

  @override
  String get chartsSubtitle => 'Monthly spending and energy mix';

  @override
  String get chartsMonthlyTitle => 'Monthly estimated spending';

  @override
  String get chartsMonthlySubtitle => 'Last 6 months, electricity and gas';

  @override
  String get chartsMonthlyTotal => '6-month total';

  @override
  String get chartsMonthlyAverage => 'Monthly average';

  @override
  String get chartsEnergyMixTitle => 'Energy spending mix';

  @override
  String get chartsEnergyMixSubtitle => 'Share of estimated spending by energy';

  @override
  String get chartsTotal => 'Total';

  @override
  String get chartsNoRecent => 'No estimates in the last 6 months.';

  @override
  String get chartsEmptyTitle => 'No data to chart yet';

  @override
  String get chartsEmptyBody =>
      'Calculate a bill and your spending trends will appear here.';

  @override
  String get privacyOptions => 'Privacy options';

  @override
  String get advertisement => 'Advertisement';

  @override
  String get privacyPolicyTitle => 'Privacy policy';

  @override
  String privacyEffectiveDate(String date) {
    return 'Effective date: $date';
  }

  @override
  String get privacyIntro =>
      'Mizan is a free, independent utility bill estimator. This policy explains what information is stored on your device and how advertising works in the app. We do not operate accounts or servers.';

  @override
  String get privacyIndependentBody =>
      'Mizan is an independent estimation tool. It is not an official invoice and is not affiliated with, endorsed by, or connected to any government body or utility provider.';

  @override
  String get privacyLocalTitle => 'Data stored on your device';

  @override
  String get privacyLocalBody =>
      'Your bill inputs, saved estimates (up to 50), language, theme and font choices are stored only on your device. They are never uploaded to us. You can delete individual estimates or clear the whole history inside the app, and uninstalling the app removes the remaining local data.';

  @override
  String get privacyAdsTitle => 'Advertising and consent';

  @override
  String get privacyAdsBody =>
      'The app is free and supported by Google AdMob. The Google Mobile Ads SDK may automatically collect and share an IP address (used to estimate general location), app interactions (such as launches, taps and views), diagnostic information (crash logs, launch time, hang rate, energy use) and device or account identifiers (Android advertising ID and app set ID). This data is used for advertising, analytics and fraud prevention and is encrypted in transit with TLS. Where required by law, the app asks for consent through Google\'s User Messaging Platform before requesting ads; a Privacy options button appears on the home screen when you can change your choice. Ads are not requested when consent is denied or required information is unavailable.';

  @override
  String get privacyGoogleBody =>
      'Google processes data collected by the Mobile Ads SDK under its own privacy policy: https://policies.google.com/privacy. You can reset or delete your advertising ID in your device\'s Android settings.';

  @override
  String get privacyNoCollectTitle => 'Data we do not collect';

  @override
  String get privacyNoCollectBody =>
      'Mizan has no account or sign-in and does not ask for your name, email address, phone number, contacts, photos, files or precise location. We do not sell personal data and do not include third-party analytics or crash-reporting tools beyond the Google Mobile Ads SDK.';

  @override
  String get privacyChildrenTitle => 'Children\'s privacy';

  @override
  String get privacyChildrenBody =>
      'Mizan is intended for a general audience and is not directed to children under 13. We do not knowingly collect personal information from children. If you believe a child has provided information, please contact us so we can help remove it.';

  @override
  String get privacyRetentionTitle => 'Retention and deletion';

  @override
  String get privacyRetentionBody =>
      'Local history stays on your device until you delete it or uninstall the app. Data collected by Google is retained according to Google\'s policies. You can use the Privacy options button when available, reset your advertising ID, or open an issue to ask us anything about this policy.';

  @override
  String get privacyChangesTitle => 'Changes to this policy';

  @override
  String get privacyChangesBody =>
      'We may update this policy when the app or legal requirements change. The revised version will show a new effective date both in the app and at the online policy page.';

  @override
  String get privacyContactTitle => 'Contact';

  @override
  String get privacyContactBody =>
      'Questions, requests or concerns about privacy? Open an issue at https://github.com/billelaggab/mizan/issues.';
}
