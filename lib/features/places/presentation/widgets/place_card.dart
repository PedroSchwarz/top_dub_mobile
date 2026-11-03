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

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 3 / 2,
                child: image == null
                    ? ColoredBox(
                        color: palette.surfaceSunken,
                        child: Icon(category.icon, size: AppSizes.iconXl, color: palette.textMuted),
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
            padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, AppSpacing.sm),
            child: MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(header: true, child: Text(place.name, style: text.titleLarge)),
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    children: [
                      AppPill(label: category.label(l10n), icon: category.icon, outlined: true),
                      if (distance != null)
                        AppPill(
                          label: l10n.placesDistance(l10n.kilometres(distance)),
                          icon: Icons.near_me_outlined,
                          outlined: true,
                        ),
                    ],
                  ),
                  if (summary != null && summary.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      summary,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyMedium?.copyWith(color: palette.textMuted),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  _Popularity(place: place),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.sm, 0, AppSpacing.sm, AppSpacing.sm),
            child: Wrap(
              alignment: WrapAlignment.end,
              spacing: AppSpacing.xs,
              children: [
                if (onOpenMap != null)
                  TextButton.icon(
                    onPressed: onOpenMap,
                    icon: const Icon(Icons.map_outlined),
                    label: Text(l10n.placesMap, semanticsLabel: l10n.placesMapOf(place.name)),
                  ),
                FilledButton.tonalIcon(
                  onPressed: onReadMore,
                  icon: const Icon(Icons.arrow_outward_rounded),
                  label: Text(l10n.placesReadMore, semanticsLabel: l10n.placesReadMoreAbout(place.name)),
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
        Text(
          l10n.placesLanguages(place.languages),
          style: context.textStyles.labelMedium?.copyWith(color: palette.textMuted),
        ),
        const SizedBox(height: AppSpacing.xs),
        // Visual only: the sentence above says the same thing.
        ExcludeSemantics(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.pill),
            child: LinearProgressIndicator(
              value: place.popularity.clamp(0, 1).toDouble(),
              minHeight: 4,
              color: palette.tone(Tone.info).solid,
              backgroundColor: palette.surfaceSunken,
            ),
          ),
        ),
      ],
    );
  }
}
