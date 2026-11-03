import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/theme/app_palette.dart';
import 'package:top_dub/core/design_system/tokens/color_tokens.dart';
import 'package:top_dub/core/design_system/tokens/dimension_tokens.dart';
import 'package:top_dub/core/design_system/tokens/typography_tokens.dart';

/// Builds the light and dark [ThemeData] from the design tokens.
///
/// The brand is neutral graphite: primary actions are ink on paper (light)
/// or paper on ink (dark). Hue is reserved for status (see [AppPalette]).
abstract final class AppTheme {
  static ThemeData light() => _build(_lightScheme, AppPalette.light);

  static ThemeData dark() => _build(_darkScheme, AppPalette.dark);

  static const _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: ColorTokens.neutral900,
    onPrimary: ColorTokens.neutral50,
    primaryContainer: ColorTokens.neutral200,
    onPrimaryContainer: ColorTokens.neutral900,
    secondary: ColorTokens.neutral600,
    onSecondary: ColorTokens.neutral0,
    secondaryContainer: ColorTokens.neutral100,
    onSecondaryContainer: ColorTokens.neutral800,
    tertiary: ColorTokens.blue600,
    onTertiary: ColorTokens.neutral0,
    tertiaryContainer: ColorTokens.blue100,
    onTertiaryContainer: ColorTokens.blue900,
    error: ColorTokens.red600,
    onError: ColorTokens.neutral0,
    errorContainer: ColorTokens.red100,
    onErrorContainer: ColorTokens.red900,
    surface: ColorTokens.neutral50,
    onSurface: ColorTokens.neutral950,
    onSurfaceVariant: ColorTokens.neutral600,
    surfaceDim: ColorTokens.neutral150,
    surfaceBright: ColorTokens.neutral0,
    surfaceContainerLowest: ColorTokens.neutral0,
    surfaceContainerLow: ColorTokens.neutral25,
    surfaceContainer: ColorTokens.neutral100,
    surfaceContainerHigh: ColorTokens.neutral150,
    surfaceContainerHighest: ColorTokens.neutral200,
    outline: ColorTokens.neutral300,
    outlineVariant: ColorTokens.neutral200,
    inverseSurface: ColorTokens.neutral900,
    onInverseSurface: ColorTokens.neutral50,
    inversePrimary: ColorTokens.neutral200,
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    surfaceTint: Colors.transparent,
  );

  static const _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: ColorTokens.neutral50,
    onPrimary: ColorTokens.neutral900,
    primaryContainer: ColorTokens.neutral800,
    onPrimaryContainer: ColorTokens.neutral50,
    secondary: ColorTokens.neutral400,
    onSecondary: ColorTokens.neutral900,
    secondaryContainer: ColorTokens.neutral800,
    onSecondaryContainer: ColorTokens.neutral200,
    tertiary: ColorTokens.blue400,
    onTertiary: ColorTokens.neutral950,
    tertiaryContainer: ColorTokens.blue950,
    onTertiaryContainer: ColorTokens.blue200,
    error: ColorTokens.red400,
    onError: ColorTokens.neutral950,
    errorContainer: ColorTokens.red950,
    onErrorContainer: ColorTokens.red200,
    surface: ColorTokens.neutral950,
    onSurface: ColorTokens.neutral50,
    onSurfaceVariant: ColorTokens.neutral400,
    surfaceDim: ColorTokens.neutral950,
    surfaceBright: ColorTokens.neutral800,
    surfaceContainerLowest: ColorTokens.neutral950,
    surfaceContainerLow: ColorTokens.neutral925,
    surfaceContainer: ColorTokens.neutral900,
    surfaceContainerHigh: ColorTokens.neutral850,
    surfaceContainerHighest: ColorTokens.neutral800,
    outline: ColorTokens.neutral700,
    outlineVariant: ColorTokens.neutral800,
    inverseSurface: ColorTokens.neutral50,
    onInverseSurface: ColorTokens.neutral900,
    inversePrimary: ColorTokens.neutral800,
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    surfaceTint: Colors.transparent,
  );

  static ThemeData _build(ColorScheme scheme, AppPalette palette) {
    final base = ThemeData(useMaterial3: true, colorScheme: scheme, brightness: scheme.brightness);
    final text = base.textTheme
        .merge(AppTypography.scale)
        .apply(bodyColor: palette.textPrimary, displayColor: palette.textPrimary);

    const controlShape = RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(AppRadii.md)));
    const buttonPadding = EdgeInsets.symmetric(horizontal: AppSpacing.xl);
    const buttonMinSize = Size(64, AppSizes.controlHeight);
    final buttonText = text.labelLarge?.copyWith(fontWeight: FontWeight.w600);

    OutlineInputBorder inputBorder(Color color, [double width = AppSizes.borderWidth]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadii.md),
      borderSide: BorderSide(color: color, width: width),
    );

    return base.copyWith(
      textTheme: text,
      extensions: [palette],
      scaffoldBackgroundColor: palette.canvas,
      canvasColor: palette.canvas,
      visualDensity: VisualDensity.standard, // keep 48dp tap targets
      splashFactory: InkSparkle.splashFactory,
      dividerColor: palette.border,
      dividerTheme: DividerThemeData(color: palette.border, thickness: 1, space: 1),
      iconTheme: IconThemeData(color: palette.textPrimary, size: AppSizes.iconLg),
      appBarTheme: AppBarTheme(
        backgroundColor: palette.canvas,
        foregroundColor: palette.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleSpacing: AppSpacing.lg,
        titleTextStyle: text.titleLarge,
        shape: Border(bottom: BorderSide(color: palette.border)),
      ),
      cardTheme: CardThemeData(
        color: palette.surfaceRaised,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.lg),
          side: BorderSide(color: palette.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: palette.surfaceRaised,
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md + 2),
        border: inputBorder(palette.borderStrong),
        enabledBorder: inputBorder(palette.borderStrong),
        focusedBorder: inputBorder(scheme.primary, AppSizes.focusBorderWidth),
        errorBorder: inputBorder(scheme.error),
        focusedErrorBorder: inputBorder(scheme.error, AppSizes.focusBorderWidth),
        labelStyle: text.bodyMedium?.copyWith(color: palette.textMuted),
        floatingLabelStyle: text.bodyMedium?.copyWith(color: palette.textPrimary, fontWeight: FontWeight.w500),
        helperStyle: text.bodySmall?.copyWith(color: palette.textMuted),
        hintStyle: text.bodyMedium?.copyWith(color: palette.textMuted),
        prefixIconColor: palette.textMuted,
        suffixIconColor: palette.textMuted,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: buttonMinSize,
          padding: buttonPadding,
          shape: controlShape,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: buttonMinSize,
          padding: buttonPadding,
          shape: controlShape,
          textStyle: buttonText,
          foregroundColor: palette.textPrimary,
          side: BorderSide(color: palette.borderStrong),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: buttonMinSize,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          shape: controlShape,
          textStyle: buttonText,
          foregroundColor: palette.textPrimary,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size.square(AppSizes.tapTarget),
          shape: controlShape,
          foregroundColor: palette.textPrimary,
        ),
      ),
      chipTheme: ChipThemeData(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(AppRadii.pill))),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs, vertical: AppSpacing.xs),
        labelPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
        color: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? scheme.primary : palette.surfaceRaised,
        ),
        side: WidgetStateBorderSide.resolveWith(
          (states) => BorderSide(color: states.contains(WidgetState.selected) ? scheme.primary : palette.borderStrong),
        ),
        labelStyle: text.labelLarge?.copyWith(
          color: WidgetStateColor.resolveWith(
            (states) => states.contains(WidgetState.selected) ? scheme.onPrimary : palette.textPrimary,
          ),
        ),
        checkmarkColor: scheme.onPrimary,
        iconTheme: IconThemeData(color: palette.textMuted, size: AppSizes.iconSm + 2),
        showCheckmark: true,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: palette.canvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 68,
        indicatorColor: scheme.surfaceContainerHighest,
        indicatorShape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(AppRadii.pill))),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => text.labelMedium?.copyWith(
            color: states.contains(WidgetState.selected) ? palette.textPrimary : palette.textMuted,
            fontWeight: states.contains(WidgetState.selected) ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected) ? palette.textPrimary : palette.textMuted,
            size: AppSizes.iconLg,
          ),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: palette.canvas,
        elevation: 0,
        indicatorColor: scheme.surfaceContainerHighest,
        indicatorShape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(AppRadii.pill))),
        selectedIconTheme: IconThemeData(color: palette.textPrimary, size: AppSizes.iconLg),
        unselectedIconTheme: IconThemeData(color: palette.textMuted, size: AppSizes.iconLg),
        selectedLabelTextStyle: text.labelLarge?.copyWith(color: palette.textPrimary, fontWeight: FontWeight.w600),
        unselectedLabelTextStyle: text.labelLarge?.copyWith(color: palette.textMuted),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: palette.surfaceRaised,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: palette.surfaceRaised,
        dragHandleColor: palette.borderStrong,
        elevation: 0,
        modalElevation: 0,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.xl))),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: text.bodyMedium?.copyWith(color: scheme.onInverseSurface),
        actionTextColor: scheme.onInverseSurface,
        elevation: 0,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(AppRadii.md))),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: palette.surfaceRaised,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shadowColor: Colors.black26,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.md),
          side: BorderSide(color: palette.border),
        ),
        textStyle: text.bodyMedium,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(color: scheme.inverseSurface, borderRadius: BorderRadius.circular(AppRadii.sm)),
        textStyle: text.bodySmall?.copyWith(color: scheme.onInverseSurface),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs + 2),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: palette.surfaceSunken,
        circularTrackColor: Colors.transparent,
        refreshBackgroundColor: palette.surfaceRaised,
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: scheme.primary,
        inactiveTrackColor: scheme.surfaceContainerHighest,
        thumbColor: scheme.primary,
        overlayColor: scheme.primary.withValues(alpha: 0.08),
        valueIndicatorColor: scheme.inverseSurface,
        valueIndicatorTextStyle: text.labelMedium?.copyWith(color: scheme.onInverseSurface),
        trackHeight: 4,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: palette.textMuted,
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        titleTextStyle: text.bodyLarge,
        subtitleTextStyle: text.bodySmall?.copyWith(color: palette.textMuted),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(AppRadii.md))),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size(0, AppSizes.controlHeight - 8)),
          tapTargetSize: MaterialTapTargetSize.padded,
          visualDensity: VisualDensity.standard,
          shape: const WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(AppRadii.md))),
          ),
          side: WidgetStatePropertyAll(BorderSide(color: palette.borderStrong)),
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected) ? scheme.surfaceContainerHighest : palette.surfaceRaised,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected) ? palette.textPrimary : palette.textMuted,
          ),
          iconColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected) ? palette.textPrimary : palette.textMuted,
          ),
          textStyle: WidgetStateProperty.resolveWith(
            (states) => text.labelLarge?.copyWith(
              fontWeight: states.contains(WidgetState.selected) ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
      expansionTileTheme: ExpansionTileThemeData(
        shape: const Border(),
        collapsedShape: const Border(),
        iconColor: palette.textMuted,
        collapsedIconColor: palette.textMuted,
        textColor: palette.textPrimary,
        collapsedTextColor: palette.textPrimary,
      ),
    );
  }
}
