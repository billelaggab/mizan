import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/bill_result.dart';
import '../bill_formatter.dart';
import 'amount_row.dart';

/// Card listing taxes, duties and the final amount due.
class TotalsCard extends StatelessWidget {
  const TotalsCard({super.key, required this.result});

  final BillResult result;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final Locale locale = Localizations.localeOf(context);
    final BillFormatter fmt = BillFormatter(locale.languageCode);
    final String currency = l10n.currencyDa;
    final SupportAdjustment? support = result.support;
    final String rate = support == null
        ? ''
        : (support.rate * 100).round().toString();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            AmountRow(
              label: l10n.resultTotalHt,
              value: fmt.money(result.totalHt, currency),
            ),
            if (result.totalVat9 > 0)
              AmountRow(
                label: l10n.resultVat9,
                value: fmt.money(result.totalVat9, currency),
              ),
            if (result.totalVat19 > 0)
              AmountRow(
                label: l10n.resultVat19,
                value: fmt.money(result.totalVat19, currency),
              ),
            AmountRow(
              label: l10n.resultTotalTtc,
              value: fmt.money(result.grossTtc, currency),
            ),
            if (support != null)
              AmountRow(
                label: l10n.resultSupport(rate),
                value: fmt.deduction(support.amount, currency),
                valueColor: theme.colorScheme.primary,
              ),
            if (result.electricity != null)
              AmountRow(
                label: l10n.resultFixedDuty,
                value: fmt.money(result.fixedDuty, currency),
              ),
            AmountRow(
              label: l10n.resultHousingTax,
              value: fmt.money(result.housingTax, currency),
            ),
            const SizedBox(height: AppSpacing.xs),
            const Divider(),
            const SizedBox(height: AppSpacing.xs),
            AmountRow(
              label: l10n.resultNet,
              value: fmt.money(result.netTtc, currency),
              emphasized: true,
            ),
            AmountRow(
              label: l10n.resultStampDuty,
              value: fmt.money(result.stampDuty, currency),
            ),
            const SizedBox(height: AppSpacing.xs),
            const Divider(),
            const SizedBox(height: AppSpacing.xs),
            AmountRow(
              label: l10n.resultTotalDue,
              value: fmt.money(result.totalDue, currency),
              emphasized: true,
              valueColor: theme.colorScheme.primary,
            ),
          ],
        ),
      ),
    );
  }
}
