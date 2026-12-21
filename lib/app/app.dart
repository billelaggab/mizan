import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/ads/ads_controller.dart';
import '../core/ads/ads_scope.dart';
import '../core/l10n/generated/app_localizations.dart';
import '../core/localization/locale_controller.dart';
import '../core/localization/locale_scope.dart';
import '../core/localization/localization_delegates.dart';
import '../core/localization/supported_locales.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/font_controller.dart';
import '../core/theme/font_scope.dart';
import '../core/theme/theme_controller.dart';
import '../core/theme/theme_scope.dart';
import '../features/calculator/data/history_controller.dart';
import '../features/calculator/data/history_scope.dart';
import '../features/home/home_page.dart';

/// Root widget of the Mizan application.
class MizanApp extends StatefulWidget {
  const MizanApp({
    super.key,
    this.preferences,
    this.localeController,
    this.themeController,
    this.fontController,
    this.historyController,
    this.adsController,
    this.initializeAds = false,
  });

  /// Persistent storage used to remember the user's settings.
  final SharedPreferences? preferences;

  /// Optional pre-built controllers, mainly used by tests.
  final LocaleController? localeController;
  final ThemeController? themeController;
  final FontController? fontController;
  final HistoryController? historyController;
  final AdsController? adsController;

  /// Starts the UMP consent flow and initializes the Mobile Ads SDK.
  ///
  /// Enabled from `main.dart` so widget tests never touch the ads platform
  /// channels unless they explicitly opt in.
  final bool initializeAds;

  @override
  State<MizanApp> createState() => _MizanAppState();
}

class _MizanAppState extends State<MizanApp> {
  late final LocaleController _localeController =
      widget.localeController ??
      LocaleController(preferences: widget.preferences);

  late final ThemeController _themeController =
      widget.themeController ??
      ThemeController(preferences: widget.preferences);

  late final FontController _fontController =
      widget.fontController ?? FontController(preferences: widget.preferences);

  late final HistoryController _historyController =
      widget.historyController ??
      HistoryController(preferences: widget.preferences);

  late final AdsController _adsController =
      widget.adsController ?? AdsController();

  @override
  void initState() {
    super.initState();
    if (widget.initializeAds) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _adsController.initialize();
        }
      });
    }
  }

  @override
  void dispose() {
    // Only dispose the controllers we created ourselves.
    if (widget.localeController == null) {
      _localeController.dispose();
    }
    if (widget.themeController == null) {
      _themeController.dispose();
    }
    if (widget.fontController == null) {
      _fontController.dispose();
    }
    if (widget.historyController == null) {
      _historyController.dispose();
    }
    if (widget.adsController == null) {
      _adsController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AdsScope(
      controller: _adsController,
      child: HistoryScope(
        controller: _historyController,
        child: LocaleScope(
          controller: _localeController,
          child: ThemeScope(
            controller: _themeController,
            child: FontScope(
              controller: _fontController,
              child: ListenableBuilder(
                listenable: Listenable.merge(<Listenable>[
                  _localeController,
                  _themeController,
                  _fontController,
                ]),
                builder: (BuildContext context, Widget? _) {
                  return MaterialApp(
                    debugShowCheckedModeBanner: false,
                    onGenerateTitle: (BuildContext context) =>
                        AppLocalizations.of(context).appName,
                    locale: _localeController.value,
                    supportedLocales: kSupportedLocales,
                    localizationsDelegates: kLocalizationDelegates,
                    theme: AppTheme.light(_fontController.value),
                    darkTheme: AppTheme.dark(_fontController.value),
                    themeMode: _themeController.value,
                    home: const HomePage(),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
