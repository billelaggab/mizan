# Changelog

All notable changes to Mizan are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.0] - 2026-12-22

First public release of Mizan for Android (`com.dzair.mizan`, versionName `1.0.0`, versionCode `1`).

### Added

- Electricity bill estimation for progressive tariffs (`54M`, `54NM`) and time-of-use tariffs (`51M`, `51NM`, `52M`, `52NM`, `53M`, `53NM`) with subscribed power, tariff brackets, fixed fees, taxes, duties and state support deductions.
- Gas bill estimation for `23M` and `23NM` in volume (m³), thermal units (th) or from meter readings, with a configurable PCS value.
- Combined electricity and gas quarterly bill estimation with detailed breakdowns and monthly and daily equivalents.
- Offline estimate history stored on the device (up to 50 entries) with reopen, delete and clear actions.
- Monthly spending and energy mix charts built from saved estimates.
- Five interface languages: Arabic (primary, RTL), English, French, Spanish and German.
- Light, dark and system themes, plus three bundled fonts: Cairo, Tajawal and Alyamama.
- Google AdMob anchored adaptive banners gated by Google's User Messaging Platform consent flow, with privacy options when required.
- Offline in-app privacy policy and public hosted privacy policy.
- Google Play listing texts in five languages, app icon, feature graphics and Arabic and English phone screenshots.
- Apache License 2.0 with NOTICE attribution.

### Security

- Local-only user data, no accounts, no developer servers and no dangerous Android runtime permissions.
- Signing keys, `android/key.properties` and production AdMob configuration excluded from version control.
