import 'package:material_ui/material_ui.dart';

import 'history_controller.dart';

/// Exposes the [HistoryController] to the widget tree.
class HistoryScope extends InheritedNotifier<HistoryController> {
  const HistoryScope({
    super.key,
    required HistoryController controller,
    required super.child,
  }) : super(notifier: controller);

  /// The controller of the closest [HistoryScope] ancestor.
  static HistoryController of(BuildContext context) {
    final HistoryScope? scope = context
        .dependOnInheritedWidgetOfExactType<HistoryScope>();
    assert(scope != null, 'No HistoryScope found in the widget tree.');
    return scope!.notifier!;
  }

  /// Reads the controller without subscribing to changes, for event handlers.
  static HistoryController read(BuildContext context) {
    final HistoryScope? scope = context
        .getInheritedWidgetOfExactType<HistoryScope>();
    assert(scope != null, 'No HistoryScope found in the widget tree.');
    return scope!.notifier!;
  }
}
