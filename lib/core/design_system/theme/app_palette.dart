import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/tokens/color_tokens.dart';

/// The meaning a status color carries.
enum Tone { neutral, success, warning, danger, info }

/// A background/foreground pair that meets 4.5:1 contrast, plus a solid
/// accent for bars, dots and icons.
@immutable
class ToneColors {
  const ToneColors({required this.container, required this.onContainer, required this.solid});

  final Color container;
  final Color onContainer;
  final Color solid;

  static ToneColors lerp(ToneColors a, ToneColors b, double t) => ToneColors(
    container: Color.lerp(a.container, b.container, t)!,
    onContainer: Color.lerp(a.onContainer, b.onContainer, t)!,
    solid: Color.lerp(a.solid, b.solid, t)!,
  );
}

/// Semantic colors that `ColorScheme` has no slot for: raised surfaces,
/// borders, muted text and status tones.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.canvas,
    required this.surfaceRaised,
    required this.surfaceSunken,
    required this.border,
    required this.borderStrong,
    required this.textPrimary,
    required this.textMuted,
    required this.neutral,
    required this.success,
    required this.warning,
    required this.danger,
    required this.info,
  });

  /// Page background.
  final Color canvas;

  /// Cards, inputs, sheets: one step above the canvas.
  final Color surfaceRaised;

  /// Wells, tracks and placeholders: one step below the canvas.
  final Color surfaceSunken;

  /// Hairlines and card outlines.
  final Color border;

  /// Input outlines and dividers that must be seen (3:1 against the canvas).
  final Color borderStrong;

  final Color textPrimary;

  /// Secondary text. Still 4.5:1 on canvas, raised and sunken surfaces.
  final Color textMuted;

  final ToneColors neutral;
  final ToneColors success;
  final ToneColors warning;
  final ToneColors danger;
  final ToneColors info;

  ToneColors tone(Tone tone) => switch (tone) {
    Tone.neutral => neutral,
    Tone.success => success,
    Tone.warning => warning,
    Tone.danger => danger,
    Tone.info => info,
  };

  static const light = AppPalette(
    canvas: ColorTokens.neutral50,
    surfaceRaised: ColorTokens.neutral0,
    surfaceSunken: ColorTokens.neutral100,
    border: ColorTokens.neutral200,
    borderStrong: ColorTokens.neutral300,
    textPrimary: ColorTokens.neutral950,
    textMuted: ColorTokens.neutral600,
    neutral: ToneColors(
      container: ColorTokens.neutral100,
      onContainer: ColorTokens.neutral800,
      solid: ColorTokens.neutral600,
    ),
    success: ToneColors(
      container: ColorTokens.green100,
      onContainer: ColorTokens.green900,
      solid: ColorTokens.green600,
    ),
    warning: ToneColors(
      container: ColorTokens.amber100,
      onContainer: ColorTokens.amber900,
      solid: ColorTokens.amber600,
    ),
    danger: ToneColors(container: ColorTokens.red100, onContainer: ColorTokens.red900, solid: ColorTokens.red600),
    info: ToneColors(container: ColorTokens.blue100, onContainer: ColorTokens.blue900, solid: ColorTokens.blue600),
  );

  static const dark = AppPalette(
    canvas: ColorTokens.neutral950,
    surfaceRaised: ColorTokens.neutral925,
    surfaceSunken: ColorTokens.neutral850,
    border: ColorTokens.neutral800,
    borderStrong: ColorTokens.neutral700,
    textPrimary: ColorTokens.neutral50,
    textMuted: ColorTokens.neutral400,
    neutral: ToneColors(
      container: ColorTokens.neutral800,
      onContainer: ColorTokens.neutral200,
      solid: ColorTokens.neutral400,
    ),
    success: ToneColors(
      container: ColorTokens.green950,
      onContainer: ColorTokens.green200,
      solid: ColorTokens.green400,
    ),
    warning: ToneColors(
      container: ColorTokens.amber950,
      onContainer: ColorTokens.amber200,
      solid: ColorTokens.amber400,
    ),
    danger: ToneColors(container: ColorTokens.red950, onContainer: ColorTokens.red200, solid: ColorTokens.red400),
    info: ToneColors(container: ColorTokens.blue950, onContainer: ColorTokens.blue200, solid: ColorTokens.blue400),
  );

  @override
  AppPalette copyWith({
    Color? canvas,
    Color? surfaceRaised,
    Color? surfaceSunken,
    Color? border,
    Color? borderStrong,
    Color? textPrimary,
    Color? textMuted,
    ToneColors? neutral,
    ToneColors? success,
    ToneColors? warning,
    ToneColors? danger,
    ToneColors? info,
  }) => AppPalette(
    canvas: canvas ?? this.canvas,
    surfaceRaised: surfaceRaised ?? this.surfaceRaised,
    surfaceSunken: surfaceSunken ?? this.surfaceSunken,
    border: border ?? this.border,
    borderStrong: borderStrong ?? this.borderStrong,
    textPrimary: textPrimary ?? this.textPrimary,
    textMuted: textMuted ?? this.textMuted,
    neutral: neutral ?? this.neutral,
    success: success ?? this.success,
    warning: warning ?? this.warning,
    danger: danger ?? this.danger,
    info: info ?? this.info,
  );

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;
    return AppPalette(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surfaceRaised: Color.lerp(surfaceRaised, other.surfaceRaised, t)!,
      surfaceSunken: Color.lerp(surfaceSunken, other.surfaceSunken, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      neutral: ToneColors.lerp(neutral, other.neutral, t),
      success: ToneColors.lerp(success, other.success, t),
      warning: ToneColors.lerp(warning, other.warning, t),
      danger: ToneColors.lerp(danger, other.danger, t),
      info: ToneColors.lerp(info, other.info, t),
    );
  }
}
