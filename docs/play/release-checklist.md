# Release checklist (production AAB)

Follow this checklist before uploading **Mizan** (`com.dzair.mizan`) to Google Play. Steps marked **[Step 10]** are carried out with the release build; everything else is account/store setup done in Play Console.

## 1. Host the privacy policy

1. Push the repository to GitHub (`billelaggab/mizan`).
2. GitHub → **Settings → Pages** → Source: *Deploy from a branch* → Branch `main`, folder `/docs` → Save.
3. Wait for the Pages build and confirm `https://billelaggab.github.io/mizan/privacy-policy.html` opens in a private browser window (all five languages, RTL Arabic, dark-mode friendly).
4. If Pages uses a different URL, update `kPrivacyPolicyUrl` in `lib/core/app_info.dart` and the URL in [app-content.md](app-content.md).

## 2. Configure production AdMob IDs

Google's test IDs are the safe default in code (`lib/core/ads/ad_config.dart` and `AndroidManifest.xml` via `${admobAppId}`). They **must not** be used for the production release.

1. Create the Android app in AdMob with package `com.dzair.mizan` and create an anchored adaptive banner unit.
2. Provide the production **app ID** at build time (do not commit private config): add `admobAppId=ca-app-pub-...~...` to your user-level `%USERPROFILE%\.gradle\gradle.properties` (Flutter CLI does not forward `-P` flags; Gradle reads this file automatically).
3. Provide the production **banner unit ID** with `--dart-define=ADMOB_ANDROID_BANNER_ID=ca-app-pub-.../...` on the release build (see section 4).
4. After building, verify the merged release manifest contains the production `APPLICATION_ID` and no `ca-app-pub-3940256099942544` test ID remains in the release bundle/manifest.
5. Add your test device as a test device in AdMob (or use `--dart-define=ADMOB_CONSENT_TEST_DEVICE_IDS=<hashed-id>`) while QA testing so you do not generate invalid traffic.

## 3. Release signing **[Step 10]**

The repository ignores `android/key.properties`, `*.jks` and `*.keystore` so signing secrets never reach GitHub.

```powershell
# One-time: create the upload keystore (keep it and its passwords safe and backed up)
keytool -genkeypair -v -keystore android\app\upload-keystore.jks `
  -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Create `android/key.properties` (ignored by Git):

```properties
storePassword=<your-store-password>
keyPassword=<your-key-password>
keyAlias=upload
storeFile=upload-keystore.jks
```

`android/app/build.gradle.kts` reads this file when present to sign release builds; without it, release builds fall back to debug signing for local QA only. Enroll in **Play App Signing** so Google manages the app signing key and this keystore is only the upload key.

## 4. Build the release AAB

```powershell
flutter clean
flutter pub get
flutter analyze
flutter test

flutter build appbundle --release `
  --dart-define=ADMOB_ANDROID_BANNER_ID=ca-app-pub-<publisher-id>/<banner-unit-id>
```

Output: `build/app/outputs/bundle/release/app-release.aab`.

The AdMob app ID is read by Gradle from `admobAppId` in `android/gradle.properties` or, better for production secrets, from your user-level `%USERPROFILE%\.gradle\gradle.properties` (`admobAppId=ca-app-pub-...~...`). The Flutter CLI does not forward `-P` project properties, so keep it in one of those two files.

### Verify the artifact

- [x] `unzip -l build/app/outputs/bundle/release/app-release.aab` shows `base/manifest/AndroidManifest.xml` and native Google Mobile Ads libraries.
- [x] Using `bundletool dump manifest --bundle=build/app/outputs/bundle/release/app-release.aab` (or installing through an internal-testing track): package `com.dzair.mizan`, `versionName 1.0.0`, `versionCode 1`, `minSdk 24`, `targetSdk 36`, label `Mizan`, production AdMob app ID, no test AdMob IDs.
- [x] Permissions match [permissions.md](permissions.md) — only normal permissions; no dangerous runtime permissions.
- [x] Build is signed with the upload key (not debug) when `android/key.properties` is present.
- [ ] Install the AAB through Play Console **Internal testing** (or `bundletool build-apks --local-testing` + `adb install-multiple`) and run the QA pass below.

## 5. Release QA pass

Test on a physical device or emulator with network access:

- [ ] Fresh install: home loads in the device language (Arabic fallback), no crash while UMP initializes.
- [ ] Consent flow in EEA (use `--dart-define=ADMOB_CONSENT_DEBUG_GEOGRAPHY=eea` in a debug/QA build): form appears where required; denying consent leaves both banners collapsed; granting consent loads a labelled banner at the bottom of home and results.
- [ ] **Privacy options** button on home appears only when UMP requires it and reopens the form.
- [ ] **Privacy policy** button opens the offline policy in the current language; Arabic is RTL; no overflow on a narrow phone (320–360 dp).
- [ ] Electricity (progressive + time-of-use), gas (m³, thermies, meter readings) and combined estimates produce a full breakdown with the disclaimer.
- [ ] History saves, reopens, deletes and clears; charts show monthly spend and energy mix; everything persists across restart.
- [ ] All five languages switch live and persist; all three fonts and light/dark/system themes apply.
- [ ] Airplane mode: calculators, history, charts and privacy policy work; ads/consent fail silently.
- [ ] No mention of any utility provider or government body anywhere in the UI, policy or listing; estimates-only disclaimer visible on home, result and policy.

## 6. Play Console setup

1. **Create app**: name `Mizan` (default language English; add Arabic and other translations), package `com.dzair.mizan`, free app, declare ads and app access.
2. **App content** (`Policy → App content`): complete every declaration as listed in [app-content.md](app-content.md) and [data-safety.md](data-safety.md), set the privacy policy URL, complete the IARC content rating questionnaire, select target audience 13+, declare advertising ID usage.
3. **Store listing**: paste all five languages from [store-listing/](store-listing/), upload the committed icon and feature graphic from `store-listing/assets/`, and add screenshots as listed in [store-listing/README.md](store-listing/README.md).
4. **Testing tracks**: upload the AAB to **Internal testing** first; check the pre-launch report and fix any crashes/accessibility issues. Personal developer accounts created recently must run **closed testing with the required number of testers for the required number of continuous days** before applying for production access — check the current requirement in Play Console.
5. **Production**: create a release with the same AAB, add the release notes from `store-listing/<locale>.md`, review the summary, and roll out (staged rollout recommended).

## 7. After release / future updates

- Bump `version:` in `pubspec.yaml` (e.g. `1.0.1+2`) and `kAppVersion` in `lib/core/app_info.dart`.
- If permissions, SDKs, ads, data collection or policy text change: update [data-safety.md](data-safety.md), [permissions.md](permissions.md), the ARB `privacy*` strings, `docs/privacy-policy.html` and `kPrivacyPolicyEffectiveDate` together.
- Re-run `flutter analyze`, `flutter test` and the release QA pass for every release.
