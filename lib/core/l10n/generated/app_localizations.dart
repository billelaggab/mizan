import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
  ];

  /// Application brand name. Never translated.
  ///
  /// In en, this message translates to:
  /// **'Mizan'**
  String get appName;

  /// Short marketing tagline shown on the home screen.
  ///
  /// In en, this message translates to:
  /// **'Smart utility bill calculator'**
  String get appTagline;

  /// Section title above the calculator cards.
  ///
  /// In en, this message translates to:
  /// **'Calculators'**
  String get homeSectionServices;

  /// Title of the electricity calculator card.
  ///
  /// In en, this message translates to:
  /// **'Electricity'**
  String get serviceElectricity;

  /// Subtitle of the electricity calculator card.
  ///
  /// In en, this message translates to:
  /// **'Progressive and dual-tariff estimates'**
  String get serviceElectricityDescription;

  /// Title of the gas calculator card.
  ///
  /// In en, this message translates to:
  /// **'Gas'**
  String get serviceGas;

  /// Subtitle of the gas calculator card.
  ///
  /// In en, this message translates to:
  /// **'Estimates in thermal units (th)'**
  String get serviceGasDescription;

  /// Title of the water calculator card.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get serviceWater;

  /// Subtitle of the water calculator card.
  ///
  /// In en, this message translates to:
  /// **'Consumption bill estimates'**
  String get serviceWaterDescription;

  /// Title of the salary and budget card.
  ///
  /// In en, this message translates to:
  /// **'Salary & budget'**
  String get serviceSalary;

  /// Subtitle of the salary and budget card.
  ///
  /// In en, this message translates to:
  /// **'Plan your monthly expenses'**
  String get serviceSalaryDescription;

  /// Badge shown on features that are not available yet.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// Label and tooltip for the theme switcher.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeLabel;

  /// Theme option that follows the device setting.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get themeSystem;

  /// Light theme option.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// Dark theme option.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// Label and tooltip for the language switcher.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// Language option that follows the device language.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystem;

  /// Label and tooltip for the app font picker.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get fontLabel;

  /// Short legal disclaimer shown on the home screen and results.
  ///
  /// In en, this message translates to:
  /// **'Estimates only — not an official invoice.'**
  String get disclaimerShort;

  /// App version label shown in the footer.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionLabel(String version);

  /// App bar title of the calculator input screen.
  ///
  /// In en, this message translates to:
  /// **'Bill calculator'**
  String get calculatorTitle;

  /// Energy selector option to estimate electricity and gas together.
  ///
  /// In en, this message translates to:
  /// **'Electricity + Gas'**
  String get energyBoth;

  /// Title of the electricity input section.
  ///
  /// In en, this message translates to:
  /// **'Electricity'**
  String get sectionElectricity;

  /// Title of the gas input section.
  ///
  /// In en, this message translates to:
  /// **'Gas'**
  String get sectionGas;

  /// Label of the tariff dropdown.
  ///
  /// In en, this message translates to:
  /// **'Tariff option'**
  String get tariffLabel;

  /// Electricity tariff 54M.
  ///
  /// In en, this message translates to:
  /// **'54M · Progressive (household)'**
  String get tariff54M;

  /// Electricity tariff 54NM.
  ///
  /// In en, this message translates to:
  /// **'54NM · Progressive (non-household)'**
  String get tariff54NM;

  /// Electricity tariff 51M.
  ///
  /// In en, this message translates to:
  /// **'51M · Time-of-use: peak / full / off-peak (household)'**
  String get tariff51M;

  /// Electricity tariff 51NM.
  ///
  /// In en, this message translates to:
  /// **'51NM · Time-of-use: peak / full / off-peak (non-household)'**
  String get tariff51NM;

  /// Electricity tariff 52M.
  ///
  /// In en, this message translates to:
  /// **'52M · Time-of-use: peak / off-peak (household)'**
  String get tariff52M;

  /// Electricity tariff 52NM.
  ///
  /// In en, this message translates to:
  /// **'52NM · Time-of-use: peak / off-peak (non-household)'**
  String get tariff52NM;

  /// Electricity tariff 53M.
  ///
  /// In en, this message translates to:
  /// **'53M · Time-of-use: day / night (household)'**
  String get tariff53M;

  /// Electricity tariff 53NM.
  ///
  /// In en, this message translates to:
  /// **'53NM · Time-of-use: day / night (non-household)'**
  String get tariff53NM;

  /// Gas tariff 23M.
  ///
  /// In en, this message translates to:
  /// **'23M · Progressive (household)'**
  String get tariff23M;

  /// Gas tariff 23NM.
  ///
  /// In en, this message translates to:
  /// **'23NM · Progressive (non-household)'**
  String get tariff23NM;

  /// Label of the single electricity consumption field.
  ///
  /// In en, this message translates to:
  /// **'Consumption (kWh)'**
  String get consumptionKwhLabel;

  /// Helper text under the electricity consumption field.
  ///
  /// In en, this message translates to:
  /// **'Total for the quarter (3 months)'**
  String get consumptionHelper;

  /// Label of the subscribed power dropdown.
  ///
  /// In en, this message translates to:
  /// **'Subscribed power (PMD)'**
  String get pmdLabel;

  /// Helper text under the subscribed power dropdown.
  ///
  /// In en, this message translates to:
  /// **'In kilowatts (kW), as shown on your bill or meter'**
  String get pmdHelper;

  /// Name of the first progressive bracket.
  ///
  /// In en, this message translates to:
  /// **'Tranche 1'**
  String get slotTranche1;

  /// Name of the second progressive bracket.
  ///
  /// In en, this message translates to:
  /// **'Tranche 2'**
  String get slotTranche2;

  /// Name of the third progressive bracket.
  ///
  /// In en, this message translates to:
  /// **'Tranche 3'**
  String get slotTranche3;

  /// Name of the fourth progressive bracket.
  ///
  /// In en, this message translates to:
  /// **'Tranche 4'**
  String get slotTranche4;

  /// Name of the time-of-use peak slot.
  ///
  /// In en, this message translates to:
  /// **'Peak (Pointe)'**
  String get slotPointe;

  /// Name of the time-of-use full slot.
  ///
  /// In en, this message translates to:
  /// **'Full (Pleine)'**
  String get slotPleine;

  /// Name of the time-of-use off-peak slot.
  ///
  /// In en, this message translates to:
  /// **'Off-peak (Creux)'**
  String get slotCreux;

  /// Name of the time-of-use outside-peak slot.
  ///
  /// In en, this message translates to:
  /// **'Off-peak (Hors-Pointe)'**
  String get slotHorsPointe;

  /// Name of the time-of-use day slot.
  ///
  /// In en, this message translates to:
  /// **'Day (Jour)'**
  String get slotJour;

  /// Name of the time-of-use night slot.
  ///
  /// In en, this message translates to:
  /// **'Night (Nuit)'**
  String get slotNuit;

  /// Gas input option: consumption given as a volume in m³.
  ///
  /// In en, this message translates to:
  /// **'Volume (m³)'**
  String get gasInputModeVolume;

  /// Gas input option: consumption given directly in thermies.
  ///
  /// In en, this message translates to:
  /// **'Energy (th)'**
  String get gasInputModeThermies;

  /// Gas input option: consumption from two meter readings.
  ///
  /// In en, this message translates to:
  /// **'Meter index'**
  String get gasInputModeMeter;

  /// Label of the gas volume field.
  ///
  /// In en, this message translates to:
  /// **'Gas volume (m³)'**
  String get gasVolumeLabel;

  /// Label of the gas thermies field.
  ///
  /// In en, this message translates to:
  /// **'Energy (th)'**
  String get gasThermiesLabel;

  /// Label of the previous gas meter index field.
  ///
  /// In en, this message translates to:
  /// **'Previous index (m³)'**
  String get gasPreviousIndexLabel;

  /// Label of the current gas meter index field.
  ///
  /// In en, this message translates to:
  /// **'Current index (m³)'**
  String get gasCurrentIndexLabel;

  /// Helper text under the gas meter index fields.
  ///
  /// In en, this message translates to:
  /// **'Consumption = current index − previous index'**
  String get gasMeterHelper;

  /// Label of the gas PCS (calorific value) field.
  ///
  /// In en, this message translates to:
  /// **'PCS (th/m³)'**
  String get gasPcsLabel;

  /// Helper text under the gas PCS field.
  ///
  /// In en, this message translates to:
  /// **'Default 9.45 — allowed range 8 to 12'**
  String get gasPcsHelper;

  /// Title of the shared bill settings section.
  ///
  /// In en, this message translates to:
  /// **'Bill settings'**
  String get sectionBillSettings;

  /// Label of the usage type selector.
  ///
  /// In en, this message translates to:
  /// **'Usage type'**
  String get usageLabel;

  /// Household (ménage) usage option.
  ///
  /// In en, this message translates to:
  /// **'Household'**
  String get usageHousehold;

  /// Agricultural usage option.
  ///
  /// In en, this message translates to:
  /// **'Agriculture'**
  String get usageAgriculture;

  /// Professional / commercial usage option.
  ///
  /// In en, this message translates to:
  /// **'Professional'**
  String get usageEconomic;

  /// Label of the wilaya dropdown.
  ///
  /// In en, this message translates to:
  /// **'Wilaya'**
  String get locationLabel;

  /// Label of the commune type selector.
  ///
  /// In en, this message translates to:
  /// **'Commune type'**
  String get communeTypeLabel;

  /// Commune type option: chef-lieu de wilaya or de daïra.
  ///
  /// In en, this message translates to:
  /// **'Chef-lieu'**
  String get communeChefLieu;

  /// Commune type option: any other commune.
  ///
  /// In en, this message translates to:
  /// **'Other commune'**
  String get communeOther;

  /// Helper text under the commune type selector.
  ///
  /// In en, this message translates to:
  /// **'Chef-lieu communes pay the higher housing tax.'**
  String get communeHelper;

  /// Shown when the selected wilaya has only chef-lieu communes.
  ///
  /// In en, this message translates to:
  /// **'All communes of this wilaya use the chef-lieu rate.'**
  String get communeAlwaysChefLieu;

  /// Label of the payment method selector.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get paymentLabel;

  /// Payment option: cash paid at an agency (stamp duty applies).
  ///
  /// In en, this message translates to:
  /// **'Cash at agency'**
  String get paymentCash;

  /// Payment option: any non-cash channel (no stamp duty).
  ///
  /// In en, this message translates to:
  /// **'Cheque / transfer / online'**
  String get paymentOther;

  /// Notice shown when the selected wilaya is in the south.
  ///
  /// In en, this message translates to:
  /// **'Southern wilaya: electricity gets state support (65% for households and agriculture, 25% for businesses).'**
  String get zoneSouthNote;

  /// Notice shown when the selected wilaya is in the Hauts-Plateaux.
  ///
  /// In en, this message translates to:
  /// **'Hauts-Plateaux wilaya: electricity gets 10% state support.'**
  String get zoneHighlandsNote;

  /// Label of the main calculate button.
  ///
  /// In en, this message translates to:
  /// **'Calculate bill'**
  String get calculateButton;

  /// Validation error for an empty field.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get errorRequired;

  /// Validation error for a non-numeric value.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get errorInvalidNumber;

  /// Validation error for a negative number.
  ///
  /// In en, this message translates to:
  /// **'Value cannot be negative'**
  String get errorNegativeNumber;

  /// Validation error for the gas PCS out of range.
  ///
  /// In en, this message translates to:
  /// **'PCS must be between 8 and 12'**
  String get errorPcsRange;

  /// Validation error when the gas current index is below the previous one.
  ///
  /// In en, this message translates to:
  /// **'Current index must be greater than or equal to the previous index'**
  String get errorIndexOrder;

  /// Snack bar shown when the form fails validation.
  ///
  /// In en, this message translates to:
  /// **'Please correct the highlighted fields.'**
  String get errorFixFields;

  /// App bar title of the results screen.
  ///
  /// In en, this message translates to:
  /// **'Estimated bill'**
  String get resultTitle;

  /// Label of the main total amount on the results screen.
  ///
  /// In en, this message translates to:
  /// **'Total to pay'**
  String get resultTotalDue;

  /// Period covered by the estimate.
  ///
  /// In en, this message translates to:
  /// **'Quarterly estimate · 3 months (90 days)'**
  String get resultPeriod;

  /// Monthly equivalent shown under the total.
  ///
  /// In en, this message translates to:
  /// **'About {amount} per month'**
  String resultPerMonth(String amount);

  /// Label of the energy consumption summary.
  ///
  /// In en, this message translates to:
  /// **'Consumption'**
  String get resultConsumption;

  /// Label of the fixed fee (prime fixe) row.
  ///
  /// In en, this message translates to:
  /// **'Fixed fee (prime fixe)'**
  String get resultPrimeFixe;

  /// Label of the consumption amount excluding tax.
  ///
  /// In en, this message translates to:
  /// **'Consumption excl. tax'**
  String get resultConsumptionHt;

  /// Label of the reduced 9% VAT row.
  ///
  /// In en, this message translates to:
  /// **'VAT 9%'**
  String get resultVat9;

  /// Label of the standard 19% VAT row.
  ///
  /// In en, this message translates to:
  /// **'VAT 19%'**
  String get resultVat19;

  /// Label of the total excluding tax row.
  ///
  /// In en, this message translates to:
  /// **'Total excl. tax'**
  String get resultTotalHt;

  /// Label of the total VAT row.
  ///
  /// In en, this message translates to:
  /// **'VAT'**
  String get resultTotalVat;

  /// Label of the total including tax row.
  ///
  /// In en, this message translates to:
  /// **'Total incl. tax'**
  String get resultTotalTtc;

  /// Label of the state support deduction row.
  ///
  /// In en, this message translates to:
  /// **'State support ({rate}%)'**
  String resultSupport(String rate);

  /// Label of the fixed radio/TV duty row.
  ///
  /// In en, this message translates to:
  /// **'Radio/TV fixed duty'**
  String get resultFixedDuty;

  /// Label of the housing tax row.
  ///
  /// In en, this message translates to:
  /// **'Housing tax'**
  String get resultHousingTax;

  /// Label of the net amount row.
  ///
  /// In en, this message translates to:
  /// **'Net amount'**
  String get resultNet;

  /// Label of the stamp duty row.
  ///
  /// In en, this message translates to:
  /// **'Stamp duty'**
  String get resultStampDuty;

  /// Title of the averages and indicators card.
  ///
  /// In en, this message translates to:
  /// **'Averages & indicators'**
  String get resultAverages;

  /// Label of the daily average consumption row.
  ///
  /// In en, this message translates to:
  /// **'Daily average consumption'**
  String get resultDailyConsumption;

  /// Label of the daily average energy cost row.
  ///
  /// In en, this message translates to:
  /// **'Daily average energy cost'**
  String get resultDailyCost;

  /// Label of the display-only transparency contribution row.
  ///
  /// In en, this message translates to:
  /// **'Transparency contribution (not billed)'**
  String get resultTransparency;

  /// Label of the monthly estimate row.
  ///
  /// In en, this message translates to:
  /// **'Monthly estimate'**
  String get resultMonthlyEstimate;

  /// Label of the tariff code shown in the energy card.
  ///
  /// In en, this message translates to:
  /// **'Tariff'**
  String get resultTariff;

  /// Label of the gas volume shown in the energy card.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get resultVolume;

  /// Label of the gas PCS shown in the energy card.
  ///
  /// In en, this message translates to:
  /// **'PCS'**
  String get resultPcs;

  /// Shown in an energy card when the consumption is zero.
  ///
  /// In en, this message translates to:
  /// **'No consumption — fixed charges only.'**
  String get resultNoConsumption;

  /// Algerian dinar currency label.
  ///
  /// In en, this message translates to:
  /// **'DA'**
  String get currencyDa;

  /// Kilowatt-hour unit.
  ///
  /// In en, this message translates to:
  /// **'kWh'**
  String get unitKwh;

  /// Thermie unit used for gas.
  ///
  /// In en, this message translates to:
  /// **'th'**
  String get unitTh;

  /// Cubic metre unit.
  ///
  /// In en, this message translates to:
  /// **'m³'**
  String get unitM3;

  /// Kilowatt unit.
  ///
  /// In en, this message translates to:
  /// **'kW'**
  String get unitKw;

  /// Daily electricity consumption value with unit.
  ///
  /// In en, this message translates to:
  /// **'{value} kWh/day'**
  String perDayKwh(String value);

  /// Daily gas consumption value with unit.
  ///
  /// In en, this message translates to:
  /// **'{value} th/day'**
  String perDayTh(String value);

  /// Title of the saved estimates history screen.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// Section title above the recent estimates on the home screen.
  ///
  /// In en, this message translates to:
  /// **'Recent estimates'**
  String get historyRecent;

  /// Button opening the full estimate history.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get historyViewAll;

  /// Heading shown when the bill history is empty.
  ///
  /// In en, this message translates to:
  /// **'No saved estimates yet'**
  String get historyEmptyTitle;

  /// Body text shown when the bill history is empty.
  ///
  /// In en, this message translates to:
  /// **'Every bill you calculate is saved here on your device.'**
  String get historyEmptyBody;

  /// Tooltip and label for deleting one saved estimate.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get historyDelete;

  /// Action that clears the whole saved history.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get historyClearAll;

  /// Title of the confirmation dialog before clearing the history.
  ///
  /// In en, this message translates to:
  /// **'Clear history?'**
  String get historyClearConfirmTitle;

  /// Body of the confirmation dialog before clearing the history.
  ///
  /// In en, this message translates to:
  /// **'All saved estimates will be removed from this device.'**
  String get historyClearConfirmBody;

  /// Button that dismisses the clear-history dialog.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get historyCancel;

  /// Button that confirms clearing the history.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get historyClear;

  /// Snackbar message shown after deleting a saved estimate.
  ///
  /// In en, this message translates to:
  /// **'Estimate deleted'**
  String get historyDeleted;

  /// Title of the charts screen and the card opening it.
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get chartsTitle;

  /// Subtitle of the card opening the charts screen.
  ///
  /// In en, this message translates to:
  /// **'Monthly spending and energy mix'**
  String get chartsSubtitle;

  /// Title of the monthly spending bar chart.
  ///
  /// In en, this message translates to:
  /// **'Monthly estimated spending'**
  String get chartsMonthlyTitle;

  /// Subtitle of the monthly spending bar chart.
  ///
  /// In en, this message translates to:
  /// **'Last 6 months, electricity and gas'**
  String get chartsMonthlySubtitle;

  /// Label of the total over the charted period.
  ///
  /// In en, this message translates to:
  /// **'6-month total'**
  String get chartsMonthlyTotal;

  /// Label of the monthly average spending.
  ///
  /// In en, this message translates to:
  /// **'Monthly average'**
  String get chartsMonthlyAverage;

  /// Title of the energy spending mix donut chart.
  ///
  /// In en, this message translates to:
  /// **'Energy spending mix'**
  String get chartsEnergyMixTitle;

  /// Subtitle of the energy spending mix donut chart.
  ///
  /// In en, this message translates to:
  /// **'Share of estimated spending by energy'**
  String get chartsEnergyMixSubtitle;

  /// Short total label shown in the donut chart centre.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get chartsTotal;

  /// Shown in the monthly chart when the recent months are empty.
  ///
  /// In en, this message translates to:
  /// **'No estimates in the last 6 months.'**
  String get chartsNoRecent;

  /// Heading shown on the charts screen before any estimate exists.
  ///
  /// In en, this message translates to:
  /// **'No data to chart yet'**
  String get chartsEmptyTitle;

  /// Body text shown on the charts screen before any estimate exists.
  ///
  /// In en, this message translates to:
  /// **'Calculate a bill and your spending trends will appear here.'**
  String get chartsEmptyBody;

  /// Button opening the consent privacy options form when required by UMP.
  ///
  /// In en, this message translates to:
  /// **'Privacy options'**
  String get privacyOptions;

  /// Accessibility label marking an ad slot as advertising.
  ///
  /// In en, this message translates to:
  /// **'Advertisement'**
  String get advertisement;

  /// Title of the in-app privacy policy screen and label of the footer button that opens it.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicyTitle;

  /// Shows the effective date of the privacy policy.
  ///
  /// In en, this message translates to:
  /// **'Effective date: {date}'**
  String privacyEffectiveDate(String date);

  /// Opening paragraph of the privacy policy.
  ///
  /// In en, this message translates to:
  /// **'Mizan is a free, independent utility bill estimator. This policy explains what information is stored on your device and how advertising works in the app. We do not operate accounts or servers.'**
  String get privacyIntro;

  /// Independence disclaimer shown inside the privacy policy.
  ///
  /// In en, this message translates to:
  /// **'Mizan is an independent estimation tool. It is not an official invoice and is not affiliated with, endorsed by, or connected to any government body or utility provider.'**
  String get privacyIndependentBody;

  /// Heading for the section about data stored on the device.
  ///
  /// In en, this message translates to:
  /// **'Data stored on your device'**
  String get privacyLocalTitle;

  /// Explains that bill history and settings stay on the device.
  ///
  /// In en, this message translates to:
  /// **'Your bill inputs, saved estimates (up to 50), language, theme and font choices are stored only on your device. They are never uploaded to us. You can delete individual estimates or clear the whole history inside the app, and uninstalling the app removes the remaining local data.'**
  String get privacyLocalBody;

  /// Heading for the advertising and consent section.
  ///
  /// In en, this message translates to:
  /// **'Advertising and consent'**
  String get privacyAdsTitle;

  /// Describes data collected by the Google Mobile Ads SDK and the UMP consent flow.
  ///
  /// In en, this message translates to:
  /// **'The app is free and supported by Google AdMob. The Google Mobile Ads SDK may automatically collect and share an IP address (used to estimate general location), app interactions (such as launches, taps and views), diagnostic information (crash logs, launch time, hang rate, energy use) and device or account identifiers (Android advertising ID and app set ID). This data is used for advertising, analytics and fraud prevention and is encrypted in transit with TLS. Where required by law, the app asks for consent through Google\'s User Messaging Platform before requesting ads; a Privacy options button appears on the home screen when you can change your choice. Ads are not requested when consent is denied or required information is unavailable.'**
  String get privacyAdsBody;

  /// Explains Google's role and how users can reset their advertising ID.
  ///
  /// In en, this message translates to:
  /// **'Google processes data collected by the Mobile Ads SDK under its own privacy policy: https://policies.google.com/privacy. You can reset or delete your advertising ID in your device\'s Android settings.'**
  String get privacyGoogleBody;

  /// Heading for the section listing data the app does not collect.
  ///
  /// In en, this message translates to:
  /// **'Data we do not collect'**
  String get privacyNoCollectTitle;

  /// Lists the categories of data the app itself does not collect.
  ///
  /// In en, this message translates to:
  /// **'Mizan has no account or sign-in and does not ask for your name, email address, phone number, contacts, photos, files or precise location. We do not sell personal data and do not include third-party analytics or crash-reporting tools beyond the Google Mobile Ads SDK.'**
  String get privacyNoCollectBody;

  /// Heading for the children's privacy section.
  ///
  /// In en, this message translates to:
  /// **'Children\'s privacy'**
  String get privacyChildrenTitle;

  /// States the app is not directed to children under 13.
  ///
  /// In en, this message translates to:
  /// **'Mizan is intended for a general audience and is not directed to children under 13. We do not knowingly collect personal information from children. If you believe a child has provided information, please contact us so we can help remove it.'**
  String get privacyChildrenBody;

  /// Heading for the retention and deletion section.
  ///
  /// In en, this message translates to:
  /// **'Retention and deletion'**
  String get privacyRetentionTitle;

  /// Explains how long data is kept and how users can delete or manage it.
  ///
  /// In en, this message translates to:
  /// **'Local history stays on your device until you delete it or uninstall the app. Data collected by Google is retained according to Google\'s policies. You can use the Privacy options button when available, reset your advertising ID, or open an issue to ask us anything about this policy.'**
  String get privacyRetentionBody;

  /// Heading for the policy changes section.
  ///
  /// In en, this message translates to:
  /// **'Changes to this policy'**
  String get privacyChangesTitle;

  /// Explains how updates to the policy are communicated.
  ///
  /// In en, this message translates to:
  /// **'We may update this policy when the app or legal requirements change. The revised version will show a new effective date both in the app and at the online policy page.'**
  String get privacyChangesBody;

  /// Heading for the contact section of the privacy policy.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get privacyContactTitle;

  /// Contact instructions for privacy questions.
  ///
  /// In en, this message translates to:
  /// **'Questions, requests or concerns about privacy? Open an issue at https://github.com/billelaggab/mizan/issues.'**
  String get privacyContactBody;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'de', 'en', 'es', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
