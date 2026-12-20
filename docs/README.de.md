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
- [ ] **Schritt 3:** Designsystem (Modern UI · Material 3 · Dunkelmodus)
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

## Projektstruktur

```
lib/
├── main.dart              # Einstiegspunkt
├── app/                   # App-Initialisierung (MizanApp)
└── features/              # Funktionen (ein Ordner pro Funktion)
    └── home/              # Startbildschirm
```
