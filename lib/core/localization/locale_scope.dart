import 'package:material_ui/material_ui.dart';

import 'locale_controller.dart';

/// Exposes the [LocaleController] to the widget tree.
class LocaleScope extends InheritedNotifier<LocaleController> {
  const LocaleScope({
    super.key,
    required LocaleController controller,
    required super.child,
  }) : super(notifier: controller);

  /// The controller of the closest [LocaleScope] ancestor.
  static LocaleController of(BuildContext context) {
    final LocaleScope? scope = context
        .dependOnInheritedWidgetOfExactType<LocaleScope>();
    assert(scope != null, 'No LocaleScope found in the widget tree.');
    return scope!.notifier!;
  }
}
