import 'package:material_ui/material_ui.dart';

import '../../core/app_info.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/localization/locale_controller.dart';
import '../../core/localization/locale_scope.dart';
import '../../core/localization/supported_locales.dart';

/// Temporary landing screen.
///
/// It already exercises localisation, RTL layout and language switching; the
/// real home experience replaces it once the calculators are implemented.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appName),
        actions: <Widget>[
          _LanguageButton(
            tooltip: l10n.languageLabel,
            systemLabel: l10n.languageSystem,
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Icon(
                      Icons.balance_rounded,
                      size: 48,
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.appName,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.appTagline,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Card(
                    elevation: 0,
                    color: theme.colorScheme.surfaceContainerHighest,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: <Widget>[
                          Icon(
                            Icons.info_outline_rounded,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              l10n.disclaimerShort,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.versionLabel(kAppVersion),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// App-bar action that lets the user pick the app language.
class _LanguageButton extends StatelessWidget {
  const _LanguageButton({required this.tooltip, required this.systemLabel});

  final String tooltip;
  final String systemLabel;

  static const String _systemCode = 'system';

  @override
  Widget build(BuildContext context) {
    final LocaleController controller = LocaleScope.of(context);
    final String selectedCode = controller.value?.languageCode ?? _systemCode;

    return PopupMenuButton<String>(
      tooltip: tooltip,
      icon: const Icon(Icons.translate_rounded),
      initialValue: selectedCode,
      onSelected: (String code) {
        controller.select(code == _systemCode ? null : Locale(code));
      },
      itemBuilder: (BuildContext context) {
        return <PopupMenuEntry<String>>[
          for (final Locale locale in kSupportedLocales)
            _languageItem(
              code: locale.languageCode,
              label: kLocaleNativeNames[locale.languageCode] ??
                  locale.languageCode,
              selected: selectedCode == locale.languageCode,
            ),
          const PopupMenuDivider(),
          _languageItem(
            code: _systemCode,
            label: systemLabel,
            selected: selectedCode == _systemCode,
          ),
        ];
      },
    );
  }

  PopupMenuItem<String> _languageItem({
    required String code,
    required String label,
    required bool selected,
  }) {
    return PopupMenuItem<String>(
      value: code,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(
            width: 24,
            child: selected
                ? const Icon(Icons.check_rounded, size: 18)
                : null,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
