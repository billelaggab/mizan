<div align="center">

# Mizan · ميزان

Kostenlose (werbefinanzierte) Android-App zur Schätzung von Strom-, Gas- und Wasserrechnungen **bevor die offizielle Rechnung eintrifft**, mit Diagrammen und monatlicher Ausgabenverfolgung. Entwickelt mit Flutter.

**Übersetzungen:** [English](../README.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [Español](README.es.md)

![Mizan — intelligenter Rechnungsrechner](play/store-listing/assets/feature_graphic_1024x500.png)

</div>

---

## Identität

| | |
|---|---|
| **Arabischer Name** | ميزان |
| **Englischer Name** | Mizan |
| **Paketname** | `com.dzair.mizan` |
| **Aktuelle Version** | 1.0.0+1 |
| **Sprachen** | العربية (Hauptsprache, RTL) · English · Français · Español · Deutsch |
| **Lizenz** | [Apache-Lizenz 2.0](../LICENSE) |

## Geplante Funktionen

- Schätzung von Strom- und Gasrechnungen (gestaffelter Tarif über alle Stufen sowie Doppel- und Dreifachtarife).
- Schätzung der Wasserrechnung (später).
- Gehalts- und Monatsbudget-Rechner (später).
- Liniendiagramme und Balkendiagramme für den Verbrauchsverlauf.
- Vollständig lokale Speicherung, Offline-Betrieb.
- Intelligente Warnungen bei Überschreitung von Verbrauchsgrenzen.
- Moderne Oberfläche im Material-3-Design mit Dunkelmodus.

> ⚠️ **Hinweis:** Mizan ist ein unabhängiges Schätzungstool. Es ist keine offizielle Rechnung und vertritt keine Behörde oder keinen Versorger.

## Status

- [x] **Schritt 1:** Projektgerüst + Paket `com.dzair.mizan` + App-Name `Mizan` + GitHub-Synchronisierung
- [x] **Schritt 2:** Lokalisierung (ar · en · fr · es · de), RTL und Sprachauswahl
- [x] **Schritt 3:** Designsystem (Modern UI · Material 3 · Dunkelmodus · arabische/lateinische Schriften)
- [x] **Schritt 4:** Berechnungs-Engine (Strom · Gas) mit Unit-Tests
- [x] **Schritt 5:** Eingabe- und Ergebnisbildschirme
- [x] **Schritt 6:** Verlauf und lokale Speicherung
- [x] **Schritt 7:** Diagramme
- [x] **Schritt 8:** Werbung (AdMob) + Einwilligung (UMP)
- [x] **Schritt 9:** Google-Play-Konformität (Datenschutz · Berechtigungen · Store-Eintrag)
- [x] **Schritt 10:** Finaler Release-Build (AAB) und QA

## Entwicklung

```bash
flutter pub get
flutter run
flutter analyze
flutter test
```

Erfordert Flutter 3.50+ (Dart 3.14+).

## Designsystem

- Material-3-Theme (`lib/core/theme/app_theme.dart`) mit hellem und dunklem Farbschema, abgeleitet von der Smaragd-Markenfarbe `#0E7A5A`. Das Erscheinungsbild folgt dem System oder kann auf hell/dunkel festgelegt werden; die Auswahl wird in `SharedPreferences` gespeichert (Schlüssel `app.themeMode`).
- Integrierte arabische + lateinische Schriften (SIL Open Font License, siehe `assets/fonts/licenses/`): **Cairo** (Standard), **Tajawal** und **Alyamama**. Der Nutzer wählt die Schrift; die Auswahl wird in `SharedPreferences` gespeichert (Schlüssel `app.font`).
- Abstands-, Radius-, Farb- und Typografie-Tokens liegen in `lib/core/theme/`.
- Startbildschirm: Farbverlaufs-Banner, Rechner-Karten (Strom, Gas, Wasser, Gehalt/Budget) und rechtlicher Hinweis.

## Berechnungs-Engine

Die Abrechnungs-Engine ist in reinem Dart unter `lib/features/calculator/domain/` geschrieben, hat keine Flutter-Abhängigkeiten und ist vollständig durch Unit-Tests abgedeckt (`test/calculator_test.dart`, 66 Fälle).

Umfang: Niederspannungsstrom (`54M`, `54NM` gestaffelt; `51M`, `51NM`, `52M`, `52NM`, `53M`, `53NM` mit Zeitfenstern), Niederdruck-Erdgas (`23M`, `23NM`) sowie kombinierte Strom- und Gasrechnungen. Alle Beträge gelten pro Quartal (3 Monate / 90 Tage) in algerischen Dinar, ohne Steuern (HT), sofern nicht anders angegeben. Die Regeln folgen dem offiziellen CREG-Rechnungssimulator (`mouhakat.creg.dz`) und den Tarifen des CREG-Beschlusses Nr. D/22-15/CD (gültig ab 1. Januar 2016).

- **Strom – gestaffelt (DA/kWh HT):** `54M` 0–125: 1,7787 · 125–250: 4,1789 · 250–1000: 4,8120 · >1000: 5,4796. `54NM` beginnt bei 4,1789 für 0–250, dann 4,8120 und 5,4796. Die Mehrwertsteuer beträgt 9 % auf die ersten beiden Stufen und 19 % darüber.
- **Strom – Zeitfenster (DA/kWh HT):** `51` Spitze 8,1147, Voll 2,1645, Schwach 1,2050; `52` Spitze 8,1147, Außerhalb der Spitze 1,7807; `53` Tag 4,8698, Nacht 1,2050. Der ermäßigte Steuersatz von 9 % gilt anteilig für die ersten 250 kWh je Zeitfenster; der Rest wird mit 19 % besteuert.
- **Strom-Grundgebühr:** `(redevance + PMD × MAD) × 3` mit 9 % MwSt. `54M`/`54NM`: 4,37 DA/kW/Monat; `51`: 286,44 DA/Monat + 29,85 DA/kW/Monat; `52`: 66,40 + 29,85; `53`: 66,40 + 14,81. PMD-Optionen: 4, 6, 12, 20, 40, 60, 80 kW.
- **Gas (DA/Thermie HT, 1 Thermie = m³ × PCS):** `23M` 0–1125: 0,1682 (9 %) · 1125–2500: 0,3245 (9 %) · 2500–7500: 0,4025 (19 %) · >7500: 0,4599 (19 %). `23NM` 0–2500: 0,3245 (9 %) · 2500–7500: 0,4025 (19 %) · >7500: 0,4599 (19 %). Standard-PCS: 9,45 Thermie/m³ (zulässiger Bereich 8–12); Grundgebühr: 28,50 DA/Monat (85,50 DA/Quartal, 9 % MwSt.).
- **Abgaben und Steuern:** Die feste Rundfunk-/Fernsehgebühr gilt nur für Haushaltsnutzung mit `M`-Stromtarifen: 0 bis 70 kWh, 25 bis 190 kWh, 100 bis 390 kWh, 200 darüber (auf die gesamten Strom-kWh der Rechnung). Wohnsteuer pro Quartal: 150 DA (chef-lieu) oder 75 DA (sonst) beim Haushaltstarif, 600 / 300 DA beim Nicht-Haushaltstarif; bei kombinierten Rechnungen entscheidet der Stromtarif. Urkundensteuer bei Barzahlung: `max(5 DA, ceil(1 % × Netto))`; andere Zahlungswege zahlen keine.
- **Staatliche Unterstützung (nur Strom, nach MwSt. abgezogen):** Südwilayas (01, 03, 07, 08, 11, 30, 33, 37, 39, 47 und 49–58) gewähren 65 % von (Stromenergie HT + Grundgebühr HT) für Haushalte und Landwirtschaft sowie 25 % für sonstige wirtschaftliche Tätigkeiten. Hochplateau-Wilayas (17, 32, 45) gewähren 10 % des Stromverbrauchsbetrags HT. Gas wird nie bezuschusst. Die Jahresobergrenzen (12.000 / 200.000 kWh) werden bei einer Quartalsschätzung weder anteilig noch angewendet, wie im offiziellen Simulator; auf den Hochplateaus wendet die Engine die dokumentierte 10-%-Regel auf korrekt gestaffelten Verbrauch an (der Websimulator hat einen Tariffehler bei `54M`).
- **Rundung und Zusatzangaben:** Der HT-Betrag jeder Stufe wird auf den Cent gerundet (halbe Cent aufwärts), bevor die MwSt. darauf berechnet wird; Summen addieren die gerundeten Zeilen. Tagesdurchschnitte werden durch 90 Tage geteilt. Der Transparenzbeitrag (0,70 DA/kWh bzw. 0,0007 DA/Thermie) dient nur zur Anzeige und wird nie zum Gesamtbetrag addiert.
- **Geringfügige Abweichungen:** Der Simulator zeigt bei seltenen Rundungs-Gleichständen und bei der Rundung kombinierter Rechnungen eine Abweichung von 0,01 DA; die Engine behält eine deterministische Aufrundung bei halben Cents bei. Die Südwilaya-Liste folgt der tatsächlichen Geografie (50 Bordj Badji Mokhtar enthalten, 34 Bordj Bou Arreridj ausgeschlossen), während die Simulator-Konfiguration einen Tippfehler enthält.

## Eingabe- und Ergebnisbildschirme

`lib/features/calculator/presentation/` enthält das Material-3-Formular und die Ergebnisaufschlüsselung; die Strom- und Gaskarten auf dem Startbildschirm öffnen direkt den passenden Modus (Wasser und Gehalt bleiben als *demnächst* markiert).

- **Energiemodus:** Strom, Gas oder Strom + Gas auf einer kombinierten Quartalsrechnung.
- **Strom:** Auswahl unter den 8 Tarifen (`54M`, `54NM`, `51M`, `51NM`, `52M`, `52NM`, `53M`, `53NM`), Eingabe eines Quartals-kWh-Gesamtwerts bei gestaffelten Tarifen oder je Zeitfenster und Auswahl der angemeldeten Leistung PMD (4 bis 80 kW).
- **Gas:** Auswahl von `23M` oder `23NM` und Eingabe des Verbrauchs als Volumen (m³), direkt in Thermien (th) oder aus zwei Zählerständen (aktuell − vorherig). PCS ist standardmäßig 9,45 th/m³ und akzeptiert 8 bis 12.
- **Abrechnungsdaten:** Nutzungsart (Haushalt, Landwirtschaft, Gewerbe), Wilaya (alle 58, mit Zonenhinweis für Süd- und Hochplateau-Wilayas), Gemeindetyp (Chef-lieu oder andere; festgelegt für Alger, Annaba, Constantine und Oran) und Zahlungsart (Bargeld oder andere).
- **Validierung:** Zahlenfelder akzeptieren lateinische oder arabisch-indische Ziffern und `.`, `,` oder `٫` als Dezimaltrennzeichen; Fehler (leer, nicht numerisch, negativ, PCS außerhalb des Bereichs, umgekehrter Zählerstand) erscheinen lokalisiert direkt am Feld.
- **Ergebnisse:** zu zahlender Gesamtbetrag mit Monatsäquivalent, eine Aufschlüsselungskarte je Energie (jede Zeile mit Menge × Einzelpreis und TTC, dann Verbrauch HT, Grundgebühr, MwSt. 9 %/19 % und TTC), eine Karte für Steuern und Abgaben (MwSt., staatliche Unterstützung, Rundfunk-/Fernsehgebühr, Wohnsteuer, Netto, Urkundensteuer, Endbetrag), eine Karte mit Durchschnitten (täglich kWh oder th, tägliche Energiekosten, Monatsschätzung, reiner Hinweis-Transparenzbeitrag) sowie der rechtliche Hinweis.

Widget-, Formatter- und Zahlenparser-Tests liegen in `test/calculator_ui_test.dart`, `test/calculator_data_test.dart` und `test/number_input_test.dart`.

## Verlauf und lokale Speicherung

Jede erfolgreiche Berechnung wird automatisch in einem Offline-Verlauf in `SharedPreferences` gespeichert (Schlüssel `calculator.history`, neueste zuerst, höchstens 50 Einträge). Der Startbildschirm zeigt die drei letzten Schätzungen mit einer Schaltfläche *Alle anzeigen*, die den Verlaufsbildschirm öffnet; ein Tippen auf eine Karte öffnet wieder die vollständige Ergebnisaufschlüsselung.

- Einträge speichern alle Rechnungsdaten (Modus, Tarife, kWh/Zeitfenster/PMD, Gasvolumen/th/PCS, Nutzung, Wilaya, Gemeindetyp, Zahlungsart) sowie einen UTC-Zeitstempel; das Ergebnis wird beim Öffnen mit derselben deterministischen Engine neu berechnet, sodass gespeicherte und neue Schätzungen stets übereinstimmen.
- Der Verlaufsbildschirm unterstützt das Löschen eines Eintrags und nach Bestätigungsdialog das Leeren des gesamten Verlaufs; beschädigte oder veraltete Einträge werden übersprungen, ohne den restlichen Verlauf zu verlieren.
- Beschriftungen, Datumsangaben und Dialoge sind in allen fünf Sprachen lokalisiert; Zeitstempel verwenden die Monatsnamen der Locale mit lateinischen Ziffern.
- Tests: `test/history_test.dart` (Serialisierung, Controller, Persistenz, Obergrenze, Beschädigung) und `test/history_ui_test.dart` (Speichern, Wiederöffnen, Löschen, Leeren, Persistenz nach Neustart, arabisches RTL).

## Diagramme

`lib/features/calculator/presentation/charts_page.dart` verwandelt den gespeicherten Verlauf in visuelle Auswertungen, erreichbar über die Karte *Diagramme* auf dem Startbildschirm oder das Diagrammsymbol in der Verlaufsleiste.

- **Geschätzte Monatsausgaben:** gruppiertes Balkendiagramm der letzten 6 Kalendermonate, das Strom- und Gasausgaben (Energie-TTC) je Monat trennt, mit 6-Monats-Gesamt und Monatsdurchschnitt. Die Monate sind in der aktuellen Locale mit lateinischen Ziffern beschriftet und das Layout passt sich an RTL an.
- **Aufteilung der Energieausgaben:** Donut-Diagramm mit Anteil und Betrag von Strom gegenüber Gas über alle gespeicherten Schätzungen, mit kompaktem Gesamtbetrag in der Mitte und zugänglichen semantischen Beschriftungen.
- Die reine Dart-Aggregation liegt in `lib/features/calculator/domain/history_stats.dart` (`HistoryStats.monthlySpend`, `HistoryStats.energyMix`); ein leerer Verlauf zeigt einen lokalisierten Platzhalter statt Diagrammen.
- Tests: `test/history_stats_test.dart` (Monatsgruppierung, Jahreswechsel, Einträge außerhalb des Fensters, Aufteilungen) und `test/charts_ui_test.dart` (Leerzustand, Diagramme aus gespeicherten Rechnungen, Zugang über den Verlauf, arabisches RTL und schmales Layout).

## Werbung und Einwilligung

Die App ist dank Google-AdMob-Banner kostenlos; Anzeigen werden erst nach dem Einwilligungsablauf der Google User Messaging Platform (UMP) angefordert, die in `google_mobile_ads` 9.3.0 enthalten ist.

- **Einwilligungsablauf beim Start** (`lib/core/ads/`): Bei jedem Start fordert die App eine Aktualisierung der Einwilligungsinformationen an, zeigt bei Bedarf das UMP-Formular, aktualisiert `canRequestAds()` und die Pflicht zu den Datenschutzoptionen und initialisiert anschließend das Mobile Ads SDK. Netzwerk-, Einwilligungs- oder SDK-Fehler werden abgefangen und lassen Anzeigen deaktiviert, ohne die Rechner zu beeinträchtigen.
- **Einwilligungsschranke:** Banner werden nur angefordert, wenn UMP dies erlaubt. `AdBanner` schrumpft auf nichts, solange die Einwilligung aussteht, verweigert wird oder die Anzeige nicht lädt, ohne das übrige Layout zu verschieben.
- **Platzierung:** ein verankertes adaptives Banner am Ende des Startbildschirms und eines am Ende der Ergebnisaufschlüsselung. Jeder Platz ist als *Werbung* gekennzeichnet (in allen fünf Sprachen lokalisiert, mit semantischer Beschriftung) und überlagert nie Schaltflächen oder Inhalte.
- **Datenschutzoptionen:** Wenn UMP es verlangt, erscheint auf dem Startbildschirm (über dem Banner) eine lokalisierte Schaltfläche *Datenschutzoptionen*, die das Formular für Datenschutzoptionen erneut öffnet.
- **Konfiguration:** Standardmäßig werden Googles offizielle Test-IDs verwendet (Banner `ca-app-pub-3940256099942544/9214589741`, App-ID `ca-app-pub-3940256099942544~3347511713`). Für eine Produktionsversion setzen Sie das Banner mit `--dart-define=ADMOB_ANDROID_BANNER_ID=ca-app-pub-.../...` und fügen `admobAppId=ca-app-pub-...~...` in `android/gradle.properties` hinzu; das Manifest liest `${admobAppId}`. Für Einwilligungstests: `--dart-define=ADMOB_CONSENT_DEBUG_GEOGRAPHY=eea|us|other` und `--dart-define=ADMOB_CONSENT_TEST_DEVICE_IDS=<hashed-id,...>`.
- Tests: `test/ads_test.dart` (Test-IDs, Einwilligungsschranke, Fehlerbehandlung, Aktualisierung des Datenschutzformulars, Dispose-Sicherheit) und `test/ads_ui_test.dart` (Initialisierung beim Start, Sichtbarkeit/Auslösung der Datenschutzoptionen, arabisches RTL, verweigerte Einwilligung, Bannerfehler auf Start und Ergebnissen).

## Release-Build und QA

Version `1.0.0+1` (versionName `1.0.0`, versionCode `1`) ist bereit für die Play Console, sobald Produktions-AdMob-IDs und der Upload-Keystore vorliegen.

- **Signierung:** `android/app/build.gradle.kts` liest `android/key.properties` (`keyAlias`, `keyPassword`, `storeFile`, `storePassword`), wenn vorhanden, und signiert Release-Builds mit dem Upload-Keystore; ohne diese Datei fallen lokale Release-Builds nur für QA auf Debug-Signierung zurück. `android/key.properties`, `*.jks` und `*.keystore` sind in Git ignoriert. Play App Signing aktivieren.
- **Build:** `admobAppId=ca-app-pub-...~...` in die benutzereigenen Gradle-Properties eintragen und dann `flutter build appbundle --release --dart-define=ADMOB_ANDROID_BANNER_ID=ca-app-pub-.../...` ausführen. Ausgabe: `build/app/outputs/bundle/release/app-release.aab`.
- **Prüfung:** `flutter analyze` ohne Befunde, 167 bestandene Tests (`flutter test`) sowie ein signiertes Release-AAB, das lokal gebaut und geprüft wurde (Paket `com.dzair.mizan`, versionName `1.0.0`, versionCode `1`, minSdk 24, targetSdk 36, Label `Mizan`, nur normale Berechtigungen). Manuelle Geräte-QA-Schritte stehen in `docs/play/release-checklist.md`.

## Google-Play-Konformität und Datenschutz

Die Unterlagen für die Google-Play-Einreichung liegen in `docs/play/`; die gehostete Datenschutzerklärung ist `docs/privacy-policy.html` (fünf Sprachen, arabisches RTL, hell/dunkel-fähig; über GitHub Pages aus `/docs` veröffentlichen).

- **Datenschutzerklärung in der App:** Eine Schaltfläche *Datenschutzerklärung* im Fuß des Startbildschirms öffnet eine vollständig Offline-Erklärung in allen fünf Sprachen (Gültigkeitsdatum `2026-12-21`): reine lokale Speicherung, Datenerfassung durch Google Mobile Ads, UMP-Einwilligung, Datenschutz für Kinder, Aufbewahrung und Kontakt über den Issue-Tracker.
- **Berechtigungen:** nur normale Berechtigungen (`INTERNET` sowie SDK-Berechtigungen wie `AD_ID`, `ACCESS_NETWORK_STATE` und Privacy-Sandbox-Einträge); kein Standort, keine Kamera, kein Mikrofon, keine Kontakte, kein Speicher und keine Laufzeitberechtigungen. Siehe `docs/play/permissions.md`.
- **Play-Console-Antworten:** `docs/play/data-safety.md` (Datentypen von Google Mobile Ads, Zwecke, Verschlüsselung), `docs/play/app-content.md` (Werbung, Zugriff, Altersfreigabe, Zielgruppe 13+, Werbe-ID, Unabhängigkeit) und `docs/play/store-listing/` (Titel, Kurz-/Langbeschreibung und Versionshinweise in `en`, `ar`, `fr`, `es`, `de`, innerhalb der Play-Grenzen und mit dem Hinweis „nur Schätzung“).
- **Release-Checkliste:** `docs/play/release-checklist.md` behandelt das Hosten der Erklärung, den Austausch der AdMob-Test-IDs gegen Produktions-IDs (`admobAppId` in Gradle + `--dart-define=ADMOB_ANDROID_BANNER_ID=...`), die Signierung mit dem Upload-Schlüssel, den Bau und die Prüfung des AAB, QA und die Veröffentlichung.
- **Schutztests:** `test/privacy_policy_ui_test.dart` (Offline-Erklärung, arabisches RTL, schmale Bildschirme in allen Sprachen) und `test/play_compliance_test.dart` (gehostete Erklärung stimmt mit ARB-Texten überein, Längenlimits des Store-Eintrags, Pflichtangaben, Manifest-Berechtigungen, Scan auf verbotene Marken).

## Lizenz

Das Projekt steht unter der [Apache-Lizenz 2.0](../LICENSE).
Copyright 2026 Billel Aggab. Siehe [NOTICE](../NOTICE) für Attributionen und Hinweise zu Drittkomponenten.
Die mitgelieferten Schriften bleiben unter der SIL Open Font License 1.1 (siehe `assets/fonts/licenses/`).

## Projektstruktur

```
lib/
├── main.dart              # Einstiegspunkt (lädt Einstellungen)
├── app/                   # App-Initialisierung (MizanApp)
├── core/                  # Gemeinsame Infrastruktur
│   ├── ads/               # AdMob-Banner, UMP-Einwilligungscontroller & -Scope
│   ├── legal/             # Offline-Datenschutzseite in der App
│   ├── l10n/              # ARB-Dateien + generierte AppLocalizations
│   ├── localization/      # Sprach-Controller, Scope und Delegates
│   ├── theme/             # Farben, Typografie, Abstände, Themes
│   ├── widgets/           # Gemeinsame Widgets (Logo, Auswahlmenü…)
│   └── app_info.dart      # App-Metadaten
└── features/              # Funktionen (ein Ordner pro Funktion)
    ├── calculator/        # Abrechnungs-Engine (domain/), lokaler Verlauf (data/) + Eingabe-/Ergebnis-/Diagramm-UI (presentation/)
    └── home/              # Startbildschirm + Widgets
assets/
└── fonts/                 # Cairo, Tajawal, Alyamama + OFL-Lizenzen
```
