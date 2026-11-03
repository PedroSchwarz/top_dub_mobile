import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/core/ui/network_photo.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/places/presentation/widgets/place_labels.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// One ranked place. It has two actions (Wikipedia and map), so the card itself
/// isn't a button: the text is read as one group and each action is its own
/// labelled button ("Read more about Dublin Castle on Wikipedia").
class PlaceCard extends StatelessWidget {
  const PlaceCard({required this.place, required this.onReadMore, required this.onOpenMap, super.key});

  final Place place;
  final VoidCallback onReadMore;

  /// Null when the place has no coordinates.
  final VoidCallback? onOpenMap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    final text = context.textStyles;
    final category = PlaceCategory.fromWire(place.category);
    final image = place.image;
    final summary = place.summary;
    final distance = place.distanceKm;

    final facts = <({IconData icon, String label})>[
      (icon: category.icon, label: category.label(l10n)),
      if (distance != null) (icon: Icons.near_me_outlined, label: l10n.placesDistance(l10n.kilometres(distance))),
    ];

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 16 / 10,
                child: image == null
                    ? ColoredBox(
                        color: palette.surfaceSunken,
                        child: Center(
                          child: Icon(category.icon, size: AppSizes.iconXl, color: palette.textMuted),
                        ),
                      )
                    : NetworkPhoto(url: image, placeholderIcon: category.icon),
              ),
              PositionedDirectional(
                top: AppSpacing.md,
                start: AppSpacing.md,
                child: RankBadge(rank: place.rank),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(header: true, child: Text(place.name, style: text.titleLarge)),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.lg,
                    runSpacing: AppSpacing.xs + 2,
                    children: [
                      for (final f in facts)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(f.icon, size: AppSizes.iconSm, color: palette.textMuted),
                            const SizedBox(width: AppSpacing.xs + 2),
                            Flexible(
                              child: Text(f.label, style: text.bodySmall?.copyWith(color: palette.textMuted)),
                            ),
                          ],
                        ),
                    ],
                  ),
                  if (summary != null && summary.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      summary,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyMedium?.copyWith(color: palette.textMuted),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.lg),
                  _Popularity(place: place),
                ],
              ),
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
            child: OverflowBar(
              alignment: MainAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                TextButton.icon(
                  onPressed: onReadMore,
                  icon: const Icon(Icons.arrow_outward_rounded, size: AppSizes.iconMd),
                  label: Text(l10n.placesReadMore, semanticsLabel: l10n.placesReadMoreAbout(place.name)),
                ),
                if (onOpenMap != null)
                  TextButton.icon(
                    onPressed: onOpenMap,
                    icon: const Icon(Icons.map_outlined, size: AppSizes.iconMd),
                    label: Text(l10n.placesMap, semanticsLabel: l10n.placesMapOf(place.name)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "On Wikipedia in 38 languages" with a thin meter of the same value.
class _Popularity extends StatelessWidget {
  const _Popularity({required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            ExcludeSemantics(
              child: Icon(Icons.translate_rounded, size: AppSizes.iconSm, color: palette.textMuted),
            ),
            const SizedBox(width: AppSpacing.xs + 2),
            Expanded(
              child: Text(
                l10n.placesLanguages(place.languages),
                style: context.textStyles.labelMedium?.copyWith(color: palette.textMuted),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        // Visual only: the sentence above says the same thing.
        ExcludeSemantics(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.pill),
            child: LinearProgressIndicator(
              value: place.popularity.clamp(0, 1).toDouble(),
              minHeight: 4,
              color: context.colors.primary,
              backgroundColor: palette.surfaceSunken,
            ),
          ),
        ),
      ],
    );
  }
}
