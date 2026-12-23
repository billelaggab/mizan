<div align="center">

# Mizan · ميزان

A free (ad-supported) Android app to estimate electricity, gas and water bills **before the official invoice arrives**, with charts and monthly expense tracking. Built with Flutter.

**Translations:** [العربية](docs/README.ar.md) · [Français](docs/README.fr.md) · [Español](docs/README.es.md) · [Deutsch](docs/README.de.md)

![Mizan — smart utility bill calculator](docs/play/store-listing/assets/feature_graphic_1024x500.png)

[![CI](https://github.com/billelaggab/mizan/actions/workflows/ci.yml/badge.svg)](https://github.com/billelaggab/mizan/actions/workflows/ci.yml)
[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)
[![Flutter 3.50](https://img.shields.io/badge/Flutter-3.50.1-02569B?logo=flutter&logoColor=white)](https://flutter.dev)

**Links:** [Website](https://billelaggab.github.io/mizan/) · [Privacy policy](https://billelaggab.github.io/mizan/privacy-policy.html) · [Changelog](CHANGELOG.md) · [Contributing](CONTRIBUTING.md) · [Issues](https://github.com/billelaggab/mizan/issues)

</div>

---

## Identity

| | |
|---|---|
| **Arabic name** | ميزان |
| **English name** | Mizan |
| **Package name** | `com.dzair.mizan` |
| **Current version** | 1.0.0+1 |
| **Languages** | العربية (primary, RTL) · English · Français · Español · Deutsch |
| **License** | [Apache License 2.0](LICENSE) |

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
- [x] **Step 4:** Calculation engine (electricity · gas) with unit tests
- [x] **Step 5:** Input & results screens
- [x] **Step 6:** History & local storage
- [x] **Step 7:** Charts
- [x] **Step 8:** Ads (AdMob) + consent (UMP)
- [x] **Step 9:** Google Play compliance (privacy · permissions · store listing)
- [x] **Step 10:** Final release build (AAB) and QA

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

## Calculation engine

The billing engine is pure Dart under `lib/features/calculator/domain/`, with no Flutter dependencies, so it is fully unit-tested (`test/calculator_test.dart`, 66 cases).

Scope: low-voltage electricity (`54M`, `54NM` progressive; `51M`, `51NM`, `52M`, `52NM`, `53M`, `53NM` time-of-use), low-pressure natural gas (`23M`, `23NM`), and combined electricity + gas bills. All amounts are quarterly (3 months / 90 days) in Algerian dinars, excluding tax (HT) unless stated. Rules follow the official CREG bill simulator (`mouhakat.creg.dz`) and the tariffs of CREG decision D/22-15/CD (effective 1 January 2016).

- **Electricity – progressive (DA/kWh HT):** `54M` 0–125: 1.7787 · 125–250: 4.1789 · 250–1000: 4.8120 · >1000: 5.4796. `54NM` starts at 4.1789 for 0–250, then 4.8120 and 5.4796. VAT is 9% on the first two bands and 19% above.
- **Electricity – time-of-use (DA/kWh HT):** `51` Pointe 8.1147, Pleine 2.1645, Creux 1.2050; `52` Pointe 8.1147, Hors-Pointe 1.7807; `53` Jour 4.8698, Nuit 1.2050. The reduced 9% VAT covers the first 250 kWh proportionally across slots; the rest is taxed at 19%.
- **Electricity fixed fee:** `(redevance + PMD × MAD) × 3` with 9% VAT. `54M`/`54NM`: 4.37 DA/kW/month; `51`: 286.44 DA/month + 29.85 DA/kW/month; `52`: 66.40 + 29.85; `53`: 66.40 + 14.81. PMD choices: 4, 6, 12, 20, 40, 60, 80 kW.
- **Gas (DA/therm HT, 1 therm = m³ × PCS):** `23M` 0–1125: 0.1682 (9%) · 1125–2500: 0.3245 (9%) · 2500–7500: 0.4025 (19%) · >7500: 0.4599 (19%). `23NM` 0–2500: 0.3245 (9%) · 2500–7500: 0.4025 (19%) · >7500: 0.4599 (19%). Default PCS is 9.45 thermies/m³ (accepted range 8–12); fixed fee 28.50 DA/month (85.50 DA/quarter, 9% VAT).
- **Duties and taxes:** fixed radio/TV duty applies to household usage on `M` electricity tariffs only: 0 up to 70 kWh, 25 up to 190 kWh, 100 up to 390 kWh, 200 above (on total electricity kWh of the bill). Housing tax per quarter: household tariff 150 DA (chef-lieu) or 75 DA (other), non-household 600 / 300 DA; on combined bills the electricity tariff decides. Stamp duty on cash payments is `max(5 DA, ceil(1% × net))`; other payment channels pay none.
- **State support (electricity only, deducted after VAT):** southern wilayas (01, 03, 07, 08, 11, 30, 33, 37, 39, 47 and 49–58) give 65% of (electricity energy HT + fixed fee HT) to households and agriculture, and 25% to other economic activities. Hauts-Plateaux wilayas (17, 32, 45) give 10% of electricity consumption HT. Gas is never discounted. The annual ceilings (12,000 / 200,000 kWh) are not prorated or enforced on one quarterly estimate, matching the official simulator; for the Hauts-Plateaux, the engine applies the documented 10% rule to correctly bracketed consumption (the web simulator has a pricing bug on `54M`).
- **Rounding and extras:** each band's HT is rounded half-up to the cent before VAT is computed on it; totals sum the rounded lines. Daily averages divide by 90 days. The transparency contribution (0.70 DA/kWh, 0.0007 DA/therm) is calculated for display only and never added to the total.
- **Known minor differences:** the simulator shows a 0.01 DA difference on rare exact-half rounding ties and on combined-bill rounding; the engine keeps deterministic half-up rounding. The southern wilaya list uses the actual geography (50 Bordj Badji Mokhtar included, 34 Bordj Bou Arreridj excluded) where the simulator configuration contains a typo.

## Input & results screens

`lib/features/calculator/presentation/` provides the Material 3 input form and the result breakdown; the electricity and gas cards on the home screen open it directly in the matching mode (water and salary stay marked *coming soon*).

- **Energy mode:** electricity, gas, or electricity + gas on one combined quarterly bill.
- **Electricity:** choose one of the 8 tariffs (`54M`, `54NM`, `51M`, `51NM`, `52M`, `52NM`, `53M`, `53NM`), enter one quarterly kWh total for progressive tariffs or one kWh field per time-of-use slot (peak/full/off-peak, day/night), and pick the subscribed power PMD (4 to 80 kW).
- **Gas:** choose `23M` or `23NM` and enter consumption as a volume (m³), directly in thermies (th), or from two meter readings (current − previous). PCS defaults to 9.45 th/m³ and accepts 8 to 12.
- **Bill settings:** usage type (household, agriculture, professional), wilaya (all 58, with zone notices for southern and Hauts-Plateaux wilayas), commune class (chef-lieu or other; forced for Alger, Annaba, Constantine and Oran) and payment method (cash or other).
- **Validation:** all numeric fields accept Latin or Arabic-Indic digits and `.`, `,` or `٫` as decimal mark; empty, non-numeric, negative, out-of-range PCS and reversed gas meter readings show localized inline errors.
- **Results:** total to pay with monthly equivalent, one breakdown card per energy (each line with quantity × unit price and TTC, then consumption HT, prime fixe, VAT 9%/19% and energy TTC), a taxes & duties card (VAT, state support deduction, radio/TV duty, housing tax, net, stamp duty, final total), an averages card (daily kWh or th, daily energy cost, monthly estimate, display-only transparency contribution) and the legal disclaimer.

Widget, formatter and number-parser tests live in `test/calculator_ui_test.dart`, `test/calculator_data_test.dart` and `test/number_input_test.dart`.

## History & local storage

Every successful calculation is saved automatically in an offline history stored in `SharedPreferences` (key `calculator.history`, newest first, capped at 50 entries). The home screen shows the three most recent estimates plus a *View all* button that opens the history screen; tapping any card reopens its full result breakdown.

- Entries store the complete bill input (energy mode, tariffs, kWh/slots/PMD, gas volume/thermies/PCS, usage, wilaya, commune class, payment channel) and a UTC timestamp; the result is recomputed with the same deterministic engine when opened, so saved and fresh estimates always match.
- The history screen supports deleting a single entry and clearing all entries after a confirmation dialog; corrupt or outdated stored entries are skipped without losing the rest of the history.
- History labels, dates and dialogs are localized in all five languages; timestamps use locale month names with Latin digits.
- Tests: `test/history_test.dart` (serialization, controller, persistence, cap, corruption) and `test/history_ui_test.dart` (save, reopen, delete, clear, persistence across restart, Arabic RTL).

## Charts

`lib/features/calculator/presentation/charts_page.dart` turns the saved history into visual insights, reachable from the *Charts* card on the home screen or the chart icon in the history app bar.

- **Monthly estimated spending:** grouped bar chart of the last 6 calendar months, splitting electricity and gas spending (energy TTC) per month, with the 6-month total and monthly average. Months are labelled in the current locale with Latin digits and the layout adapts to RTL.
- **Energy spending mix:** donut chart with the share and amount of electricity vs gas across all saved estimates, plus a compact centre total and accessible semantic labels.
- Pure-Dart aggregation lives in `lib/features/calculator/domain/history_stats.dart` (`HistoryStats.monthlySpend`, `HistoryStats.energyMix`); empty histories show a localized placeholder instead of charts.
- Tests: `test/history_stats_test.dart` (month buckets, year boundaries, out-of-window entries, splits) and `test/charts_ui_test.dart` (empty state, charts from saved bills, history entry point, Arabic RTL and narrow layout).

## Ads and consent

The app is free thanks to Google AdMob banner ads, gated by Google's User Messaging Platform (UMP) consent flow shipped with `google_mobile_ads` 9.3.0.

- **Startup consent flow** (`lib/core/ads/`): on every launch the app requests a consent information update, shows the UMP consent form when required, refreshes `canRequestAds()` and the privacy-options requirement, then initializes the Mobile Ads SDK. Any network, consent or SDK failure is caught and leaves ads disabled without affecting the calculators.
- **Consent gating:** banner ads are only requested when UMP allows ad requests. `AdBanner` collapses to nothing while consent is pending, denied or when the ad fails to load; the rest of the layout does not move.
- **Placement:** one anchored adaptive banner at the bottom of the home screen and one at the end of the result breakdown. Each slot is labelled *Advertisement* (localized in all five languages, with a semantic label) and never overlays buttons or content.
- **Privacy options:** when UMP requires it, a localized *Privacy options* button appears on the home screen (above the banner) and reopens the privacy options form.
- **Configuration:** Google's official test IDs are used by default (banner `ca-app-pub-3940256099942544/9214589741`, app ID `ca-app-pub-3940256099942544~3347511713`). For a production release set the banner with `--dart-define=ADMOB_ANDROID_BANNER_ID=ca-app-pub-.../...` and add `admobAppId=ca-app-pub-...~...` to `android/gradle.properties`; the manifest reads `${admobAppId}`. For consent QA, `--dart-define=ADMOB_CONSENT_DEBUG_GEOGRAPHY=eea|us|other` and `--dart-define=ADMOB_CONSENT_TEST_DEVICE_IDS=<hashed-id,...>` configure UMP debug settings.
- Tests: `test/ads_test.dart` (test IDs, consent gating, failure handling, privacy form refresh, dispose safety) and `test/ads_ui_test.dart` (startup init, privacy options visibility/tap, Arabic RTL, denied consent, banner failure on home and results).

## Release build and QA

Version `1.0.0+1` (versionName `1.0.0`, versionCode `1`) is ready for Play Console once production AdMob IDs and the upload keystore are supplied.

- **Signing:** `android/app/build.gradle.kts` reads `android/key.properties` (`keyAlias`, `keyPassword`, `storeFile`, `storePassword`) when present and signs release builds with the upload keystore; without it, release builds fall back to debug signing for local QA only. `android/key.properties`, `*.jks` and `*.keystore` are git-ignored. Enroll in Play App Signing.
- **Build:** set `admobAppId=ca-app-pub-...~...` in your user-level Gradle properties, then run `flutter build appbundle --release --dart-define=ADMOB_ANDROID_BANNER_ID=ca-app-pub-.../...`. Output: `build/app/outputs/bundle/release/app-release.aab`.
- **Verification:** `flutter analyze` reports no issues, 168 tests pass (`flutter test`), and a signed release AAB was built and verified locally (package `com.dzair.mizan`, versionName `1.0.0`, versionCode `1`, minSdk 24, targetSdk 36, label `Mizan`, only normal permissions). Manual on-device QA steps are in `docs/play/release-checklist.md`.

## Play compliance and privacy

Google Play submission material lives in `docs/play/`; the hosted policy is `docs/privacy-policy.html` (all five languages, RTL Arabic, light/dark aware; publish it with GitHub Pages from `/docs`).

- **In-app privacy policy:** a *Privacy policy* button in the home footer opens a fully offline policy screen localized in all five languages (effective date `2026-12-21`). It covers local-only storage, Google Mobile Ads data collection, UMP consent, children's privacy, retention and contact through the issue tracker.
- **Permissions:** only normal permissions (`INTERNET` plus ads-SDK permissions such as `AD_ID`, `ACCESS_NETWORK_STATE` and Privacy Sandbox entries); no location, camera, microphone, contacts, storage or runtime permissions. See `docs/play/permissions.md`.
- **Play Console answers:** `docs/play/data-safety.md` (Google Mobile Ads data types, purposes, encryption), `docs/play/app-content.md` (ads, app access, content rating, target audience 13+, advertising ID, independence) and `docs/play/store-listing/` (titles, short/full descriptions and release notes in `en`, `ar`, `fr`, `es`, `de`, all within Play length limits and carrying the estimates-only disclaimer).
- **Release checklist:** `docs/play/release-checklist.md` covers hosting the policy, replacing test AdMob IDs with production IDs (`admobAppId` Gradle property + `--dart-define=ADMOB_ANDROID_BANNER_ID=...`), upload-keystore signing, building and verifying the AAB, QA and rollout.
- **Guardrail tests:** `test/privacy_policy_ui_test.dart` (offline policy, Arabic RTL, narrow layout in every language) and `test/play_compliance_test.dart` (hosted policy matches ARB strings, listing length limits, required declarations, manifest permissions, forbidden-brand scan).

## License

The project is licensed under the [Apache License, Version 2.0](LICENSE).
Copyright 2026 Billel Aggab. See [NOTICE](NOTICE) for attribution and third-party notices.
Bundled fonts remain under the SIL Open Font License 1.1 (see `assets/fonts/licenses/`).

## Project structure

```
lib/
├── main.dart              # Entry point (loads preferences, starts the app)
├── app/                   # App bootstrap (MizanApp)
├── core/                  # Shared infrastructure
│   ├── ads/               # AdMob banner, UMP consent controller & scope
│   ├── legal/             # Offline in-app privacy policy page
│   ├── l10n/              # ARB files + generated AppLocalizations
│   ├── localization/      # Locale controller, scope & delegates
│   ├── theme/             # Colours, typography, spacing, theme & controllers
│   ├── widgets/           # Shared widgets (brand mark, choice menu…)
│   └── app_info.dart      # App metadata
└── features/              # Features (one folder per feature)
    ├── calculator/        # Billing engine (domain/), local history (data/) + input/results/charts UI (presentation/)
    └── home/              # Home screen + widgets (hero banner, service card)
assets/
└── fonts/                 # Cairo, Tajawal, Alyamama + OFL licenses
```
