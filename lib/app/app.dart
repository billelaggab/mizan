import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/l10n/generated/app_localizations.dart';
import '../core/localization/locale_controller.dart';
import '../core/localization/locale_scope.dart';
import '../core/localization/localization_delegates.dart';
import '../core/localization/supported_locales.dart';
import '../features/home/home_page.dart';

/// Root widget of the Mizan application.
class MizanApp extends StatefulWidget {
  const MizanApp({super.key, this.preferences, this.localeController});

  /// Persistent storage used to remember the selected language.
  final SharedPreferences? preferences;

  /// Optional pre-built controller, mainly used by tests.
  final LocaleController? localeController;

  /// Brand seed colour. Full design tokens are introduced in the design system
  /// step.
  static const Color brandSeed = Color(0xFF0B7A5A);

  @override
  State<MizanApp> createState() => _MizanAppState();
}

class _MizanAppState extends State<MizanApp> {
  late final LocaleController _localeController =
      widget.localeController ??
      LocaleController(preferences: widget.preferences);

  @override
  void dispose() {
    // Only dispose the controller we created ourselves.
    if (widget.localeController == null) {
      _localeController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: MizanApp.brandSeed,
    );

    return LocaleScope(
      controller: _localeController,
      child: ListenableBuilder(
        listenable: _localeController,
        builder: (BuildContext context, Widget? _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (BuildContext context) =>
                AppLocalizations.of(context).appName,
            locale: _localeController.value,
            supportedLocales: kSupportedLocales,
            localizationsDelegates: kLocalizationDelegates,
            theme: ThemeData(colorScheme: colorScheme),
            home: const HomePage(),
          );
        },
      ),
    );
  }
}
