/// Top Dub design system: tokens → theme → components.
///
/// * `tokens/` raw values: colors, spacing, radii, sizes, motion, type scale.
/// * `theme/` semantic roles ([ColorScheme] + [AppPalette]) and [AppTheme].
/// * `components/` small shared widgets built only from the above.
library;

export 'components/app_pill.dart';
export 'components/rank_badge.dart';
export 'components/skeleton.dart';
export 'components/theme_mode_button.dart';
export 'theme/app_palette.dart';
export 'theme/app_theme.dart';
export 'theme/theme_context.dart';
export 'theme/theme_controller.dart';
export 'tokens/color_tokens.dart';
export 'tokens/dimension_tokens.dart';
export 'tokens/typography_tokens.dart';
