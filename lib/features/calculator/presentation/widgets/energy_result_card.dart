import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/bill_result.dart';
import '../../domain/tariffs.dart';
import '../bill_formatter.dart';
import '../calculator_labels.dart';
import 'amount_row.dart';

/// Breakdown card for one energy (electricity or gas).
class EnergyResultCard extends StatelessWidget {
  const EnergyResultCard({super.key, required this.charges});

  final EnergyCharges charges;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final Locale locale = Localizations.localeOf(context);
    final BillFormatter fmt = BillFormatter(locale.languageCode);
    final String currency = l10n.currencyDa;

    final bool isElectricity = charges.kind == EnergyKind.electricity;
    final Color accent = isElectricity ? AppColors.electricity : AppColors.gas;
    final String unit = isElectricity ? l10n.unitKwh : l10n.unitTh;
    final String title = isElectricity
        ? l10n.serviceElectricity
        : l10n.serviceGas;
    final List<TariffLine> lines = charges.lines
        .where((TariffLine line) => line.quantity > 0)
        .toList();

    final String subtitle = isElectricity
        ? '${l10n.resultConsumption}: ${fmt.quantity(charges.consumption)} ${l10n.unitKwh}'
        : <String>[
            '${l10n.resultConsumption}: ${fmt.quantity(charges.consumption)} ${l10n.unitTh}', if (charges.cubicMeters != null)
              '${l10n.resultVolume}: ${fmt.quantity(charges.cubicMeters!)} ${l10n.unitM3}', if (charges.pcs != null)
              '${l10n.resultPcs}: ${fmt.quantity(charges.pcs!)} ${l10n.unitTh}/${l10n.unitM3}',
          ].join(' · ');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Icon(
                    isElectricity
                        ? Icons.bolt_rounded
                        : Icons.local_fire_department_rounded,
                    color: accent,
                    size: 22,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(title, style: theme.textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHigh,
                    borderRadius: AppRadius.pillBorder,
                  ),
                  child: Text(
                    charges.tariffLabel,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            const Divider(),
            if (lines.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                child: Text(
                  l10n.resultNoConsumption,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              )
            else
              for (final TariffLine line in lines)
                _LineTile(line: line, unit: unit),
            const Divider(),
            const SizedBox(height: AppSpacing.sm),
            AmountRow(
              label: l10n.resultConsumptionHt,
              value: fmt.money(charges.consumptionHt, currency),
            ),
            AmountRow(
              label: l10n.resultPrimeFixe,
              value: fmt.money(charges.primeFixeHt, currency),
            ),
            if (charges.totalVat9 > 0)
              AmountRow(
                label: l10n.resultVat9,
                value: fmt.money(charges.totalVat9, currency),
              ),
            if (charges.totalVat19 > 0)
              AmountRow(
                label: l10n.resultVat19,
                value: fmt.money(charges.totalVat19, currency),
              ),
            const SizedBox(height: AppSpacing.xs),
            const Divider(),
            const SizedBox(height: AppSpacing.xs),
            AmountRow(
              label: l10n.resultTotalTtc,
              value: fmt.money(charges.totalTtc, currency),
              emphasized: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _LineTile extends StatelessWidget {
  const _LineTile({required this.line, required this.unit});

  final TariffLine line;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final Locale locale = Localizations.localeOf(context);
    final BillFormatter fmt = BillFormatter(locale.languageCode);
    final bool mixedVat = line.ht9 > 0 && line.ht19 > 0;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.chargeSlot(line.slot),
                  style: theme.textTheme.labelLarge,
                ),
                const SizedBox(height: 2),
                Text(
                  '${fmt.quantity(line.quantity)} $unit × ${fmt.price(line.unitPrice)}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                if (mixedVat)
                  Text(
                    '${l10n.resultVat9}: ${fmt.amount(line.ht9)} · '
                    '${l10n.resultVat19}: ${fmt.amount(line.ht19)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            fmt.money(line.totalTtc, l10n.currencyDa),
            style: theme.textTheme.labelLarge,
          ),
        ],
      ),
    );
  }
}
