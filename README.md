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
- [x] **Step 2:** Localization (ar · en · fr · es · de), RTL and language picker
- [x] **Step 3:** Design system (Modern UI · Material 3 · Dark mode · Arabic/Latin fonts)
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

## Localization

- Translations live in `lib/core/l10n/app_<locale>.arb`; the template is `app_en.arb`.
- To add a language: create `app_<code>.arb` with every key translated, then run `flutter gen-l10n`. The locale is picked up automatically by `AppLocalizations.supportedLocales` and shown in the language picker.
- The app follows the device language and falls back to **Arabic** when the device language is not supported. RTL layouts are automatic.
- The selected language is stored in `SharedPreferences` (key `app.locale`).

## Design system

- Material 3 theme (`lib/core/theme/app_theme.dart`) with light and dark palettes generated from the emerald brand colour `#0E7A5A`. Appearance can follow the system or be forced to light/dark; the choice is stored in `SharedPreferences` (key `app.themeMode`).
- Bundled Arabic + Latin fonts (SIL Open Font License, see `assets/fonts/licenses/`): **Cairo** (default), **Tajawal** and **Alyamama**. The user selects one from the font menu; the choice is stored in `SharedPreferences` (key `app.font`).
- Spacing, radii, colours and typography tokens live in `lib/core/theme/`.
- Home screen: gradient hero banner, calculator cards (electricity, gas, water, salary/budget) and a legal disclaimer.

## Project structure

```
lib/
├── main.dart              # Entry point (loads preferences, starts the app)
├── app/                   # App bootstrap (MizanApp)
├── core/                  # Shared infrastructure
│   ├── l10n/              # ARB files + generated AppLocalizations
│   ├── localization/      # Locale controller, scope & delegates
│   ├── theme/             # Colours, typography, spacing, theme & controllers
│   ├── widgets/           # Shared widgets (brand mark, choice menu…)
│   └── app_info.dart      # App metadata
└── features/              # Features (one folder per feature)
    └── home/              # Home screen + widgets (hero banner, service card)
assets/
└── fonts/                 # Cairo, Tajawal, Alyamama + OFL licenses
```
