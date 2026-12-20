import 'package:material_ui/material_ui.dart';

import 'font_controller.dart';

/// Exposes the [FontController] to the widget tree.
class FontScope extends InheritedNotifier<FontController> {
  const FontScope({
    super.key,
    required FontController controller,
    required super.child,
  }) : super(notifier: controller);

  /// The controller of the closest [FontScope] ancestor.
  static FontController of(BuildContext context) {
    final FontScope? scope = context
        .dependOnInheritedWidgetOfExactType<FontScope>();
    assert(scope != null, 'No FontScope found in the widget tree.');
    return scope!.notifier!;
  }
}
