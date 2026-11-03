import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/theme/app_palette.dart';
import 'package:top_dub/core/design_system/theme/theme_context.dart';
import 'package:top_dub/core/design_system/tokens/dimension_tokens.dart';

/// A small, non-interactive label (a Chip would suggest it can be tapped).
class AppPill extends StatelessWidget {
  const AppPill({required this.label, this.icon, this.tone = Tone.neutral, this.outlined = false, super.key});

  final String label;
  final IconData? icon;
  final Tone tone;

  /// Transparent fill with a hairline border: quieter than a tinted pill.
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final colors = palette.tone(tone);
    final foreground = outlined ? palette.textPrimary : colors.onContainer;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: outlined ? palette.surfaceRaised : colors.container,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: outlined ? Border.all(color: palette.border) : null,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 2, vertical: AppSpacing.xs),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: AppSizes.iconXs, color: outlined ? colors.solid : foreground),
              const SizedBox(width: AppSpacing.xs),
            ],
            Flexible(
              child: Text(label, style: context.textStyles.labelMedium?.copyWith(color: foreground)),
            ),
          ],
        ),
      ),
    );
  }
}
