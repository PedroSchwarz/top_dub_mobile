import 'package:flutter/material.dart';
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
/// [dense] lays them out as small meters that wrap (cards); otherwise one row per
/// component with an explanation (detail page).
class ScoreBreakdownView extends StatelessWidget {
  const ScoreBreakdownView({required this.breakdown, this.dense = false, super.key});

  final ScoreBreakdown breakdown;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final components = _components(breakdown, l10n);
    if (dense) {
      // Meter width grows with the text size (so labels fit at 200%), capped at the space available.
      final scaledWidth = MediaQuery.textScalerOf(context).scale(120);
      return LayoutBuilder(
        builder: (context, constraints) {
          final width = scaledWidth.clamp(0.0, constraints.maxWidth);
          return Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [for (final c in components) SizedBox(width: width, child: _Meter(component: c, dense: true))],
          );
        },
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final c in components)
          Padding(padding: const EdgeInsets.only(bottom: 16), child: _Meter(component: c, dense: false)),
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
    final theme = Theme.of(context);
    final value = component.value;
    final valueText = value == null ? l10n.noData : l10n.percent(scorePercent(value));
    final barColor = value == null ? null : scoreColors(theme.colorScheme, value).foreground;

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
                child: Text(component.label, style: dense ? theme.textTheme.labelSmall : theme.textTheme.titleSmall),
              ),
              const SizedBox(width: 4),
              Text(valueText, style: dense ? theme.textTheme.labelSmall : theme.textTheme.labelLarge),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value ?? 0,
              minHeight: dense ? 6 : 8,
              color: barColor,
              backgroundColor: theme.colorScheme.surfaceContainerHighest,
            ),
          ),
          if (!dense) ...[
            const SizedBox(height: 4),
            Text(component.help, style: theme.textTheme.bodySmall),
          ],
        ],
      ),
    );
  }
}
