import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';

/// One selectable option of a [ChoiceGroup].
class ChoiceOption<T> {
  const ChoiceOption({required this.value, required this.label, this.icon});

  final T value;
  final String label;
  final IconData? icon;
}

/// Wrapping row of Material 3 choice chips.
///
/// Unlike a segmented button, chips wrap onto several lines on narrow screens
/// and in right-to-left layouts without overflowing.
class ChoiceGroup<T> extends StatelessWidget {
  const ChoiceGroup({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final List<ChoiceOption<T>> options;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: <Widget>[
        for (final ChoiceOption<T> option in options)
          ChoiceChip(
            label: Text(option.label),
            avatar: option.icon == null ? null : Icon(option.icon, size: 18),
            selected: option.value == selected,
            onSelected: (bool _) {
              if (option.value != selected) {
                onSelected(option.value);
              }
            },
          ),
      ],
    );
  }
}
