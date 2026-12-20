import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';

/// A label/value row used in bill breakdowns.
class AmountRow extends StatelessWidget {
  const AmountRow({
    super.key,
    required this.label,
    required this.value,
    this.emphasized = false,
    this.small = false,
    this.valueColor,
  });

  final String label;

  /// Preformatted value (amount with currency, or a quantity string).
  final String value;

  final bool emphasized;
  final bool small;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    final TextStyle? base = emphasized
        ? theme.textTheme.titleMedium
        : (small ? theme.textTheme.bodySmall : theme.textTheme.bodyMedium);
    final TextStyle? labelStyle = base?.copyWith(
      color: emphasized
          ? theme.colorScheme.onSurface
          : theme.colorScheme.onSurfaceVariant,
      fontWeight: emphasized ? FontWeight.w600 : FontWeight.w400,
    );
    final TextStyle? valueStyle = base?.copyWith(
      color: valueColor ?? theme.colorScheme.onSurface,
      fontWeight: emphasized ? FontWeight.w700 : FontWeight.w600,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(child: Text(label, style: labelStyle)),
          const SizedBox(width: AppSpacing.md),
          Text(value, style: valueStyle, textAlign: TextAlign.end),
        ],
      ),
    );
  }
}
