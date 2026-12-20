import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';

/// Labelled dropdown styled like a Material 3 outlined form field.
class LabeledDropdown<T> extends StatelessWidget {
  const LabeledDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    this.helperText,
  });

  final String label;
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T> onChanged;
  final String? helperText;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        helperText: helperText,
        helperMaxLines: 2,
        contentPadding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.md,
          AppSpacing.sm,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isExpanded: true,
          isDense: true,
          itemHeight: null,
          menuMaxHeight: 420,
          borderRadius: AppRadius.field,
          onChanged: (T? next) {
            if (next != null) {
              onChanged(next);
            }
          },
          items: items,
        ),
      ),
    );
  }
}

/// Convenience text item for [LabeledDropdown].
DropdownMenuItem<T> dropdownItem<T>(T value, String label) {
  return DropdownMenuItem<T>(
    value: value,
    child: Text(label, maxLines: 2, overflow: TextOverflow.ellipsis),
  );
}
