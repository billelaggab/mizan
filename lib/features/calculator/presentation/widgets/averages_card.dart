import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/bill_result.dart';
import '../../domain/money.dart';
import '../../domain/tariffs.dart';
import '../bill_formatter.dart';
import 'amount_row.dart';

/// Card with monthly estimate, daily averages and the transparency indicator.
class AveragesCard extends StatelessWidget {
  const AveragesCard({super.key, required this.result});

  final BillResult result;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final Locale locale = Localizations.localeOf(context);
    final BillFormatter fmt = BillFormatter(locale.languageCode);
    final String currency = l10n.currencyDa;

    final EnergyCharges? electricity = result.electricity;
    final EnergyCharges? gas = result.gas;
    final bool both = electricity != null && gas != null;
    final double monthlyEstimate = Money.round(
      result.totalDue / kBillingMonths,
    );
    final double transparency = Money.round(
      (electricity?.transparencyContribution ?? 0) +
          (gas?.transparencyContribution ?? 0),
    );

    String dailyLabel(String base, String energy) =>
        both ? '$energy · $base' : base;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(
                  Icons.insights_rounded,
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    l10n.resultAverages,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            AmountRow(
              label: l10n.resultMonthlyEstimate,
              value: fmt.money(monthlyEstimate, currency),
            ),
            if (electricity != null) ...<Widget>[
              AmountRow(
                label: dailyLabel(
                  l10n.resultDailyConsumption,
                  l10n.serviceElectricity,
                ),
                value: l10n.perDayKwh(
                  fmt.quantity(electricity.dailyConsumption),
                ),
              ),
              AmountRow(
                label: dailyLabel(
                  l10n.resultDailyCost,
                  l10n.serviceElectricity,
                ),
                value: fmt.money(electricity.dailyCost, currency),
              ),
            ],
            if (gas != null) ...<Widget>[
              AmountRow(
                label: dailyLabel(l10n.resultDailyConsumption, l10n.serviceGas),
                value: l10n.perDayTh(fmt.quantity(gas.dailyConsumption)),
              ),
              AmountRow(
                label: dailyLabel(l10n.resultDailyCost, l10n.serviceGas),
                value: fmt.money(gas.dailyCost, currency),
              ),
            ],
            AmountRow(
              label: l10n.resultTransparency,
              value: fmt.money(transparency, currency),
              small: true,
            ),
          ],
        ),
      ),
    );
  }
}
