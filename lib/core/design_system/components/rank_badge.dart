import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/theme/theme_context.dart';
import 'package:top_dub/core/design_system/tokens/dimension_tokens.dart';
import 'package:top_dub/core/design_system/tokens/typography_tokens.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// "#1"-style rank. Podium places (1–3) use the solid brand fill.
class RankBadge extends StatelessWidget {
  const RankBadge({required this.rank, super.key});

  final int rank;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final palette = context.palette;
    final podium = rank <= 3;
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: l10n.rankSemantics(rank),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 2, vertical: AppSpacing.xs),
        decoration: BoxDecoration(
          color: podium ? colors.primary : palette.surfaceRaised,
          borderRadius: BorderRadius.circular(AppRadii.pill),
          border: podium ? null : Border.all(color: palette.border),
        ),
        child: Text(
          l10n.rankBadge(rank),
          style: context.textStyles.labelMedium?.copyWith(
            color: podium ? colors.onPrimary : palette.textPrimary,
            fontWeight: FontWeight.w700,
            fontFeatures: AppTypography.tabular,
          ),
        ),
      ),
    );
  }
}
