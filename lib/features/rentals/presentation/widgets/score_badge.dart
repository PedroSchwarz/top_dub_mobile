import 'package:flutter/material.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// 0–1 score shown as 0–100. The number is always visible: color is never the only signal.
int scorePercent(double score) => (score * 100).round().clamp(0, 100);

({Color background, Color foreground}) scoreColors(ColorScheme scheme, double score) => switch (score) {
  >= 0.7 => (background: scheme.primaryContainer, foreground: scheme.onPrimaryContainer),
  >= 0.45 => (background: scheme.tertiaryContainer, foreground: scheme.onTertiaryContainer),
  _ => (background: scheme.errorContainer, foreground: scheme.onErrorContainer),
};

class ScoreBadge extends StatelessWidget {
  const ScoreBadge({required this.score, this.large = false, super.key});

  final double score;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = scoreColors(theme.colorScheme, score);
    final percent = scorePercent(score);
    return Semantics(
      label: AppLocalizations.of(context).scoreSemantics(percent),
      excludeSemantics: true,
      child: Container(
        constraints: BoxConstraints(minWidth: large ? 72 : 48, minHeight: large ? 72 : 48),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        alignment: Alignment.center,
        decoration: BoxDecoration(color: colors.background, borderRadius: BorderRadius.circular(large ? 20 : 14)),
        child: Text(
          '$percent',
          style: (large ? theme.textTheme.headlineMedium : theme.textTheme.titleLarge)?.copyWith(
            color: colors.foreground,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class RankBadge extends StatelessWidget {
  const RankBadge({required this.rank, super.key});

  final int rank;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final podium = rank <= 3;
    return Semantics(
      label: AppLocalizations.of(context).rankSemantics(rank),
      excludeSemantics: true,
      child: Container(
        constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: podium ? theme.colorScheme.secondaryContainer : theme.colorScheme.surfaceContainerHighest,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          AppLocalizations.of(context).rankBadge(rank),
          style: theme.textTheme.titleSmall?.copyWith(
            color: podium ? theme.colorScheme.onSecondaryContainer : theme.colorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
