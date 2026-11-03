import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/features/rentals/data/rental_models.dart';
import 'package:top_dub/features/rentals/presentation/widgets/score_badge.dart';
import 'package:top_dub/l10n/app_localizations.dart';

typedef _Component = ({String label, String help, double? value});

List<_Component> _components(ScoreBreakdown b, AppLocalizations l10n) => [
  (label: l10n.componentValue, help: l10n.componentValueHelp, value: b.value),
  (label: l10n.componentLocation, help: l10n.componentLocationHelp, value: b.location),
  (label: l10n.componentReviews, help: l10n.componentReviewsHelp, value: b.reviews),
  (label: l10n.componentPerks, help: l10n.componentPerksHelp, value: b.perks),
];

/// The four 0–1 components behind a listing's score.
///
/// [dense] lays them out as a compact grid of small meters (cards); otherwise
/// one row per component with an explanation (detail page).
class ScoreBreakdownView extends StatelessWidget {
  const ScoreBreakdownView({required this.breakdown, this.dense = false, super.key});

  final ScoreBreakdown breakdown;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final components = _components(breakdown, l10n);
    if (dense) {
      // Meters need room for their label; that need grows with the text size (200% safe).
      final minWidth = MediaQuery.textScalerOf(context).scale(110);
      const gap = AppSpacing.lg;
      return LayoutBuilder(
        builder: (context, constraints) {
          final fit = ((constraints.maxWidth + gap) / (minWidth + gap)).floor();
          final columns = fit >= 4 ? 4 : math.max(1, math.min(fit, 2));
          final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
          return Wrap(
            spacing: gap,
            runSpacing: AppSpacing.md,
            children: [
              for (final c in components)
                SizedBox(
                  width: width,
                  child: _Meter(component: c, dense: true),
                ),
            ],
          );
        },
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (i, c) in components.indexed)
          Padding(
            padding: EdgeInsets.only(bottom: i == components.length - 1 ? 0 : AppSpacing.xl),
            child: _Meter(component: c, dense: false),
          ),
      ],
    );
  }
}

class _Meter extends StatelessWidget {
  const _Meter({required this.component, required this.dense});

  final _Component component;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    final text = context.textStyles;
    final value = component.value;
    final valueText = value == null ? l10n.noData : l10n.percent(scorePercent(value));
    final barColor = value == null ? palette.borderStrong : palette.tone(scoreTone(value)).solid;

    // One spoken node per component ("Location, 82%"); the bar and text are visual.
    return Semantics(
      label: '${component.label}, $valueText',
      hint: dense ? null : component.help,
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  component.label,
                  style: dense ? text.labelMedium?.copyWith(color: palette.textMuted) : text.titleSmall,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(valueText, style: (dense ? text.labelMedium : text.labelLarge).strong.tabular),
            ],
          ),
          SizedBox(height: dense ? AppSpacing.xs + 2 : AppSpacing.sm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.pill),
            child: LinearProgressIndicator(
              value: value ?? 0,
              minHeight: dense ? 4 : 6,
              color: barColor,
              backgroundColor: palette.surfaceSunken,
            ),
          ),
          if (!dense) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(component.help, style: text.bodySmall?.copyWith(color: palette.textMuted)),
          ],
        ],
      ),
    );
  }
}
