import 'package:flutter/foundation.dart';

/// Central configuration for Google AdMob ads.
///
/// By default the app uses Google's official test IDs, which serve test ads
/// and are safe during development and QA. Pass a production banner unit ID
/// with `--dart-define=ADMOB_ANDROID_BANNER_ID=ca-app-pub-.../...` before a
/// release build, and set the matching app ID in `AndroidManifest.xml` (or the
/// `admobAppId` Gradle property, see README).
abstract final class AdConfig {
  /// Google's official Android test app ID.
  static const String testAndroidAppId =
      'ca-app-pub-3940256099942544~3347511713';

  /// Google's official Android test banner ad unit ID.
  static const String testAndroidBannerAdUnitId =
      'ca-app-pub-3940256099942544/9214589741';

  static const String _bannerOverride = String.fromEnvironment(
    'ADMOB_ANDROID_BANNER_ID',
  );

  /// Whether ads are supported on the current platform (Android only).
  static bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Banner ad unit ID used for ad requests.
  ///
  /// Falls back to Google's test banner when no override is provided.
  static String get bannerAdUnitId =>
      _bannerOverride.isEmpty ? testAndroidBannerAdUnitId : _bannerOverride;

  /// Whether the app is currently using Google's test ad unit.
  static bool get usingTestAds => bannerAdUnitId == testAndroidBannerAdUnitId;
}
