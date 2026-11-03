import 'package:flutter/animation.dart';

/// Spacing scale on a 4pt grid. Use these for padding, gaps and margins.
abstract final class AppSpacing {
  static const double none = 0;
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 48;

  /// Horizontal page gutter on compact / wider windows.
  static const double gutterCompact = lg;
  static const double gutterWide = xxl;
}

/// Corner radii.
abstract final class AppRadii {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double pill = 999;
}

/// Fixed component sizes.
abstract final class AppSizes {
  /// Minimum interactive size (WCAG / Material / HIG).
  static const double tapTarget = 48;
  static const double controlHeight = 48;
  static const double iconXs = 14;
  static const double iconSm = 16;
  static const double iconMd = 20;
  static const double iconLg = 24;
  static const double iconXl = 32;
  static const double avatar = 40;
  static const double statusIcon = 72;
  static const double sidePanelWidth = 380;
  static const double borderWidth = 1;
  static const double focusBorderWidth = 1.5;
}

/// Motion durations and curves. Pass durations through `motion(context, …)`
/// so they collapse to zero when the user asks for reduced motion.
abstract final class AppMotion {
  static const fast = Duration(milliseconds: 120);
  static const normal = Duration(milliseconds: 200);
  static const slow = Duration(milliseconds: 320);
  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeInOutCubicEmphasized;
}
