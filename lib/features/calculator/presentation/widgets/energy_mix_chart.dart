import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/history_stats.dart';
import '../bill_formatter.dart';

/// Card with a donut chart showing how estimated spending splits between
/// electricity and gas.
class EnergyMixCard extends StatelessWidget {
  const EnergyMixCard({super.key, required this.mix});

  final EnergyMix mix;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final Locale locale = Localizations.localeOf(context);
    final BillFormatter fmt = BillFormatter(locale.languageCode);
    final String currency = l10n.currencyDa;
    final bool hasData = mix.total > 0;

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
          Text(l10n.chartsEnergyMixTitle, style: theme.textTheme.titleMedium),
          const SizedBox(height: 2),
          Text(
            l10n.chartsEnergyMixSubtitle,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          if (!hasData)
            Text(
              l10n.chartsEmptyTitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            )
          else
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final String elecPercent = _percent(fmt, mix.electricityShare);
                final String gasPercent = _percent(fmt, mix.gasShare);
                final String semanticsLabel =
                    '${l10n.chartsEnergyMixTitle} — '
                    '${l10n.serviceElectricity}: ${fmt.money(mix.electricity, currency)} ($elecPercent), '
                    '${l10n.serviceGas}: ${fmt.money(mix.gas, currency)} ($gasPercent)';

                final Widget chart = Semantics(
                  label: semanticsLabel,
                  child: SizedBox(
                    key: const Key('energy-mix-chart'),
                    width: 124,
                    height: 124,
                    child: Stack(
                      alignment: Alignment.center,
                      children: <Widget>[
                        CustomPaint(
                          size: const Size.square(124),
                          painter: _DonutPainter(
                            electricity: mix.electricity,
                            gas: mix.gas,
                            electricityColor: AppColors.electricity,
                            gasColor: AppColors.gas,
                            trackColor:
                                theme.colorScheme.surfaceContainerHighest,
                            strokeWidth: 16,
                          ),
                        ),
                        SizedBox(
                          width: 82,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Text(
                                l10n.chartsTotal,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              const SizedBox(height: 2),
                              FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  fmt.money(mix.total, currency),
                                  maxLines: 1,
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );

                final Widget legend = Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    _MixRow(
                      color: AppColors.electricity,
                      label: l10n.serviceElectricity,
                      amount: fmt.money(mix.electricity, currency),
                      percent: elecPercent,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _MixRow(
                      color: AppColors.gas,
                      label: l10n.serviceGas,
                      amount: fmt.money(mix.gas, currency),
                      percent: gasPercent,
                    ),
                  ],
                );

                if (constraints.maxWidth < 300) {
                  return Column(
                    children: <Widget>[
                      Center(child: chart),
                      const SizedBox(height: AppSpacing.lg),
                      legend,
                    ],
                  );
                }
                return Row(
                  children: <Widget>[
                    chart,
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(child: legend),
                  ],
                );
              },
            ),
        ],
      ),
    );
  }

  static String _percent(BillFormatter fmt, double share) =>
      '\u2066${fmt.quantity(share * 100)}%\u2069';
}

class _MixRow extends StatelessWidget {
  const _MixRow({
    required this.color,
    required this.label,
    required this.amount,
    required this.percent,
  });

  final Color color;
  final String label;
  final String amount;
  final String percent;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Row(
      children: <Widget>[
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium,
              ),
              const SizedBox(height: 2),
              Text(
                amount,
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
        Text(
          percent,
          style: theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _DonutPainter extends CustomPainter {
  const _DonutPainter({
    required this.electricity,
    required this.gas,
    required this.electricityColor,
    required this.gasColor,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double electricity;
  final double gas;
  final Color electricityColor;
  final Color gasColor;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = size.center(Offset.zero);
    final double radius =
        (math.min(size.width, size.height) - strokeWidth) / 2;
    final Rect rect = Rect.fromCircle(center: center, radius: radius);
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    canvas.drawCircle(center, radius, paint..color = trackColor);

    final double total = electricity + gas;
    if (total <= 0) {
      return;
    }

    double start = -math.pi / 2;
    if (electricity > 0) {
      final double sweep = 2 * math.pi * (electricity / total);
      canvas.drawArc(rect, start, sweep, false, paint..color = electricityColor);
      start += sweep;
    }
    if (gas > 0) {
      final double sweep = 2 * math.pi * (gas / total);
      canvas.drawArc(rect, start, sweep, false, paint..color = gasColor);
    }
  }

  @override
  bool shouldRepaint(_DonutPainter oldDelegate) {
    return oldDelegate.electricity != electricity ||
        oldDelegate.gas != gas ||
        oldDelegate.electricityColor != electricityColor ||
        oldDelegate.gasColor != gasColor ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}
