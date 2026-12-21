import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/history_stats.dart';
import '../../domain/money.dart';
import '../bill_formatter.dart';

/// Card with a grouped bar chart of estimated electricity and gas spending
/// over the last months.
class MonthlySpendCard extends StatelessWidget {
  const MonthlySpendCard({
    super.key,
    required this.points,
    required this.monthLabel,
  });

  /// Monthly buckets ordered oldest first.
  final List<MonthlySpend> points;

  /// Formats the x-axis label of a month.
  final String Function(DateTime month) monthLabel;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final Locale locale = Localizations.localeOf(context);
    final BillFormatter fmt = BillFormatter(locale.languageCode);
    final String currency = l10n.currencyDa;

    final bool hasData = points.any((MonthlySpend p) => p.total > 0);
    double maxValue = 0;
    double sumTotal = 0;
    for (final MonthlySpend p in points) {
      maxValue = math.max(maxValue, math.max(p.electricity, p.gas));
      sumTotal += p.total;
    }
    final double total = Money.round(sumTotal);
    final double average = points.isEmpty
        ? 0
        : Money.round(total / points.length);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: AppRadius.card,
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(l10n.chartsMonthlyTitle, style: theme.textTheme.titleMedium),
          const SizedBox(height: 2),
          Text(
            l10n.chartsMonthlySubtitle,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          if (!hasData) ...<Widget>[
            const SizedBox(height: AppSpacing.lg),
            Text(
              l10n.chartsNoRecent,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ] else ...<Widget>[
            const SizedBox(height: AppSpacing.md),
            const _Legend(),
            const SizedBox(height: AppSpacing.md),
            Semantics(
              label:
                  '${l10n.chartsMonthlyTitle} — '
                  '${l10n.chartsMonthlyTotal}: ${fmt.money(total, currency)}, '
                  '${l10n.chartsMonthlyAverage}: ${fmt.money(average, currency)}',
              child: SizedBox(
                key: const Key('monthly-spend-chart'),
                height: 184,
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    const double labelArea = 24;
                    final double barArea = math.max(
                      0,
                      constraints.maxHeight - labelArea,
                    );
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        for (final MonthlySpend point in points)
                          Expanded(
                            child: _MonthColumn(
                              point: point,
                              maxValue: maxValue,
                              barArea: barArea,
                              label: monthLabel(point.month),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Divider(
              height: 1,
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.7),
            ),
            const SizedBox(height: AppSpacing.md),
            _SummaryRow(
              label: l10n.chartsMonthlyTotal,
              value: fmt.money(total, currency),
            ),
            const SizedBox(height: AppSpacing.xs),
            _SummaryRow(
              label: l10n.chartsMonthlyAverage,
              value: fmt.money(average, currency),
            ),
          ],
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Wrap(
      spacing: AppSpacing.lg,
      runSpacing: AppSpacing.xs,
      children: <Widget>[
        _LegendItem(color: AppColors.electricity, label: l10n.serviceElectricity),
        _LegendItem(color: AppColors.gas, label: l10n.serviceGas),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: AppSpacing.xs + 2),
        Text(label, style: theme.textTheme.labelMedium),
      ],
    );
  }
}

class _MonthColumn extends StatelessWidget {
  const _MonthColumn({
    required this.point,
    required this.maxValue,
    required this.barArea,
    required this.label,
  });

  final MonthlySpend point;
  final double maxValue;
  final double barArea;
  final String label;

  double _height(double value) {
    if (maxValue <= 0 || value <= 0) {
      return 0;
    }
    final double ratio = (value / maxValue).clamp(0.0, 1.0);
    return math.max(3, ratio * barArea);
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(
          height: barArea,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: <Widget>[
              Positioned(
                top: 0,
                left: 2,
                right: 2,
                child: Container(
                  height: 1,
                  color: theme.colorScheme.outlineVariant.withValues(
                    alpha: 0.45,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  _bar(_height(point.electricity), AppColors.electricity),
                  const SizedBox(width: 3),
                  _bar(_height(point.gas), AppColors.gas),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: 18,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              maxLines: 1,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _bar(double height, Color color) {
    return Container(
      width: 9,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(3)),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Text(
          value,
          style: theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
