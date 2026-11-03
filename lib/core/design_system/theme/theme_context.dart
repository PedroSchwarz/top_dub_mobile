import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/theme/app_palette.dart';

/// Short accessors so widgets read tokens, not raw colors.
extension ThemeContext on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get textStyles => Theme.of(this).textTheme;
  AppPalette get palette => Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
}
