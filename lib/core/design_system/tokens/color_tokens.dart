import 'package:flutter/painting.dart';

/// Raw color primitives. Widgets never use these directly: they read the
/// semantic roles from `ColorScheme` and `AppPalette`, which map onto these
/// per brightness.
abstract final class ColorTokens {
  // Neutral "zinc" ramp: the brand is graphite, not a hue.
  static const neutral0 = Color(0xFFFFFFFF);
  static const neutral25 = Color(0xFFFCFCFC);
  static const neutral50 = Color(0xFFFAFAFA);
  static const neutral100 = Color(0xFFF4F4F5);
  static const neutral150 = Color(0xFFEDEDEF);
  static const neutral200 = Color(0xFFE4E4E7);
  static const neutral300 = Color(0xFFD4D4D8);
  static const neutral400 = Color(0xFFA1A1AA);
  static const neutral500 = Color(0xFF71717A);
  static const neutral600 = Color(0xFF52525B);
  static const neutral700 = Color(0xFF3F3F46);
  static const neutral750 = Color(0xFF323238);
  static const neutral800 = Color(0xFF27272A);
  static const neutral850 = Color(0xFF1E1E21);
  static const neutral900 = Color(0xFF18181B);
  static const neutral925 = Color(0xFF131316);
  static const neutral950 = Color(0xFF09090B);

  // Status hues, used only for meaning (scores, source health, errors).
  static const green50 = Color(0xFFF0FDF4);
  static const green100 = Color(0xFFDCFCE7);
  static const green200 = Color(0xFFBBF7D0);
  static const green400 = Color(0xFF4ADE80);
  static const green600 = Color(0xFF16A34A);
  static const green900 = Color(0xFF14532D);
  static const green950 = Color(0xFF052E16);

  static const amber100 = Color(0xFFFEF3C7);
  static const amber200 = Color(0xFFFDE68A);
  static const amber400 = Color(0xFFFBBF24);
  static const amber600 = Color(0xFFD97706);
  static const amber900 = Color(0xFF78350F);
  static const amber950 = Color(0xFF451A03);

  static const red100 = Color(0xFFFEE2E2);
  static const red200 = Color(0xFFFECACA);
  static const red400 = Color(0xFFF87171);
  static const red600 = Color(0xFFDC2626);
  static const red900 = Color(0xFF7F1D1D);
  static const red950 = Color(0xFF450A0A);

  static const blue100 = Color(0xFFDBEAFE);
  static const blue200 = Color(0xFFBFDBFE);
  static const blue400 = Color(0xFF60A5FA);
  static const blue600 = Color(0xFF2563EB);
  static const blue900 = Color(0xFF1E3A8A);
  static const blue950 = Color(0xFF172554);
}
