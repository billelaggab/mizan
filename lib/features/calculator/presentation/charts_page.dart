import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_spacing.dart';
import '../data/history_controller.dart';
import '../data/history_scope.dart';
import '../domain/bill_history_entry.dart';
import '../domain/history_stats.dart';
import 'history_date.dart';
import 'widgets/energy_mix_chart.dart';
import 'widgets/monthly_spend_chart.dart';

/// Screen with spending charts computed from the saved bill history.
class ChartsPage extends StatelessWidget {
  const ChartsPage({super.key, this.now});

  /// Clock override for tests; defaults to [DateTime.now].
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final HistoryController history = HistoryScope.of(context);
    final List<BillHistoryEntry> entries = history.entries;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.chartsTitle)),
      body: entries.isEmpty
          ? const _EmptyCharts()
          : ListView(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.page,
                AppSpacing.sm,
                AppSpacing.page,
                AppSpacing.xl,
              ),
              children: <Widget>[
                MonthlySpendCard(
                  points: HistoryStats.monthlySpend(
                    entries,
                    now: now,
                    months: HistoryStats.defaultMonths,
                  ),
                  monthLabel: (DateTime month) =>
                      formatChartMonth(context, month),
                ),
                const SizedBox(height: AppSpacing.lg),
                EnergyMixCard(mix: HistoryStats.energyMix(entries)),
              ],
            ),
    );
  }
}

class _EmptyCharts extends StatelessWidget {
  const _EmptyCharts();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHigh,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.bar_chart_rounded,
                size: 36,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              l10n.chartsEmptyTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.chartsEmptyBody,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
