import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_spacing.dart';
import '../data/history_controller.dart';
import '../data/history_scope.dart';
import '../domain/bill_calculator.dart';
import '../domain/bill_history_entry.dart';
import 'calculator_result_page.dart';
import 'charts_page.dart';
import 'widgets/history_card.dart';

/// Screen listing every saved estimate, newest first.
class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final HistoryController history = HistoryScope.of(context);
    final List<BillHistoryEntry> entries = history.entries;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.historyTitle),
        actions: <Widget>[
          IconButton(
            onPressed: () => _openCharts(context),
            icon: const Icon(Icons.bar_chart_rounded),
            tooltip: l10n.chartsTitle,
          ),
          if (entries.isNotEmpty)
            IconButton(
              onPressed: () => _confirmClear(context, history),
              icon: const Icon(Icons.delete_sweep_rounded),
              tooltip: l10n.historyClearAll,
            ),
        ],
      ),
      body: entries.isEmpty
          ? const _EmptyHistory()
          : ListView.separated(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.page,
                AppSpacing.sm,
                AppSpacing.page,
                AppSpacing.xl,
              ),
              itemCount: entries.length,
              separatorBuilder: (BuildContext context, int index) =>
                  const SizedBox(height: AppSpacing.sm),
              itemBuilder: (BuildContext context, int index) {
                final BillHistoryEntry entry = entries[index];
                return HistoryCard(
                  key: ValueKey<String>('history-${entry.id}'),
                  entry: entry,
                  onTap: () => _openResult(context, entry),
                  onDelete: () => _delete(context, history, entry),
                );
              },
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

  void _openResult(BuildContext context, BillHistoryEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => CalculatorResultPage(
          result: BillCalculator.calculate(entry.input),
        ),
      ),
    );
  }

  Future<void> _delete(
    BuildContext context,
    HistoryController history,
    BillHistoryEntry entry,
  ) async {
    await history.remove(entry.id);
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).historyDeleted)),
    );
  }

  Future<void> _confirmClear(
    BuildContext context,
    HistoryController history,
  ) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(l10n.historyClearConfirmTitle),
          content: Text(l10n.historyClearConfirmBody),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.historyCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.historyClear),
            ),
          ],
        );
      },
    );
    if (confirmed ?? false) {
      await history.clear();
    }
  }
}

class _EmptyHistory extends StatelessWidget {
  const _EmptyHistory();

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
                Icons.history_rounded,
                size: 36,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              l10n.historyEmptyTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.historyEmptyBody,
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
