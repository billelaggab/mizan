import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/bill_calculator.dart';
import '../../domain/bill_history_entry.dart';
import '../../domain/bill_result.dart';
import '../bill_formatter.dart';
import '../history_date.dart';

/// Card summarizing one saved estimate, used on the home screen and in the
/// history list.
class HistoryCard extends StatelessWidget {
  const HistoryCard({
    super.key,
    required this.entry,
    required this.onTap,
    this.onDelete,
  });

  final BillHistoryEntry entry;
  final VoidCallback onTap;

  /// When provided, a delete icon button is shown in the trailing column.
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final Locale locale = Localizations.localeOf(context);
    final BillFormatter fmt = BillFormatter(locale.languageCode);
    final BillResult result = BillCalculator.calculate(entry.input);
    final bool hasElectricity = entry.input.electricity != null;
    final bool hasGas = entry.input.gas != null;

    final String title = switch ((hasElectricity, hasGas)) {
      (true, true) => l10n.energyBoth,
      (false, true) => l10n.serviceGas,
      _ => l10n.serviceElectricity,
    };
    final IconData icon = switch ((hasElectricity, hasGas)) {
      (true, true) => Icons.receipt_long_rounded,
      (false, true) => Icons.local_fire_department_rounded,
      _ => Icons.bolt_rounded,
    };
    final Color accent = switch ((hasElectricity, hasGas)) {
      (true, true) => theme.colorScheme.primary,
      (false, true) => AppColors.gas,
      _ => AppColors.electricity,
    };

    final List<String> usageParts = <String>[
      if (entry.input.electricity != null)
        '${fmt.quantity(entry.input.electricity!.consumptionKwh)} '
            '${l10n.unitKwh}',
      if (entry.input.gas != null)
        '${fmt.quantity(entry.input.gas!.cubicMeters)} ${l10n.unitM3}',
    ];

    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.card,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: <Widget>[
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Icon(icon, color: accent, size: 22),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      formatHistoryTimestamp(context, entry.createdAt),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      usageParts.join(' · '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    fmt.money(result.totalDue, l10n.currencyDa),
                    maxLines: 1,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (onDelete != null)
                    IconButton(
                      onPressed: onDelete,
                      icon: const Icon(Icons.delete_outline_rounded),
                      tooltip: l10n.historyDelete,
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
