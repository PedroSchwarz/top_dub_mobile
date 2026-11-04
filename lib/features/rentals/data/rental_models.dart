import 'package:freezed_annotation/freezed_annotation.dart';

part 'rental_models.freezed.dart';
part 'rental_models.g.dart';

/// One MyHome.ie listing, as the backend scraped it.
@freezed
abstract class Listing with _$Listing {
  const factory Listing({
    required String id,
    required String source,
    required String url,
    required String address,
    String? locality,
    String? eircode,
    String? propertyType,
    double? priceMonthly,
    int? beds,
    int? baths,
    String? ber,
    String? agent,
    @Default(false) bool isPrivateLandlord,
    @Default('') String description,
    @Default(<String>[]) List<String> features,
    double? deposit,
    String? availableFrom,
    String? photo,

    /// Every photo of the property, full size, cover first.
    @Default(<String>[]) List<String> photos,
    String? listedAt,
    double? lat,
    double? lon,
  }) = _Listing;

  factory Listing.fromJson(Map<String, dynamic> json) => _$ListingFromJson(json);
}

/// Each component is 0–1, or null when the backend had no data for it.
@freezed
abstract class ScoreBreakdown with _$ScoreBreakdown {
  const factory ScoreBreakdown({double? value, double? location, double? reviews, double? perks}) = _ScoreBreakdown;

  factory ScoreBreakdown.fromJson(Map<String, dynamic> json) => _$ScoreBreakdownFromJson(json);
}

@freezed
abstract class RankedListing with _$RankedListing {
  const factory RankedListing({
    required int rank,
    required double score,
    required ScoreBreakdown breakdown,
    @Default(<String>[]) List<String> perksFound,
    double? distanceKm,
    int? transitStopsNearby,
    double? agentRating,
    int? agentRatingCount,
    double? areaMedianPrice,
    required Listing listing,
  }) = _RankedListing;

  factory RankedListing.fromJson(Map<String, dynamic> json) => _$RankedListingFromJson(json);
}

@freezed
abstract class RentalSearchResult with _$RentalSearchResult {
  const factory RentalSearchResult({
    required int totalScraped,
    required int returned,
    @Default(<String, double>{}) Map<String, double> weights,
    @Default(<String>[]) List<String> notes,
    @Default(<RankedListing>[]) List<RankedListing> results,
  }) = _RentalSearchResult;

  factory RentalSearchResult.fromJson(Map<String, dynamic> json) => _$RentalSearchResultFromJson(json);
}
