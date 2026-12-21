# Google Play — Data safety answers

Source: Google's [Google Play data disclosure](https://developers.google.com/admob/android/privacy/play-data-disclosure) for the Google Mobile Ads SDK (Legacy), reviewed **2026-12-21**, and the app's own behavior.

> Google updates this disclosure as the SDK evolves. Re-check the linked page before every Play submission, especially after upgrading `google_mobile_ads` (currently `9.3.0`). The developer is responsible for the final answers in Play Console.

## What Mizan itself stores

- Calculator inputs and saved estimates (up to 50 entries) — **only** in `SharedPreferences` on the device.
- Preferences: language, theme mode, font choice — **only** on the device.
- No account, no sign-in, no developer-operated server or backend, no cloud sync.
- No analytics SDK, crash-reporting SDK, attribution SDK or social login besides the Google Mobile Ads SDK.

## Data safety form: section by section

### Overview questions

| Question | Answer |
|---|---|
| Does your app collect or share any of the required user data types? | **Yes** — through the Google Mobile Ads SDK described below. |
| Is all of the user data collected by your app encrypted in transit? | **Yes** — the Google Mobile Ads SDK uses TLS. Local data never leaves the device. |
| Do you provide a way for users to request that their data is deleted? | **No account data is held by the developer.** Local data can be deleted in-app (single estimate or clear all history) or by uninstalling. For Google-collected ad data, users can reset/delete their advertising ID in Android settings and use the privacy options form when shown. If Play Console requires a deletion-request URL for the SDK data, provide `https://github.com/billelaggab/mizan/issues`. |

### Data types (collected and shared by the Google Mobile Ads SDK)

| Play data type | Collected | Shared | Required (not optional) | Purposes |
|---|---|---|---|---|
| **Location → Approximate location** (IP address used to estimate general location) | Yes | Yes | Yes | Advertising or marketing; Analytics; Fraud prevention |
| **App activity → App interactions** (app launch, taps, views / user product interactions) | Yes | Yes | Yes | Advertising or marketing; Analytics; Fraud prevention |
| **App info and performance → Crash logs** (part of diagnostic information) | Yes | Yes | Yes | Analytics; Fraud prevention |
| **App info and performance → Diagnostics** (launch time, hang rate, energy usage) | Yes | Yes | Yes | Analytics; Fraud prevention |
| **Device or other IDs** (Android advertising ID, app set ID, and other identifiers related to signed-in accounts on the device if applicable) | Yes | Yes | Yes | Advertising or marketing; Analytics; Fraud prevention |

Notes:

- Google's disclosure states that the SDK collects and shares IP address, user product interactions, diagnostic information, and device/account identifiers automatically for **advertising, analytics, and fraud prevention**. Map these to the rows above in the Play Console.
- Do **not** mark data as "optional": the free app relies on ads, and ad requests are only skipped when consent is denied or unavailable.
- All SDK data is encrypted in transit (TLS).
- Do not create an account with Google to sign in; the app does not use one.
- Advertising ID collection is controlled by the `com.google.android.gms.permission.AD_ID` permission merged from the ads SDK. It is intentionally kept because AdMob uses it, and it is declared in **App content → Advertising ID** as **Yes**.
- The user's ad ID can be reset or deleted in Android Settings → Privacy → Ads (wording varies by OEM/Android version).
- The UMP privacy options form does not change the Data safety categories above; it lets users manage consent choices.

### Data types to answer **No** (not collected or shared)

Personal info (name, email, address, phone, user IDs, race/ethnicity, political or religious beliefs, sexual orientation, other info); financial info (payment info, purchase history, credit score, other financial info); health and fitness; messages (emails, SMS/MMS, in-app messages); photos and videos; audio files; files and docs; calendar; contacts; precise location; web browsing history; installed apps; other user-generated content.

### Security practices section

- **Data encrypted in transit**: Yes.
- **Users can request data deletion**: no developer-held account data exists; local history deletion is in-app. Provide the issue tracker URL if the form asks for a deletion URL.

## If the ads setup changes

Update this document and the Data safety form if you add: another ad network, analytics or crash reporting, an account, cloud sync, push notifications, location, or in-app purchases. The in-app privacy policy (`lib/core/l10n/app_*.arb` → `privacy*` keys) and `docs/privacy-policy.html` must be updated at the same time, along with `kPrivacyPolicyEffectiveDate` in `lib/core/app_info.dart`.
