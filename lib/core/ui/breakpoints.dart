/// Width breakpoints, measured on the space a widget actually gets (LayoutBuilder),
/// never on device type or orientation.
abstract final class Breakpoints {
  /// Below this the app uses a bottom NavigationBar; at or above, a NavigationRail.
  static const double medium = 600;

  /// At or above this, filter panels sit beside results instead of in a bottom sheet.
  static const double expanded = 900;

  /// At or above this, the NavigationRail shows its labels next to the icons.
  static const double large = 1200;

  /// Readable width for forms and long text.
  static const double maxContentWidth = 840;
}
