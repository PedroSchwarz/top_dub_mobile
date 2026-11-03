import 'package:flutter/material.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/l10n/app_localizations.dart';

extension PlaceRegionLabel on PlaceRegion {
  String label(AppLocalizations l10n) => switch (this) {
    PlaceRegion.dublin => l10n.placesRegionDublin,
    PlaceRegion.ireland => l10n.placesRegionIreland,
  };
}

extension PlaceCategoryLabel on PlaceCategory? {
  String label(AppLocalizations l10n) => switch (this) {
    null => l10n.placesCategoryAll,
    PlaceCategory.history => l10n.placesCategoryHistory,
    PlaceCategory.museum => l10n.placesCategoryMuseum,
    PlaceCategory.nature => l10n.placesCategoryNature,
    PlaceCategory.landmark => l10n.placesCategoryLandmark,
    PlaceCategory.experience => l10n.placesCategoryExperience,
  };

  IconData get icon => switch (this) {
    null => Icons.apps_rounded,
    PlaceCategory.history => Icons.castle_outlined,
    PlaceCategory.museum => Icons.museum_outlined,
    PlaceCategory.nature => Icons.forest_outlined,
    PlaceCategory.landmark => Icons.location_city_rounded,
    PlaceCategory.experience => Icons.local_activity_outlined,
  };
}
