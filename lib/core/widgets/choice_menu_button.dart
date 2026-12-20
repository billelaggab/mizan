import 'package:material_ui/material_ui.dart';

/// One entry of a [ChoiceMenuButton].
class ChoiceMenuItem<T> {
  const ChoiceMenuItem({required this.value, required this.label});

  final T value;
  final String label;
}

/// Popup menu used for small settings choices (language, appearance…).
///
/// Shows a check mark next to the current selection and keeps the label on a
/// single line so long translations never overflow.
class ChoiceMenuButton<T> extends StatelessWidget {
  const ChoiceMenuButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.items,
    required this.selectedValue,
    required this.onSelected,
  });

  final IconData icon;
  final String tooltip;
  final List<ChoiceMenuItem<T>> items;
  final T selectedValue;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<T>(
      tooltip: tooltip,
      icon: Icon(icon),
      initialValue: selectedValue,
      onSelected: onSelected,
      itemBuilder: (BuildContext context) => <PopupMenuEntry<T>>[
        for (final ChoiceMenuItem<T> item in items)
          PopupMenuItem<T>(
            value: item.value,
            child: Row(
              children: <Widget>[
                SizedBox(
                  width: 24,
                  child: item.value == selectedValue
                      ? const Icon(Icons.check_rounded, size: 18)
                      : null,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
