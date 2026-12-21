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
  String get appTagline => 'Intelligenter Rechner für Versorgungsrechnungen';

  @override
  String get homeSectionServices => 'Rechner';

  @override
  String get serviceElectricity => 'Strom';

  @override
  String get serviceElectricityDescription =>
      'Gestaffelte und Doppeltarif-Schätzungen';

  @override
  String get serviceGas => 'Gas';

  @override
  String get serviceGasDescription => 'Schätzungen in Wärmeeinheiten (th)';

  @override
  String get serviceWater => 'Wasser';

  @override
  String get serviceWaterDescription => 'Schätzung der Verbrauchsrechnung';

  @override
  String get serviceSalary => 'Gehalt & Budget';

  @override
  String get serviceSalaryDescription => 'Plane deine Monatsausgaben';

  @override
  String get comingSoon => 'Demnächst';

  @override
  String get themeLabel => 'Erscheinungsbild';

  @override
  String get themeSystem => 'Systemstandard';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get languageLabel => 'Sprache';

  @override
  String get languageSystem => 'Systemsprache';

  @override
  String get fontLabel => 'Schriftart';

  @override
  String get disclaimerShort => 'Nur Schätzung — keine offizielle Rechnung.';

  @override
  String versionLabel(String version) {
    return 'Version $version';
  }

  @override
  String get calculatorTitle => 'Rechnungsrechner';

  @override
  String get energyBoth => 'Strom + Gas';

  @override
  String get sectionElectricity => 'Strom';

  @override
  String get sectionGas => 'Gas';

  @override
  String get tariffLabel => 'Tarifoption';

  @override
  String get tariff54M => '54M · Gestaffelt (Haushalt)';

  @override
  String get tariff54NM => '54NM · Gestaffelt (Nicht-Haushalt)';

  @override
  String get tariff51M =>
      '51M · Zeitfenster: Spitze / Voll / Schwach (Haushalt)';

  @override
  String get tariff51NM =>
      '51NM · Zeitfenster: Spitze / Voll / Schwach (Nicht-Haushalt)';

  @override
  String get tariff52M =>
      '52M · Zeitfenster: Spitze / Außerhalb der Spitze (Haushalt)';

  @override
  String get tariff52NM =>
      '52NM · Zeitfenster: Spitze / Außerhalb der Spitze (Nicht-Haushalt)';

  @override
  String get tariff53M => '53M · Zeitfenster: Tag / Nacht (Haushalt)';

  @override
  String get tariff53NM => '53NM · Zeitfenster: Tag / Nacht (Nicht-Haushalt)';

  @override
  String get tariff23M => '23M · Gestaffelt (Haushalt)';

  @override
  String get tariff23NM => '23NM · Gestaffelt (Nicht-Haushalt)';

  @override
  String get consumptionKwhLabel => 'Verbrauch (kWh)';

  @override
  String get consumptionHelper => 'Gesamt für das Quartal (3 Monate)';

  @override
  String get pmdLabel => 'Angemeldete Leistung (PMD)';

  @override
  String get pmdHelper => 'In Kilowatt (kW), laut Rechnung oder Zähler';

  @override
  String get slotTranche1 => 'Stufe 1';

  @override
  String get slotTranche2 => 'Stufe 2';

  @override
  String get slotTranche3 => 'Stufe 3';

  @override
  String get slotTranche4 => 'Stufe 4';

  @override
  String get slotPointe => 'Spitze';

  @override
  String get slotPleine => 'Voll';

  @override
  String get slotCreux => 'Schwach';

  @override
  String get slotHorsPointe => 'Außerhalb der Spitze';

  @override
  String get slotJour => 'Tag';

  @override
  String get slotNuit => 'Nacht';

  @override
  String get gasInputModeVolume => 'Volumen (m³)';

  @override
  String get gasInputModeThermies => 'Energie (th)';

  @override
  String get gasInputModeMeter => 'Zählerstand';

  @override
  String get gasVolumeLabel => 'Gasvolumen (m³)';

  @override
  String get gasThermiesLabel => 'Energie (th)';

  @override
  String get gasPreviousIndexLabel => 'Vorheriger Stand (m³)';

  @override
  String get gasCurrentIndexLabel => 'Aktueller Stand (m³)';

  @override
  String get gasMeterHelper => 'Verbrauch = aktueller Stand − vorheriger Stand';

  @override
  String get gasPcsLabel => 'PCS (th/m³)';

  @override
  String get gasPcsHelper => 'Standard 9,45 — zulässiger Bereich 8 bis 12';

  @override
  String get sectionBillSettings => 'Rechnungsangaben';

  @override
  String get usageLabel => 'Nutzungsart';

  @override
  String get usageHousehold => 'Haushalt';

  @override
  String get usageAgriculture => 'Landwirtschaft';

  @override
  String get usageEconomic => 'Gewerblich';

  @override
  String get locationLabel => 'Wilaya';

  @override
  String get communeTypeLabel => 'Gemeindetyp';

  @override
  String get communeChefLieu => 'Chef-lieu';

  @override
  String get communeOther => 'Andere Gemeinde';

  @override
  String get communeHelper =>
      'Chef-lieu-Gemeinden zahlen die höhere Wohnsteuer.';

  @override
  String get communeAlwaysChefLieu =>
      'Alle Gemeinden dieser Wilaya verwenden den Chef-lieu-Satz.';

  @override
  String get paymentLabel => 'Zahlungsart';

  @override
  String get paymentCash => 'Bargeld in der Agentur';

  @override
  String get paymentOther => 'Scheck / Überweisung / online';

  @override
  String get zoneSouthNote =>
      'Südliche Wilaya: Strom erhält staatliche Unterstützung (65 % Haushalte und Landwirtschaft, 25 % Gewerbe).';

  @override
  String get zoneHighlandsNote =>
      'Hochplateau-Wilaya: Strom erhält 10 % staatliche Unterstützung.';

  @override
  String get calculateButton => 'Rechnung berechnen';

  @override
  String get errorRequired => 'Erforderlich';

  @override
  String get errorInvalidNumber => 'Gib eine gültige Zahl ein';

  @override
  String get errorNegativeNumber => 'Der Wert darf nicht negativ sein';

  @override
  String get errorPcsRange => 'PCS muss zwischen 8 und 12 liegen';

  @override
  String get errorIndexOrder =>
      'Der aktuelle Stand muss größer oder gleich dem vorherigen sein';

  @override
  String get errorFixFields => 'Bitte korrigiere die markierten Felder.';

  @override
  String get resultTitle => 'Geschätzte Rechnung';

  @override
  String get resultTotalDue => 'Zu zahlender Betrag';

  @override
  String get resultPeriod => 'Vierteljahresschätzung · 3 Monate (90 Tage)';

  @override
  String resultPerMonth(String amount) {
    return 'Etwa $amount pro Monat';
  }

  @override
  String get resultConsumption => 'Verbrauch';

  @override
  String get resultPrimeFixe => 'Grundgebühr (Prime fixe)';

  @override
  String get resultConsumptionHt => 'Verbrauch ohne Steuern';

  @override
  String get resultVat9 => 'MwSt. 9 %';

  @override
  String get resultVat19 => 'MwSt. 19 %';

  @override
  String get resultTotalHt => 'Gesamt ohne Steuern';

  @override
  String get resultTotalVat => 'MwSt.';

  @override
  String get resultTotalTtc => 'Gesamt inkl. Steuern';

  @override
  String resultSupport(String rate) {
    return 'Staatliche Unterstützung ($rate %)';
  }

  @override
  String get resultFixedDuty => 'Feste Rundfunk-/Fernsehgebühr';

  @override
  String get resultHousingTax => 'Wohnsteuer';

  @override
  String get resultNet => 'Nettobetrag';

  @override
  String get resultStampDuty => 'Urkundensteuer';

  @override
  String get resultAverages => 'Durchschnitte und Kennzahlen';

  @override
  String get resultDailyConsumption => 'Durchschnittlicher Tagesverbrauch';

  @override
  String get resultDailyCost => 'Durchschnittliche tägliche Energiekosten';

  @override
  String get resultTransparency => 'Transparenzbeitrag (nicht berechnet)';

  @override
  String get resultMonthlyEstimate => 'Monatsschätzung';

  @override
  String get resultTariff => 'Tarif';

  @override
  String get resultVolume => 'Volumen';

  @override
  String get resultPcs => 'PCS';

  @override
  String get resultNoConsumption => 'Kein Verbrauch — nur Festgebühren.';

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
    return '$value kWh/Tag';
  }

  @override
  String perDayTh(String value) {
    return '$value th/Tag';
  }

  @override
  String get historyTitle => 'Verlauf';

  @override
  String get historyRecent => 'Letzte Schätzungen';

  @override
  String get historyViewAll => 'Alle anzeigen';

  @override
  String get historyEmptyTitle => 'Noch keine Schätzungen gespeichert';

  @override
  String get historyEmptyBody =>
      'Jede berechnete Rechnung wird hier auf Ihrem Gerät gespeichert.';

  @override
  String get historyDelete => 'Löschen';

  @override
  String get historyClearAll => 'Alle löschen';

  @override
  String get historyClearConfirmTitle => 'Verlauf löschen?';

  @override
  String get historyClearConfirmBody =>
      'Alle gespeicherten Schätzungen werden von diesem Gerät entfernt.';

  @override
  String get historyCancel => 'Abbrechen';

  @override
  String get historyClear => 'Löschen';

  @override
  String get historyDeleted => 'Schätzung gelöscht';

  @override
  String get chartsTitle => 'Diagramme';

  @override
  String get chartsSubtitle => 'Monatliche Ausgaben und Energiemix';

  @override
  String get chartsMonthlyTitle => 'Geschätzte Monatsausgaben';

  @override
  String get chartsMonthlySubtitle => 'Letzte 6 Monate, Strom und Gas';

  @override
  String get chartsMonthlyTotal => 'Gesamt für 6 Monate';

  @override
  String get chartsMonthlyAverage => 'Monatsdurchschnitt';

  @override
  String get chartsEnergyMixTitle => 'Aufteilung der Energieausgaben';

  @override
  String get chartsEnergyMixSubtitle =>
      'Anteil der geschätzten Ausgaben nach Energie';

  @override
  String get chartsTotal => 'Gesamt';

  @override
  String get chartsNoRecent => 'Keine Schätzungen in den letzten 6 Monaten.';

  @override
  String get chartsEmptyTitle => 'Noch keine Daten für Diagramme';

  @override
  String get chartsEmptyBody =>
      'Berechnen Sie eine Rechnung und Ihre Ausgabentrends erscheinen hier.';

  @override
  String get privacyOptions => 'Datenschutzoptionen';

  @override
  String get advertisement => 'Werbung';

  @override
  String get privacyPolicyTitle => 'Datenschutzerklärung';

  @override
  String privacyEffectiveDate(String date) {
    return 'Gültig ab: $date';
  }

  @override
  String get privacyIntro =>
      'Mizan ist eine kostenlose, unabhängige App zur Schätzung von Versorgungsrechnungen. Diese Erklärung beschreibt, welche Daten auf Ihrem Gerät gespeichert werden und wie Werbung in der App funktioniert. Wir betreiben weder Konten noch Server.';

  @override
  String get privacyIndependentBody =>
      'Mizan ist ein unabhängiges Schätzwerkzeug. Es ist keine offizielle Rechnung und steht in keiner Verbindung zu Behörden oder Versorgungsunternehmen und wird von diesen nicht unterstützt.';

  @override
  String get privacyLocalTitle => 'Auf Ihrem Gerät gespeicherte Daten';

  @override
  String get privacyLocalBody =>
      'Ihre Eingaben, gespeicherten Schätzungen (bis zu 50) sowie Sprach-, Design- und Schriftauswahl werden nur auf Ihrem Gerät gespeichert und nie an uns übertragen. Sie können einzelne Schätzungen oder den gesamten Verlauf in der App löschen; durch die Deinstallation werden die verbleibenden lokalen Daten entfernt.';

  @override
  String get privacyAdsTitle => 'Werbung und Einwilligung';

  @override
  String get privacyAdsBody =>
      'Die App ist kostenlos und wird durch Google AdMob finanziert. Das Google Mobile Ads SDK kann automatisch die IP-Adresse (zur Schätzung des ungefähren Standorts), App-Interaktionen (z. B. Starts, Tipps und Aufrufe), Diagnoseinformationen (Absturzprotokolle, Startzeit, Hängeraten, Energieverbrauch) sowie Geräte- oder Kontokennungen (Android-Werbe-ID und App-Set-ID) erfassen und teilen. Diese Daten dienen Werbung, Analysen und Betrugsprävention und werden bei der Übertragung mit TLS verschlüsselt. Wo gesetzlich erforderlich, fragt die App vor Anzeigenanfragen über Googles User Messaging Platform um Einwilligung; auf dem Startbildschirm erscheint dann eine Schaltfläche Datenschutzoptionen, um Ihre Wahl zu ändern. Bei verweigerter Einwilligung oder fehlenden Pflichtangaben werden keine Anzeigen angefordert.';

  @override
  String get privacyGoogleBody =>
      'Google verarbeitet die vom Mobile Ads SDK erfassten Daten gemäß seiner eigenen Datenschutzerklärung: https://policies.google.com/privacy. Sie können Ihre Werbe-ID in den Android-Einstellungen Ihres Geräts zurücksetzen oder löschen.';

  @override
  String get privacyNoCollectTitle => 'Daten, die wir nicht erfassen';

  @override
  String get privacyNoCollectBody =>
      'Mizan hat keine Konten oder Anmeldung und fragt nicht nach Name, E-Mail-Adresse, Telefonnummer, Kontakten, Fotos, Dateien oder genauem Standort. Wir verkaufen keine personenbezogenen Daten und binden außer dem Google Mobile Ads SDK keine Analyse- oder Absturzberichtswerkzeuge Dritter ein.';

  @override
  String get privacyChildrenTitle => 'Datenschutz für Kinder';

  @override
  String get privacyChildrenBody =>
      'Mizan richtet sich an ein allgemeines Publikum und nicht an Kinder unter 13 Jahren. Wir erfassen wissentlich keine personenbezogenen Daten von Kindern. Wenn Sie glauben, dass ein Kind Daten bereitgestellt hat, kontaktieren Sie uns, damit wir bei der Löschung helfen können.';

  @override
  String get privacyRetentionTitle => 'Aufbewahrung und Löschung';

  @override
  String get privacyRetentionBody =>
      'Der lokale Verlauf bleibt auf Ihrem Gerät, bis Sie ihn löschen oder die App deinstallieren. Von Google erfasste Daten werden gemäß Googles Richtlinien aufbewahrt. Sie können die Schaltfläche Datenschutzoptionen nutzen, sofern verfügbar, Ihre Werbe-ID zurücksetzen oder ein Issue öffnen, um Fragen zu dieser Erklärung zu stellen.';

  @override
  String get privacyChangesTitle => 'Änderungen dieser Erklärung';

  @override
  String get privacyChangesBody =>
      'Wir können diese Erklärung aktualisieren, wenn sich die App oder rechtliche Anforderungen ändern. Die überarbeitete Fassung zeigt ein neues Gültigkeitsdatum in der App und auf der Online-Seite.';

  @override
  String get privacyContactTitle => 'Kontakt';

  @override
  String get privacyContactBody =>
      'Fragen, Anfragen oder Bedenken zum Datenschutz? Öffnen Sie ein Issue unter https://github.com/billelaggab/mizan/issues.';
}
