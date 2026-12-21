import 'package:material_ui/material_ui.dart';

import '../../core/ads/ads_controller.dart';
import '../../core/ads/ads_scope.dart';
import '../../core/ads/widgets/ad_banner.dart';
import '../../core/app_info.dart';
import '../../core/legal/privacy_policy_page.dart';
import '../../core/l10n/generated/app_localizations.dart';
import '../../core/localization/locale_controller.dart';
import '../../core/localization/locale_scope.dart';
import '../../core/localization/supported_locales.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_font.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/font_controller.dart';
import '../../core/theme/font_scope.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/theme/theme_scope.dart';
import '../../core/widgets/brand_mark.dart';
import '../../core/widgets/choice_menu_button.dart';
import '../calculator/data/history_controller.dart';
import '../calculator/data/history_scope.dart';
import '../calculator/domain/bill_calculator.dart';
import '../calculator/domain/bill_history_entry.dart';
import '../calculator/domain/tariffs.dart';
import '../calculator/presentation/calculator_page.dart';
import '../calculator/presentation/calculator_result_page.dart';
import '../calculator/presentation/charts_page.dart';
import '../calculator/presentation/history_page.dart';
import '../calculator/presentation/widgets/history_card.dart';
import 'widgets/hero_banner.dart';
import 'widgets/service_card.dart';

/// Landing screen: brand header, calculators grid and settings shortcuts.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const String _systemLanguageCode = 'system';

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final LocaleController localeController = LocaleScope.of(context);
    final ThemeController themeController = ThemeScope.of(context);
    final FontController fontController = FontScope.of(context);
    final HistoryController historyController = HistoryScope.of(context);
    final AdsController adsController = AdsScope.of(context);
    final List<BillHistoryEntry> recentHistory = historyController.entries
        .take(3)
        .toList();

    final List<_ServiceSpec> services = <_ServiceSpec>[
      _ServiceSpec(
        icon: Icons.bolt_rounded,
        color: AppColors.electricity,
        title: l10n.serviceElectricity,
        description: l10n.serviceElectricityDescription,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (BuildContext context) =>
                  const CalculatorPage(initialKind: EnergyKind.electricity),
            ),
          );
        },
      ),
      _ServiceSpec(
        icon: Icons.local_fire_department_rounded,
        color: AppColors.gas,
        title: l10n.serviceGas,
        description: l10n.serviceGasDescription,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (BuildContext context) =>
                  const CalculatorPage(initialKind: EnergyKind.gas),
            ),
          );
        },
      ),
      _ServiceSpec(
        icon: Icons.water_drop_rounded,
        color: AppColors.water,
        title: l10n.serviceWater,
        description: l10n.serviceWaterDescription,
        badge: l10n.comingSoon,
      ),
      _ServiceSpec(
        icon: Icons.account_balance_wallet_rounded,
        color: AppColors.salary,
        title: l10n.serviceSalary,
        description: l10n.serviceSalaryDescription,
        badge: l10n.comingSoon,
      ),
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            pinned: true,
            titleSpacing: AppSpacing.page,
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const BrandMark(size: 32),
                const SizedBox(width: AppSpacing.sm),
                Flexible(child: Text(l10n.appName)),
              ],
            ),
            actions: <Widget>[
              ChoiceMenuButton<ThemeMode>(
                icon: switch (themeController.value) {
                  ThemeMode.light => Icons.light_mode_rounded,
                  ThemeMode.dark => Icons.dark_mode_rounded,
                  ThemeMode.system => Icons.brightness_auto_rounded,
                },
                tooltip: l10n.themeLabel,
                selectedValue: themeController.value,
                onSelected: themeController.select,
                items: <ChoiceMenuItem<ThemeMode>>[
                  ChoiceMenuItem<ThemeMode>(
                    value: ThemeMode.system,
                    label: l10n.themeSystem,
                  ),
                  ChoiceMenuItem<ThemeMode>(
                    value: ThemeMode.light,
                    label: l10n.themeLight,
                  ),
                  ChoiceMenuItem<ThemeMode>(
                    value: ThemeMode.dark,
                    label: l10n.themeDark,
                  ),
                ],
              ),
              ChoiceMenuButton<AppFont>(
                icon: Icons.text_format_rounded,
                tooltip: l10n.fontLabel,
                selectedValue: fontController.value,
                onSelected: fontController.select,
                items: <ChoiceMenuItem<AppFont>>[
                  for (final AppFont font in AppFont.values)
                    ChoiceMenuItem<AppFont>(value: font, label: font.label),
                ],
              ),
              ChoiceMenuButton<String>(
                icon: Icons.translate_rounded,
                tooltip: l10n.languageLabel,
                selectedValue:
                    localeController.value?.languageCode ?? _systemLanguageCode,
                onSelected: (String code) => localeController.select(
                  code == _systemLanguageCode ? null : Locale(code),
                ),
                items: <ChoiceMenuItem<String>>[
                  for (final Locale locale in kSupportedLocales)
                    ChoiceMenuItem<String>(
                      value: locale.languageCode,
                      label:
                          kLocaleNativeNames[locale.languageCode] ??
                          locale.languageCode,
                    ),
                  ChoiceMenuItem<String>(
                    value: _systemLanguageCode,
                    label: l10n.languageSystem,
                  ),
                ],
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.page,
              AppSpacing.sm,
              AppSpacing.page,
              AppSpacing.xxl,
            ),
            sliver: SliverList.list(
              children: <Widget>[
                HeroBanner(title: l10n.appName, subtitle: l10n.appTagline),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  l10n.homeSectionServices,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.md),
                _ServiceGrid(services: services),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.historyRecent,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    if (historyController.entries.isNotEmpty)
                      TextButton(
                        onPressed: () => _openHistory(context),
                        child: Text(l10n.historyViewAll),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                if (recentHistory.isEmpty)
                  _EmptyHistoryCard(
                    title: l10n.historyEmptyTitle,
                    body: l10n.historyEmptyBody,
                  )
                else
                  for (final BillHistoryEntry entry in recentHistory)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: HistoryCard(
                        key: ValueKey<String>('recent-${entry.id}'),
                        entry: entry,
                        onTap: () => _openHistoryResult(context, entry),
                      ),
                    ),
                const SizedBox(height: AppSpacing.xl),
                _ChartsEntryCard(onTap: () => _openCharts(context)),
                const SizedBox(height: AppSpacing.xl),
                _DisclaimerCard(text: l10n.disclaimerShort),
                const SizedBox(height: AppSpacing.lg),
                Center(
                  child: Text(
                    l10n.versionLabel(kAppVersion),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: <Widget>[
                    TextButton.icon(
                      key: const Key('privacy-policy-button'),
                      onPressed: () => _openPrivacyPolicy(context),
                      icon: const Icon(Icons.policy_outlined, size: 18),
                      label: Text(l10n.privacyPolicyTitle),
                    ),
                    if (adsController.privacyOptionsRequired)
                      TextButton.icon(
                        key: const Key('privacy-options-button'),
                        onPressed: () => _showPrivacyOptions(context),
                        icon: const Icon(Icons.privacy_tip_outlined, size: 18),
                        label: Text(l10n.privacyOptions),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                const AdBanner(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showPrivacyOptions(BuildContext context) {
    return AdsScope.read(context).showPrivacyOptionsForm();
  }

  void _openPrivacyPolicy(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const PrivacyPolicyPage(),
      ),
    );
  }

  void _openHistory(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const HistoryPage(),
      ),
    );
  }

  void _openCharts(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const ChartsPage(),
      ),
    );
  }

  void _openHistoryResult(BuildContext context, BillHistoryEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) =>
            CalculatorResultPage(result: BillCalculator.calculate(entry.input)),
      ),
    );
  }
}

/// Card opening the spending charts screen.
class _ChartsEntryCard extends StatelessWidget {
  const _ChartsEntryCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.card,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: <Widget>[
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Icon(
                  Icons.bar_chart_rounded,
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(l10n.chartsTitle, style: theme.textTheme.titleSmall),
                    const SizedBox(height: 2),
                    Text(
                      l10n.chartsSubtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Icon(
                Icons.chevron_right_rounded,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Compact placeholder shown on the home screen before the first estimate.
class _EmptyHistoryCard extends StatelessWidget {
  const _EmptyHistoryCard({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: AppRadius.card,
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        children: <Widget>[
          Icon(
            Icons.history_rounded,
            color: theme.colorScheme.onSurfaceVariant,
            size: 22,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(title, style: theme.textTheme.titleSmall),
                const SizedBox(height: 2),
                Text(
                  body,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Immutable description of one calculator card.
class _ServiceSpec {
  const _ServiceSpec({
    required this.icon,
    required this.color,
    required this.title,
    required this.description,
    this.badge,
    this.onTap,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String description;
  final String? badge;
  final VoidCallback? onTap;
}

/// Two-column grid of service cards, built from rows so the height stays
/// deterministic on every screen size.
class _ServiceGrid extends StatelessWidget {
  const _ServiceGrid({required this.services});

  final List<_ServiceSpec> services;

  static const double _cardHeight = 168;

  @override
  Widget build(BuildContext context) {
    final List<Widget> rows = <Widget>[];

    for (int i = 0; i < services.length; i += 2) {
      final _ServiceSpec first = services[i];
      final _ServiceSpec? second = i + 1 < services.length
          ? services[i + 1]
          : null;

      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: Row(
            children: <Widget>[
              Expanded(child: _cell(first)),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: second == null ? const SizedBox.shrink() : _cell(second),
              ),
            ],
          ),
        ),
      );
    }

    return Column(children: rows);
  }

  Widget _cell(_ServiceSpec spec) {
    return SizedBox(
      height: _cardHeight,
      child: ServiceCard(
        icon: spec.icon,
        color: spec.color,
        title: spec.title,
        description: spec.description,
        badge: spec.badge,
        onTap: spec.onTap,
      ),
    );
  }
}

/// Small informational banner used for the legal disclaimer.
class _DisclaimerCard extends StatelessWidget {
  const _DisclaimerCard({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: AppRadius.card,
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        children: <Widget>[
          Icon(
            Icons.info_outline_rounded,
            color: theme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
