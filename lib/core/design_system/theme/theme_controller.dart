import 'package:flutter/material.dart';

/// Holds the user's light / dark / system choice for the running app.
class ThemeController extends ValueNotifier<ThemeMode> {
  ThemeController([super.value = ThemeMode.system]);
}

/// Makes a [ThemeController] available below the app and rebuilds dependents
/// when the mode changes.
class ThemeScope extends InheritedNotifier<ThemeController> {
  const ThemeScope({required ThemeController controller, required super.child, super.key})
    : super(notifier: controller);

  /// Null when no scope is installed (e.g. isolated widget tests).
  static ThemeController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ThemeScope>()?.notifier;
}
