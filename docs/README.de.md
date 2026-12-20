# Mizan · ميزان

Kostenlose (werbefinanzierte) Android-App zur Schätzung von Strom-, Gas- und Wasserrechnungen **bevor die offizielle Rechnung eintrifft**, mit Diagrammen und monatlicher Ausgabenverfolgung. Entwickelt mit Flutter.

**Übersetzungen:** [English](../README.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [Español](README.es.md)

---

## Identität

| | |
|---|---|
| **Arabischer Name** | ميزان |
| **Englischer Name** | Mizan |
| **Paketname** | `com.dzair.mizan` |
| **Aktuelle Version** | 1.0.0+1 |
| **Sprachen** | العربية (Hauptsprache, RTL) · English · Français · Español · Deutsch |
| **Lizenz** | Proprietär — alle Rechte vorbehalten |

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
- [ ] **Schritt 4:** Berechnungs-Engine (Strom · Gas) mit Unit-Tests
- [ ] **Schritt 5:** Eingabe- und Ergebnisbildschirme
- [ ] **Schritt 6:** Verlauf und lokale Speicherung
- [ ] **Schritt 7:** Diagramme
- [ ] **Schritt 8:** Werbung (AdMob) + Einwilligung (UMP)
- [ ] **Schritt 9:** Google-Play-Konformität (Datenschutz · Berechtigungen · Store-Eintrag)
- [ ] **Schritt 10:** Finaler Release-Build (AAB) und QA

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

## Projektstruktur

```
lib/
├── main.dart              # Einstiegspunkt (lädt Einstellungen)
├── app/                   # App-Initialisierung (MizanApp)
├── core/                  # Gemeinsame Infrastruktur
│   ├── l10n/              # ARB-Dateien + generierte AppLocalizations
│   ├── localization/      # Sprach-Controller, Scope und Delegates
│   ├── theme/             # Farben, Typografie, Abstände, Themes
│   ├── widgets/           # Gemeinsame Widgets (Logo, Auswahlmenü…)
│   └── app_info.dart      # App-Metadaten
└── features/              # Funktionen (ein Ordner pro Funktion)
    └── home/              # Startbildschirm + Widgets
assets/
└── fonts/                 # Cairo, Tajawal, Alyamama + OFL-Lizenzen
```
