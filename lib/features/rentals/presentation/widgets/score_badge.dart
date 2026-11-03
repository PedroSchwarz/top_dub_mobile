import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// 0–1 score shown as 0–100. The number is always visible: color is never the only signal.
int scorePercent(double score) => (score * 100).round().clamp(0, 100);

/// Good / fair / poor bands for a 0–1 score.
Tone scoreTone(double score) => switch (score) {
  >= 0.7 => Tone.success,
  >= 0.45 => Tone.warning,
  _ => Tone.danger,
};

class ScoreBadge extends StatelessWidget {
  const ScoreBadge({required this.score, this.large = false, super.key});

  final double score;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final colors = context.palette.tone(scoreTone(score));
    final text = context.textStyles;
    final percent = scorePercent(score);
    return Semantics(
      label: AppLocalizations.of(context).scoreSemantics(percent),
      excludeSemantics: true,
      child: Container(
        constraints: BoxConstraints(minWidth: large ? 72 : 52, minHeight: large ? 72 : 48),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + 2, vertical: AppSpacing.xs + 2),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colors.container,
          borderRadius: BorderRadius.circular(large ? AppRadii.xl - 4 : AppRadii.md),
        ),
        child: Text(
          '$percent',
          style: (large ? text.headlineMedium : text.titleLarge)?.copyWith(
            color: colors.onContainer,
            fontWeight: FontWeight.w700,
            fontFeatures: AppTypography.tabular,
          ),
        ),
      ),
    );
  }
}
