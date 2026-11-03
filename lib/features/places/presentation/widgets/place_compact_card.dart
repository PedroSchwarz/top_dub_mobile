import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/network_photo.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/places/presentation/widgets/place_labels.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// A small place card for carousels. One action (read more on Wikipedia),
/// so the whole card is one labelled button.
class PlaceCompactCard extends StatelessWidget {
  const PlaceCompactCard({required this.place, required this.onTap, super.key});

  final Place place;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    final text = context.textStyles;
    final category = PlaceCategory.fromWire(place.category);
    final image = place.image;

    return Semantics(
      button: true,
      label: [l10n.rankSemantics(place.rank), place.name, category.label(l10n)].join(', '),
      hint: l10n.placesReadMoreAbout(place.name),
      onTap: onTap,
      excludeSemantics: true,
      child: Card(
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 4 / 3,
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
                    top: AppSpacing.sm,
                    start: AppSpacing.sm,
                    child: RankBadge(rank: place.rank),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(place.name, style: text.titleSmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        Icon(category.icon, size: AppSizes.iconXs, color: palette.textMuted),
                        const SizedBox(width: AppSpacing.xs),
                        Flexible(
                          child: Text(
                            category.label(l10n),
                            style: text.bodySmall?.copyWith(color: palette.textMuted),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
