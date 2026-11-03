import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/places/presentation/widgets/place_labels.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// Filter bar pinned under the app bar: a region switch and a single row of
/// category chips that scrolls sideways, so the results keep the screen.
class PlacesControls extends StatelessWidget {
  const PlacesControls({required this.query, required this.onChanged, super.key});

  final PlacesQuery query;
  final ValueChanged<PlacesQuery> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.palette.canvas,
        border: Border(bottom: BorderSide(color: context.palette.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 0),
            child: LayoutBuilder(
              // Full width on phones (thumb-sized halves), natural width on wider windows.
              builder: (context, constraints) => Align(
                alignment: AlignmentDirectional.centerStart,
                child: SizedBox(
                  width: constraints.maxWidth < 600 ? constraints.maxWidth : null,
                  child: Semantics(
                    label: l10n.placesRegionLabel,
                    container: true,
                    child: SegmentedButton<PlaceRegion>(
                      showSelectedIcon: false,
                      segments: [
                        for (final r in PlaceRegion.values)
                          ButtonSegment(
                            value: r,
                            label: Text(r.label(l10n)),
                            icon: Icon(
                              r == PlaceRegion.dublin ? Icons.location_city_rounded : Icons.map_outlined,
                              size: AppSizes.iconMd,
                            ),
                          ),
                      ],
                      selected: {query.region},
                      onSelectionChanged: (s) => onChanged(query.copyWith(region: s.single)),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Semantics(
            label: l10n.placesCategoryLabel,
            container: true,
            explicitChildNodes: true,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.xs, AppSpacing.lg, AppSpacing.xs),
              child: Row(
                children: [
                  for (final (i, c) in <PlaceCategory?>[null, ...PlaceCategory.values].indexed) ...[
                    if (i > 0) const SizedBox(width: AppSpacing.sm),
                    ChoiceChip(
                      avatar: Icon(
                        c.icon,
                        size: AppSizes.iconSm,
                        color: query.category == c ? context.colors.onPrimary : context.palette.textMuted,
                      ),
                      showCheckmark: false,
                      label: Text(c.label(l10n)),
                      selected: query.category == c,
                      onSelected: (_) => onChanged(query.copyWith(category: c)),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
