import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mizan/core/ads/ad_config.dart';
import 'package:mizan/core/ads/ads_controller.dart';
import 'package:mizan/core/ads/consent_flow.dart';

class _FakeConsentFlow implements ConsentFlow {
  String? requestError;
  String? formError;
  String? privacyFormError;
  bool canRequestAdsValue = true;
  bool privacyOptionsRequiredValue = false;
  Object? requestThrow;
  Object? formThrow;
  Object? privacyThrow;
  Object? sdkThrow;
  Completer<String?>? requestCompleter;

  int requestCount = 0;
  int formCount = 0;
  int canRequestCount = 0;
  int privacyRequirementCount = 0;
  int privacyFormCount = 0;
  int sdkCount = 0;

  @override
  Future<String?> requestConsentInfoUpdate() async {
    requestCount++;
    if (requestThrow != null) {
      throw requestThrow!;
    }
    if (requestCompleter != null) {
      return requestCompleter!.future;
    }
    return requestError;
  }

  @override
  Future<String?> loadAndShowConsentFormIfRequired() async {
    formCount++;
    if (formThrow != null) {
      throw formThrow!;
    }
    return formError;
  }

  @override
  Future<bool> canRequestAds() async {
    canRequestCount++;
    return canRequestAdsValue;
  }

  @override
  Future<bool> privacyOptionsRequired() async {
    privacyRequirementCount++;
    return privacyOptionsRequiredValue;
  }

  @override
  Future<String?> showPrivacyOptionsForm() async {
    privacyFormCount++;
    if (privacyThrow != null) {
      throw privacyThrow!;
    }
    return privacyFormError;
  }

  @override
  Future<void> initializeSdk() async {
    sdkCount++;
    if (sdkThrow != null) {
      throw sdkThrow!;
    }
  }
}

void main() {
  group('AdConfig', () {
    test('uses Google test IDs by default', () {
      expect(
        AdConfig.testAndroidAppId,
        'ca-app-pub-3940256099942544~3347511713',
      );
      expect(
        AdConfig.testAndroidBannerAdUnitId,
        'ca-app-pub-3940256099942544/9214589741',
      );
      expect(AdConfig.bannerAdUnitId, AdConfig.testAndroidBannerAdUnitId);
      expect(AdConfig.usingTestAds, isTrue);
    });

    test('is supported on Android and unsupported on other platforms', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      expect(AdConfig.isSupported, isTrue);
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      expect(AdConfig.isSupported, isFalse);
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      expect(AdConfig.isSupported, isFalse);
      debugDefaultTargetPlatformOverride = null;
    });
  });

  group('AdsController', () {
    test('starts disabled until initialized', () {
      final _FakeConsentFlow flow = _FakeConsentFlow();
      final AdsController controller = AdsController(
        consentFlow: flow,
        supported: true,
      );
      addTearDown(controller.dispose);

      expect(controller.initialized, isFalse);
      expect(controller.canRequestAds, isFalse);
      expect(controller.privacyOptionsRequired, isFalse);
      expect(controller.loading, isFalse);
      expect(controller.lastError, isNull);
      expect(controller.supported, isTrue);
      expect(flow.requestCount, 0);
    });

    test('gathers consent, initializes the SDK and enables ads', () async {
      final _FakeConsentFlow flow = _FakeConsentFlow()
        ..privacyOptionsRequiredValue = true;
      final AdsController controller = AdsController(
        consentFlow: flow,
        supported: true,
      );
      addTearDown(controller.dispose);

      await controller.initialize();

      expect(controller.initialized, isTrue);
      expect(controller.loading, isFalse);
      expect(controller.canRequestAds, isTrue);
      expect(controller.privacyOptionsRequired, isTrue);
      expect(controller.lastError, isNull);
      expect(flow.requestCount, 1);
      expect(flow.formCount, 1);
      expect(flow.canRequestCount, 1);
      expect(flow.privacyRequirementCount, 1);
      expect(flow.sdkCount, 1);
    });

    test('initializes only once even with concurrent calls', () async {
      final Completer<String?> completer = Completer<String?>();
      final _FakeConsentFlow flow = _FakeConsentFlow()
        ..requestCompleter = completer;
      final AdsController controller = AdsController(
        consentFlow: flow,
        supported: true,
      );
      addTearDown(controller.dispose);

      final Future<void> first = controller.initialize();
      final Future<void> second = controller.initialize();
      expect(controller.loading, isTrue);
      expect(controller.canRequestAds, isFalse);

      completer.complete(null);
      await Future.wait(<Future<void>>[first, second]);
      await controller.initialize();

      expect(flow.requestCount, 1);
      expect(flow.sdkCount, 1);
      expect(controller.loading, isFalse);
      expect(controller.canRequestAds, isTrue);
    });

    test('keeps ads disabled when UMP does not allow ad requests', () async {
      final _FakeConsentFlow flow = _FakeConsentFlow()
        ..canRequestAdsValue = false
        ..formError = 'Form unavailable';
      final AdsController controller = AdsController(
        consentFlow: flow,
        supported: true,
      );
      addTearDown(controller.dispose);

      await controller.initialize();

      expect(controller.initialized, isTrue);
      expect(controller.canRequestAds, isFalse);
      expect(controller.lastError, 'Form unavailable');
      expect(flow.sdkCount, 1);
      expect(flow.canRequestCount, 1);
    });

    test('consent update failure still refreshes previously granted consent',
        () async {
      final _FakeConsentFlow flow = _FakeConsentFlow()
        ..requestError = 'Network error'
        ..canRequestAdsValue = true;
      final AdsController controller = AdsController(
        consentFlow: flow,
        supported: true,
      );
      addTearDown(controller.dispose);

      await controller.initialize();

      expect(flow.formCount, 0);
      expect(controller.canRequestAds, isTrue);
      expect(controller.lastError, 'Network error');
      expect(flow.sdkCount, 1);
    });

    test('consent update failure without prior consent keeps ads off',
        () async {
      final _FakeConsentFlow flow = _FakeConsentFlow()
        ..requestError = 'Network error'
        ..canRequestAdsValue = false;
      final AdsController controller = AdsController(
        consentFlow: flow,
        supported: true,
      );
      addTearDown(controller.dispose);

      await controller.initialize();

      expect(controller.initialized, isTrue);
      expect(controller.canRequestAds, isFalse);
      expect(controller.lastError, 'Network error');
    });

    test('exceptions from consent and SDK are caught', () async {
      final _FakeConsentFlow flow = _FakeConsentFlow()
        ..canRequestAdsValue = false
        ..requestThrow = StateError('channel missing')
        ..sdkThrow = StateError('sdk failed');
      final AdsController controller = AdsController(
        consentFlow: flow,
        supported: true,
      );
      addTearDown(controller.dispose);

      await controller.initialize();

      expect(flow.formCount, 0);
      expect(controller.initialized, isTrue);
      expect(controller.canRequestAds, isFalse);
      expect(controller.lastError, isNotNull);
      expect(controller.loading, isFalse);
    });

    test('form presentation exception is caught and ads stay off', () async {
      final _FakeConsentFlow flow = _FakeConsentFlow()
        ..formThrow = StateError('form failed')
        ..canRequestAdsValue = false;
      final AdsController controller = AdsController(
        consentFlow: flow,
        supported: true,
      );
      addTearDown(controller.dispose);

      await controller.initialize();

      expect(flow.formCount, 1);
      expect(controller.initialized, isTrue);
      expect(controller.canRequestAds, isFalse);
      expect(controller.lastError, contains('form failed'));
    });

    test('privacy options form refreshes consent state', () async {
      final _FakeConsentFlow flow = _FakeConsentFlow()
        ..privacyOptionsRequiredValue = true;
      final AdsController controller = AdsController(
        consentFlow: flow,
        supported: true,
      );
      addTearDown(controller.dispose);
      await controller.initialize();
      expect(controller.privacyOptionsRequired, isTrue);
      expect(controller.canRequestAds, isTrue);

      flow
        ..privacyOptionsRequiredValue = false
        ..canRequestAdsValue = false;
      await controller.showPrivacyOptionsForm();

      expect(flow.privacyFormCount, 1);
      expect(controller.privacyOptionsRequired, isFalse);
      expect(controller.canRequestAds, isFalse);
      expect(controller.lastError, isNull);
    });

    test('privacy options errors are recorded, not thrown', () async {
      final _FakeConsentFlow flow = _FakeConsentFlow()
        ..privacyFormError = 'Form dismissed';
      final AdsController controller = AdsController(
        consentFlow: flow,
        supported: true,
      );
      addTearDown(controller.dispose);
      await controller.initialize();

      await controller.showPrivacyOptionsForm();
      expect(controller.lastError, 'Form dismissed');

      flow.privacyThrow = StateError('unavailable');
      await controller.showPrivacyOptionsForm();
      expect(controller.lastError, contains('unavailable'));
    });

    test('does nothing on unsupported platforms', () async {
      final _FakeConsentFlow flow = _FakeConsentFlow();
      final AdsController controller = AdsController(
        consentFlow: flow,
        supported: false,
      );
      addTearDown(controller.dispose);

      await controller.initialize();
      await controller.showPrivacyOptionsForm();

      expect(controller.supported, isFalse);
      expect(controller.initialized, isTrue);
      expect(controller.canRequestAds, isFalse);
      expect(controller.privacyOptionsRequired, isFalse);
      expect(flow.requestCount, 0);
      expect(flow.sdkCount, 0);
      expect(flow.privacyFormCount, 0);
    });

    test('notifies safely when disposed during initialization', () async {
      final Completer<String?> completer = Completer<String?>();
      final _FakeConsentFlow flow = _FakeConsentFlow()
        ..requestCompleter = completer;
      final AdsController controller = AdsController(
        consentFlow: flow,
        supported: true,
      );

      final Future<void> pending = controller.initialize();
      controller.dispose();
      completer.complete(null);
      await pending;
      expect(flow.sdkCount, 1);
    });
  });
}
