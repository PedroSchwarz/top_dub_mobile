import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/places/presentation/widgets/place_labels.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// Region switch plus single-choice category chips.
class PlacesControls extends StatelessWidget {
  const PlacesControls({required this.query, required this.onChanged, super.key});

  final PlacesQuery query;
  final ValueChanged<PlacesQuery> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            label: l10n.placesRegionLabel,
            container: true,
            child: SegmentedButton<PlaceRegion>(
              showSelectedIcon: false,
              segments: [
                for (final r in PlaceRegion.values)
                  ButtonSegment(
                    value: r,
                    label: Text(r.label(l10n)),
                    icon: Icon(r == PlaceRegion.dublin ? Icons.location_city_rounded : Icons.map_outlined),
                  ),
              ],
              selected: {query.region},
              onSelectionChanged: (s) => onChanged(query.copyWith(region: s.single)),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Semantics(
            label: l10n.placesCategoryLabel,
            container: true,
            explicitChildNodes: true,
            child: Wrap(
              spacing: AppSpacing.sm,
              // Chips already pad themselves to a 48dp tap target.
              runSpacing: AppSpacing.none,
              children: [
                for (final c in <PlaceCategory?>[null, ...PlaceCategory.values])
                  ChoiceChip(
                    avatar: Icon(c.icon, size: AppSizes.iconSm),
                    showCheckmark: false,
                    label: Text(c.label(l10n)),
                    selected: query.category == c,
                    onSelected: (_) => onChanged(query.copyWith(category: c)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
