import 'package:flutter/material.dart';

/// Type scale. Uses the platform font (SF on Apple, Roboto elsewhere) with
/// tighter tracking on large sizes and heavier weights for hierarchy.
///
/// Sizes/line-heights: display 36/44 · headline 32/40, 28/36, 24/32 ·
/// title 20/28, 16/24, 14/20 · body 16/24, 14/20, 12/16 · label 14/20, 12/16, 11/16.
abstract final class AppTypography {
  static TextStyle _style(double size, double lineHeight, FontWeight weight, double tracking) =>
      TextStyle(fontSize: size, height: lineHeight / size, fontWeight: weight, letterSpacing: tracking);

  static final TextTheme scale = TextTheme(
    displayLarge: _style(48, 56, FontWeight.w600, -1.2),
    displayMedium: _style(40, 48, FontWeight.w600, -1),
    displaySmall: _style(36, 44, FontWeight.w600, -0.8),
    headlineLarge: _style(32, 40, FontWeight.w600, -0.6),
    headlineMedium: _style(28, 36, FontWeight.w600, -0.5),
    headlineSmall: _style(24, 32, FontWeight.w600, -0.4),
    titleLarge: _style(20, 28, FontWeight.w600, -0.25),
    titleMedium: _style(16, 24, FontWeight.w600, -0.1),
    titleSmall: _style(14, 20, FontWeight.w600, 0),
    bodyLarge: _style(16, 24, FontWeight.w400, 0),
    bodyMedium: _style(14, 20, FontWeight.w400, 0),
    bodySmall: _style(12, 16, FontWeight.w400, 0.1),
    labelLarge: _style(14, 20, FontWeight.w500, 0),
    labelMedium: _style(12, 16, FontWeight.w500, 0.1),
    labelSmall: _style(11, 16, FontWeight.w500, 0.2),
  );

  /// Numbers that line up (prices, scores, ranks).
  static const tabular = [FontFeature.tabularFigures()];
}

extension TextStyleX on TextStyle? {
  TextStyle? get tabular => this?.copyWith(fontFeatures: AppTypography.tabular);
  TextStyle? withColor(Color color) => this?.copyWith(color: color);
  TextStyle? get strong => this?.copyWith(fontWeight: FontWeight.w600);
}
