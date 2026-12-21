import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Platform-facing operations needed by the consent flow.
///
/// Kept as an interface so the controller can be unit-tested without the
/// Google Mobile Ads platform channels.
abstract interface class ConsentFlow {
  /// Updates consent information and returns an error message, or `null` on
  /// success.
  Future<String?> requestConsentInfoUpdate();

  /// Loads and shows the UMP consent form when required and returns an error
  /// message, or `null` on success.
  Future<String?> loadAndShowConsentFormIfRequired();

  /// Whether the Google Mobile Ads SDK may request ads.
  Future<bool> canRequestAds();

  /// Whether UMP requires an entry point for the privacy options form.
  Future<bool> privacyOptionsRequired();

  /// Shows the privacy options form and returns an error message, or `null`.
  Future<String?> showPrivacyOptionsForm();

  /// Initializes the Google Mobile Ads SDK.
  Future<void> initializeSdk();
}

/// Default [ConsentFlow] backed by Google UMP and the Google Mobile Ads SDK.
class GoogleConsentFlow implements ConsentFlow {
  const GoogleConsentFlow();

  static const String _debugGeography = String.fromEnvironment(
    'ADMOB_CONSENT_DEBUG_GEOGRAPHY',
  );
  static const String _testDeviceIds = String.fromEnvironment(
    'ADMOB_CONSENT_TEST_DEVICE_IDS',
  );

  ConsentRequestParameters _parameters() {
    List<String>? testIds;
    if (_testDeviceIds.trim().isNotEmpty) {
      testIds = _testDeviceIds
          .split(',')
          .map((String id) => id.trim())
          .where((String id) => id.isNotEmpty)
          .toList();
    }
    final DebugGeography? geography = switch (_debugGeography.toLowerCase()) {
      'eea' => DebugGeography.debugGeographyEea,
      'us' => DebugGeography.debugGeographyRegulatedUsState,
      'other' => DebugGeography.debugGeographyOther,
      _ => null,
    };
    final ConsentDebugSettings? debugSettings =
        (testIds == null && geography == null)
        ? null
        : ConsentDebugSettings(
            debugGeography: geography,
            testIdentifiers: testIds,
          );
    return ConsentRequestParameters(consentDebugSettings: debugSettings);
  }

  @override
  Future<String?> requestConsentInfoUpdate() {
    final Completer<String?> completer = Completer<String?>();
    ConsentInformation.instance.requestConsentInfoUpdate(
      _parameters(),
      () {
        if (!completer.isCompleted) {
          completer.complete(null);
        }
      },
      (FormError error) {
        if (!completer.isCompleted) {
          completer.complete(error.message);
        }
      },
    );
    return completer.future.timeout(
      const Duration(seconds: 15),
      onTimeout: () => 'Consent information update timed out.',
    );
  }

  @override
  Future<String?> loadAndShowConsentFormIfRequired() async {
    String? message;
    await ConsentForm.loadAndShowConsentFormIfRequired((FormError? error) {
      message = error?.message;
    });
    return message;
  }

  @override
  Future<bool> canRequestAds() async {
    try {
      return await ConsentInformation.instance.canRequestAds();
    } catch (error) {
      debugPrint('canRequestAds failed: $error');
      return false;
    }
  }

  @override
  Future<bool> privacyOptionsRequired() async {
    try {
      final PrivacyOptionsRequirementStatus status = await ConsentInformation
          .instance
          .getPrivacyOptionsRequirementStatus();
      return status == PrivacyOptionsRequirementStatus.required;
    } catch (error) {
      debugPrint('Privacy options status failed: $error');
      return false;
    }
  }

  @override
  Future<String?> showPrivacyOptionsForm() async {
    String? message;
    await ConsentForm.showPrivacyOptionsForm((FormError? error) {
      message = error?.message;
    });
    return message;
  }

  @override
  Future<void> initializeSdk() async {
    await MobileAds.instance.initialize();
  }
}
