# Android permissions & manifest review

Package: `com.dzair.mizan` · App label: `Mizan` · `minSdk 24` · `targetSdk 36` · `compileSdk 36` (Flutter 3.50+).

## Declared by the app (`android/app/src/main/AndroidManifest.xml`)

| Permission / entry | Type | Why |
|---|---|---|
| `android.permission.INTERNET` | Normal (install-time, not runtime) | Google Mobile Ads SDK and UMP fetch ads and consent info; required in the release manifest because ads run in release builds. |
| `com.google.android.gms.ads.APPLICATION_ID` meta-data | — | AdMob app ID. Defaults to Google's test app ID `ca-app-pub-3940256099942544~3347511713`; for production set `admobAppId=ca-app-pub-...~...` in `android/gradle.properties` (manifest placeholder `${admobAppId}`). |
| `<queries>` → `PROCESS_TEXT` | — | Standard Flutter engine entry so text-processing activities remain visible; not a permission. |

## Merged from libraries (Google Mobile Ads SDK and AndroidX)

These are added automatically by the ads SDK / AndroidX manifests during the manifest merge. None of them are dangerous runtime permissions.

| Permission | Source | Why |
|---|---|---|
| `android.permission.ACCESS_NETWORK_STATE` | Google Mobile Ads SDK | Check connectivity before requesting ads. |
| `com.google.android.gms.permission.AD_ID` | Google Mobile Ads SDK | Access the Android advertising ID for advertising, analytics and fraud prevention. Declared as **Yes** in Play Console → App content → Advertising ID, and in Data safety. |
| `android.permission.ACCESS_ADSERVICES_AD_ID` | Google Mobile Ads SDK (Privacy Sandbox) | Advertising ID access via the Privacy Sandbox Ads APIs. |
| `android.permission.ACCESS_ADSERVICES_ATTRIBUTION` | Google Mobile Ads SDK (Privacy Sandbox) | Attribution reporting via Privacy Sandbox Ads APIs. |
| `android.permission.ACCESS_ADSERVICES_TOPICS` | Google Mobile Ads SDK (Privacy Sandbox) | Topics API via Privacy Sandbox Ads APIs. |
| `android.permission.WAKE_LOCK` | Google Mobile Ads SDK | Keep the device awake briefly while an ad loads/renders (SDK internal). |
| `android.permission.FOREGROUND_SERVICE` | Google Mobile Ads SDK | Declared by the SDK manifest for its background components; the app itself does not start foreground services. |
| `com.dzair.mizan.DYNAMIC_RECEIVER_NOT_EXPORTED_PERMISSION` | AndroidX Core (auto-generated, app signature) | Protects dynamically registered broadcast receivers on Android 13+. |

## Permissions explicitly **not** requested

Location (fine/coarse/background), camera, microphone, contacts, calendar, call log, phone state, SMS, storage/photos/media, Bluetooth, body sensors, activity recognition, `QUERY_ALL_PACKAGES`, `SYSTEM_ALERT_WINDOW`, `POST_NOTIFICATIONS`, `REQUEST_INSTALL_PACKAGES`. There are no runtime permission prompts in the app.

## How to verify

```powershell
# Inspect the merged debug manifest produced by a local build
Get-ChildItem build\app\intermediates\merged_manifest -Recurse -Filter AndroidManifest.xml |
  Select-Object -First 1 |
  Select-String -Pattern 'uses-permission|uses-feature|minSdk|targetSdk|APPLICATION_ID'

# On a connected device after installing the APK/AAB
adb shell dumpsys package com.dzair.mizan | Select-String -Pattern 'permission|versionName|targetSdk'
```

Expected merged output contains only the normal permissions listed above, the AdMob `APPLICATION_ID` meta-data (production value in release builds), `versionName 1.0.0`, and `targetSdkVersion 36`.

## Release-build notes

- Debug and profile manifests (`android/app/src/debug/AndroidManifest.xml`, `android/app/src/profile/AndroidManifest.xml`) only add `INTERNET` for Flutter tooling; the main manifest now declares it for release ads as well.
- Do not add `tools:node="remove"` for `AD_ID` while AdMob relies on it; instead keep the declaration and answer **Yes** for advertising ID in Play Console.
- Privacy Sandbox permissions are declared by the SDK and do not need manual handling.
- The app's only exported component is the single launcher `MainActivity` (`android:exported="true"` with the `MAIN`/`LAUNCHER` intent filter), which is required by Android. Libraries pulled in transitively (AndroidX WorkManager / Profile Installer via the ads SDK) declare a few exported components protected by signature/privileged permissions (`BIND_JOB_SERVICE`, `DUMP`); the app itself adds none.
