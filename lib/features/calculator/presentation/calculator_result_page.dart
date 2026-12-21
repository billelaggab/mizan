import 'package:material_ui/material_ui.dart';

import '../../../core/ads/widgets/ad_banner.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../core/theme/app_spacing.dart';
import '../domain/bill_result.dart';
import 'widgets/averages_card.dart';
import 'widgets/energy_result_card.dart';
import 'widgets/totals_card.dart';
import 'widgets/total_due_card.dart';

/// Screen showing the full estimated bill breakdown.
class CalculatorResultPage extends StatelessWidget {
  const CalculatorResultPage({super.key, required this.result});

  final BillResult result;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final EnergyCharges? electricity = result.electricity;
    final EnergyCharges? gas = result.gas;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.resultTitle)),
      body: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.page,
          AppSpacing.sm,
          AppSpacing.page,
          AppSpacing.xxl,
        ),
        children: <Widget>[
          TotalDueCard(result: result),
          if (electricity != null) ...<Widget>[
            const SizedBox(height: AppSpacing.lg),
            EnergyResultCard(charges: electricity),
          ],
          if (gas != null) ...<Widget>[
            const SizedBox(height: AppSpacing.lg),
            EnergyResultCard(charges: gas),
          ],
          const SizedBox(height: AppSpacing.lg),
          TotalsCard(result: result),
          const SizedBox(height: AppSpacing.lg),
          AveragesCard(result: result),
          const SizedBox(height: AppSpacing.lg),
          const _ResultDisclaimer(),
          const SizedBox(height: AppSpacing.lg),
          const AdBanner(),
        ],
      ),
    );
  }
}

class _ResultDisclaimer extends StatelessWidget {
  const _ResultDisclaimer();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: AppRadius.card,
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(
            Icons.info_outline_rounded,
            color: theme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          const SizedBox(width: AppSpacing.md),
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
    );
  }
}
