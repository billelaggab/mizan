import 'package:material_ui/material_ui.dart';

import 'ads_controller.dart';

/// Exposes the [AdsController] to the widget tree.
class AdsScope extends InheritedNotifier<AdsController> {
  const AdsScope({
    super.key,
    required AdsController controller,
    required super.child,
  }) : super(notifier: controller);

  /// The controller of the closest [AdsScope] ancestor.
  static AdsController of(BuildContext context) {
    final AdsController? controller = maybeOf(context);
    assert(controller != null, 'No AdsScope found in the widget tree.');
    return controller!;
  }

  /// The controller of the closest [AdsScope] ancestor, or `null` when absent.
  static AdsController? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<AdsScope>()
        ?.notifier;
  }

  /// Reads the controller without subscribing to changes, for event handlers.
  static AdsController read(BuildContext context) {
    final AdsScope? scope = context
        .getInheritedWidgetOfExactType<AdsScope>();
    assert(scope != null, 'No AdsScope found in the widget tree.');
    return scope!.notifier!;
  }
}
