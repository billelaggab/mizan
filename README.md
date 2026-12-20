# Mizan · ميزان

A free (ad-supported) Android app to estimate electricity, gas and water bills **before the official invoice arrives**, with charts and monthly expense tracking. Built with Flutter.

**Translations:** [العربية](docs/README.ar.md) · [Français](docs/README.fr.md) · [Español](docs/README.es.md) · [Deutsch](docs/README.de.md)

---

## Identity

| | |
|---|---|
| **Arabic name** | ميزان |
| **English name** | Mizan |
| **Package name** | `com.dzair.mizan` |
| **Current version** | 1.0.0+1 |
| **Languages** | العربية (primary, RTL) · English · Français · Español · Deutsch |
| **License** | Proprietary — all rights reserved |

## Planned features

- Electricity & gas bill estimation (progressive tariff across all brackets, plus dual and three-tier tariffs).
- Water bill estimation (later).
- Salary & monthly budget tracker (later).
- Charts and bar graphs for consumption trends.
- Fully offline local storage.
- Smart alerts when consumption thresholds are exceeded.
- Modern UI with Material 3 design and dark mode.

> ⚠️ **Disclaimer:** Mizan is an independent estimation tool. It is not an official invoice and does not represent any government body or utility provider.

## Status

- [x] **Step 1:** Project skeleton + `com.dzair.mizan` package + `Mizan` app label + GitHub sync
- [ ] **Step 2:** Localization (ar · en · fr · es · de) and RTL support
- [ ] **Step 3:** Design system (Modern UI · Material 3 · Dark mode)
- [ ] **Step 4:** Calculation engine (electricity · gas) with unit tests
- [ ] **Step 5:** Input & results screens
- [ ] **Step 6:** History & local storage
- [ ] **Step 7:** Charts
- [ ] **Step 8:** Ads (AdMob) + consent (UMP)
- [ ] **Step 9:** Google Play compliance (privacy · permissions · store listing)
- [ ] **Step 10:** Final release build (AAB) and QA

## Development

```bash
flutter pub get
flutter run
flutter analyze
flutter test
```

Requires Flutter 3.50+ (Dart 3.14+).

## Project structure

```
lib/
├── main.dart              # Entry point
├── app/                   # App bootstrap (MizanApp)
└── features/              # Features (one folder per feature)
    └── home/              # Home screen
```
