import 'package:flutter/foundation.dart';

import 'ad_config.dart';
import 'consent_flow.dart';

/// Coordinates Google UMP consent and the Google Mobile Ads SDK.
///
/// Ads are only requested when [canRequestAds] is true, which requires the
/// consent flow to have completed and UMP to allow ad requests. The controller
/// never throws: platform or network failures leave ads disabled and are
/// reported through [lastError].
class AdsController extends ChangeNotifier {
  AdsController({ConsentFlow? consentFlow, bool? supported})
    : _flow = consentFlow ?? const GoogleConsentFlow(),
      _supported = supported ?? AdConfig.isSupported;

  final ConsentFlow _flow;
  final bool _supported;

  bool _initialized = false;
  bool _loading = false;
  bool _canRequestAds = false;
  bool _privacyOptionsRequired = false;
  String? _lastError;
  Future<void>? _initialization;
  bool _disposed = false;

  /// Whether ads are supported on this platform.
  bool get supported => _supported;

  /// Whether the consent flow has finished.
  bool get initialized => _initialized;

  /// Whether initialization is currently running.
  bool get loading => _loading;

  /// Whether the SDK may request ads right now.
  bool get canRequestAds =>
      _initialized && _supported && _canRequestAds && !_loading;

  /// Whether UMP requires a privacy options entry point.
  bool get privacyOptionsRequired => _privacyOptionsRequired;

  /// Last error message from consent or SDK operations, if any.
  String? get lastError => _lastError;

  /// Runs consent gathering and initializes the Mobile Ads SDK once.
  ///
  /// Safe to call multiple times; concurrent callers share the same future.
  Future<void> initialize() {
    if (_initialized) {
      return Future<void>.value();
    }
    return _initialization ??= _initialize();
  }

  Future<void> _initialize() async {
    _loading = true;
    _notify();
    try {
      if (!_supported) {
        return;
      }
      String? error;
      try {
        error = await _flow.requestConsentInfoUpdate();
      } catch (exception) {
        error = '$exception';
      }
      if (error != null) {
        _lastError = error;
      } else {
        try {
          final String? formError =
              await _flow.loadAndShowConsentFormIfRequired();
          if (formError != null) {
            _lastError = formError;
          }
        } catch (exception) {
          _lastError = '$exception';
        }
      }

      // Even when the update failed, a previously gathered consent may still
      // allow ad requests, so always refresh the UMP state.
      await _refreshConsentState();

      try {
        await _flow.initializeSdk();
      } catch (exception) {
        _lastError = '$exception';
        debugPrint('Mobile Ads SDK initialization failed: $exception');
      }
    } catch (exception) {
      _lastError = '$exception';
      debugPrint('Ads initialization failed: $exception');
    } finally {
      _initialized = true;
      _loading = false;
      _notify();
    }
  }

  /// Opens the UMP privacy options form and refreshes the consent state.
  Future<void> showPrivacyOptionsForm() async {
    if (!_supported) {
      return;
    }
    try {
      final String? error = await _flow.showPrivacyOptionsForm();
      if (error != null) {
        _lastError = error;
      }
    } catch (exception) {
      _lastError = '$exception';
      debugPrint('Privacy options form failed: $exception');
    }
    await _refreshConsentState();
    _notify();
  }

  Future<void> _refreshConsentState() async {
    if (!_supported) {
      return;
    }
    try {
      _canRequestAds = await _flow.canRequestAds();
    } catch (exception) {
      _lastError = '$exception';
      _canRequestAds = false;
    }
    try {
      _privacyOptionsRequired = await _flow.privacyOptionsRequired();
    } catch (exception) {
      _lastError = '$exception';
      _privacyOptionsRequired = false;
    }
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
