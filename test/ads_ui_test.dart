import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mizan/app/app.dart';
import 'package:mizan/core/ads/ads_controller.dart';
import 'package:mizan/core/ads/consent_flow.dart';
import 'package:mizan/core/l10n/generated/app_localizations.dart';
import 'package:mizan/features/calculator/domain/bill_input.dart';
import 'package:mizan/features/calculator/domain/bill_result.dart';
import 'package:mizan/features/calculator/domain/bill_calculator.dart';
import 'package:mizan/features/calculator/domain/tariffs.dart';
import 'package:mizan/features/calculator/presentation/calculator_result_page.dart';
import 'package:mizan/features/home/widgets/service_card.dart';

class _FakeConsentFlow implements ConsentFlow {
  String? requestError;
  String? formError;
  String? privacyFormError;
  bool canRequestAdsValue = true;
  bool privacyOptionsRequiredValue = false;
  int requestCount = 0;
  int privacyFormCount = 0;
  int sdkCount = 0;

  @override
  Future<String?> requestConsentInfoUpdate() async {
    requestCount++;
    return requestError;
  }

  @override
  Future<String?> loadAndShowConsentFormIfRequired() async => formError;

  @override
  Future<bool> canRequestAds() async => canRequestAdsValue;

  @override
  Future<bool> privacyOptionsRequired() async =>
      privacyOptionsRequiredValue;

  @override
  Future<String?> showPrivacyOptionsForm() async {
    privacyFormCount++;
    return privacyFormError;
  }

  @override
  Future<void> initializeSdk() async {
    sdkCount++;
  }
}

Future<AppLocalizations> _localizations(String code) =>
    AppLocalizations.delegate.load(Locale(code));

Future<SharedPreferences> _prefs(String locale) async {
  SharedPreferences.setMockInitialValues(<String, Object>{
    'app.locale': locale,
  });
  return SharedPreferences.getInstance();
}

Future<void> _pumpApp(
  WidgetTester tester, {
  required SharedPreferences prefs,
  AdsController? adsController,
  bool initializeAds = false,
  Size size = const Size(1080, 5000),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    MizanApp(
      preferences: prefs,
      adsController: adsController,
      initializeAds: initializeAds,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('ads stay off and privacy options stay hidden without init', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester, prefs: await _prefs('en'));
    final AppLocalizations en = await _localizations('en');

    expect(find.byKey(const Key('privacy-options-button')), findsNothing);
    expect(find.byKey(const Key('ad-banner')), findsNothing);
    expect(find.text(en.advertisement), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('startup initializes ads and shows privacy options when required',
    (WidgetTester tester) async {
    final _FakeConsentFlow flow = _FakeConsentFlow()
      ..privacyOptionsRequiredValue = true;
    final AdsController controller = AdsController(
      consentFlow: flow,
      supported: true,
    );
    addTearDown(controller.dispose);

    await _pumpApp(
      tester,
      prefs: await _prefs('en'),
      adsController: controller,
      initializeAds: true,
    );
    final AppLocalizations en = await _localizations('en');

    expect(flow.requestCount, 1);
    expect(flow.sdkCount, 1);
    expect(controller.initialized, isTrue);
    expect(controller.canRequestAds, isTrue);
    expect(find.byKey(const Key('privacy-options-button')), findsOneWidget);
    expect(find.text(en.privacyOptions), findsOneWidget);

    final Finder button = find.byKey(const Key('privacy-options-button'));
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(flow.privacyFormCount, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('privacy options hide when UMP does not require them', (
    WidgetTester tester,
  ) async {
    final _FakeConsentFlow flow = _FakeConsentFlow()
      ..privacyOptionsRequiredValue = false;
    final AdsController controller = AdsController(
      consentFlow: flow,
      supported: true,
    );
    addTearDown(controller.dispose);

    await _pumpApp(
      tester,
      prefs: await _prefs('en'),
      adsController: controller,
      initializeAds: true,
    );

    expect(controller.initialized, isTrue);
    expect(find.byKey(const Key('privacy-options-button')), findsNothing);
    expect(find.byKey(const Key('ad-banner')), findsNothing);
  });

  testWidgets('privacy options are localized in Arabic with RTL layout', (
    WidgetTester tester,
  ) async {
    final _FakeConsentFlow flow = _FakeConsentFlow()
      ..privacyOptionsRequiredValue = true;
    final AdsController controller = AdsController(
      consentFlow: flow,
      supported: true,
    );
    addTearDown(controller.dispose);

    await _pumpApp(
      tester,
      prefs: await _prefs('ar'),
      adsController: controller,
      initializeAds: true,
    );
    final AppLocalizations ar = await _localizations('ar');

    final Finder button = find.byKey(const Key('privacy-options-button'));
    expect(button, findsOneWidget);
    expect(find.text(ar.privacyOptions), findsOneWidget);
    expect(
      Directionality.of(tester.element(button)),
      TextDirection.rtl,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('consent denied hides the banner on home and result screens', (
    WidgetTester tester,
  ) async {
    final _FakeConsentFlow flow = _FakeConsentFlow()
      ..canRequestAdsValue = false;
    final AdsController controller = AdsController(
      consentFlow: flow,
      supported: true,
    );
    addTearDown(controller.dispose);

    await _pumpApp(
      tester,
      prefs: await _prefs('en'),
      adsController: controller,
      initializeAds: true,
    );
    final AppLocalizations en = await _localizations('en');

    expect(controller.canRequestAds, isFalse);
    expect(find.byKey(const Key('ad-banner')), findsNothing);

    await tester.tap(find.widgetWithText(ServiceCard, en.serviceElectricity));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('electricity-kwh')), '200');
    await tester.tap(find.byKey(const Key('calculate-button')));
    await tester.pumpAndSettle();

    expect(find.text(en.resultTitle), findsOneWidget);
    expect(find.byKey(const Key('ad-banner')), findsNothing);
    expect(find.text(en.advertisement), findsNothing);
  });

  testWidgets('banner load failure never breaks the home or result screen', (
    WidgetTester tester,
  ) async {
    final _FakeConsentFlow flow = _FakeConsentFlow()
      ..canRequestAdsValue = true;
    final AdsController controller = AdsController(
      consentFlow: flow,
      supported: true,
    );
    addTearDown(controller.dispose);

    await _pumpApp(
      tester,
      prefs: await _prefs('en'),
      adsController: controller,
      initializeAds: true,
    );
    final AppLocalizations en = await _localizations('en');

    expect(controller.canRequestAds, isTrue);
    // No AdMob platform plugin is registered in widget tests, so the banner
    // request fails internally and the slot collapses without an exception.
    expect(find.byKey(const Key('ad-banner')), findsNothing);
    expect(tester.takeException(), isNull);

    final BillResult result = BillCalculator.calculate(
      BillInput(
        electricity: ElectricityInput.progressive(
          tariff: ElectricityTariff.progressive54M,
          pmd: 4,
          kwh: 200,
        ),
        usage: UsageCategory.household,
        location: BillingLocation.fromWilaya(wilayaCode: '16'),
      ),
    );
    final NavigatorState navigator = tester.state<NavigatorState>(
      find.byType(Navigator).first,
    );
    navigator.push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) =>
            CalculatorResultPage(result: result),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(en.resultTitle), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
