# Google Play compliance (Step 9)

This folder holds the Google Play submission material for **Mizan** (`com.dzair.mizan`). Everything here is based on the app's actual behavior as of version `1.0.0+1` and is reviewed on **2026-12-21**.

| Document | Purpose |
|---|---|
| [Privacy policy](../privacy-policy.html) | Hosted policy in 5 languages (enable GitHub Pages from `/docs`). Also bundled offline inside the app. |
| [Store listing](store-listing/) | App name, short/full description and release notes in `en`, `ar`, `fr`, `es`, `de`, plus the graphic asset checklist. |
| [Data safety](data-safety.md) | Play Console Data safety answers for the Google Mobile Ads SDK and local-only app data. |
| [Permissions](permissions.md) | Every permission in the merged Android manifest, why it exists and what is *not* requested. |
| [App content](app-content.md) | Ads declaration, app access, content rating, target audience, advertising ID and other Play Console declarations. |
| [Release checklist](release-checklist.md) | End-to-end pre-submission and release build checklist (production AdMob IDs, signing, AAB, QA, rollout). |

## Core compliance principles

- **Free, ad-supported** with clearly labelled banners and Google UMP consent gating; no interstitials, no overlays, no ads on buttons.
- **Independent estimator**: every surface (home, results, privacy policy, store listing) states that results are estimates only and that the app is not an official invoice and is not affiliated with any government body or utility provider. No utility provider or third-party brand is named anywhere in the app, listing or documentation.
- **Data minimisation**: no account, no developer server, no analytics/crash SDKs, no dangerous Android permissions; calculator history and preferences stay in `SharedPreferences` on the device.
- **Ads transparency**: UMP consent on startup where required, banner requests gated by `canRequestAds()`, privacy options entry point when required, and an offline privacy policy reachable from the home footer.

## Before every submission

1. Re-check Google's [AdMob Play data disclosure](https://developers.google.com/admob/android/privacy/play-data-disclosure) if the ads plugin was upgraded.
2. Verify the hosted privacy policy URL loads publicly without login.
3. Replace Google test AdMob IDs with production IDs and verify the merged release manifest (see [release-checklist.md](release-checklist.md)).
4. Keep the privacy policy effective date (`kPrivacyPolicyEffectiveDate` in `lib/core/app_info.dart` and `docs/privacy-policy.html`) in sync when the policy changes.
