import 'package:freezed_annotation/freezed_annotation.dart';

part 'place_models.freezed.dart';
part 'place_models.g.dart';

enum PlaceRegion {
  dublin('dublin'),

  /// The whole country, Dublin included.
  ireland('ireland');

  const PlaceRegion(this.wire);
  final String wire;
}

enum PlaceCategory {
  history('history'),
  museum('museum'),
  nature('nature'),
  landmark('landmark'),
  experience('experience');

  const PlaceCategory(this.wire);
  final String wire;

  static PlaceCategory? fromWire(String? wire) => values.where((c) => c.wire == wire).firstOrNull;
}

@freezed
abstract class Place with _$Place {
  const factory Place({
    required String id,
    required int rank,
    required String name,

    /// Wire value; see [PlaceCategory.fromWire]. Unknown values are kept, not dropped.
    required String category,
    required String region,
    String? summary,
    String? image,
    double? lat,
    double? lon,

    /// Straight-line distance from O'Connell Bridge.
    double? distanceKm,

    /// Wikipedia language editions covering the place: the popularity signal.
    @Default(0) int languages,

    /// [languages] relative to the best-known place (0–1).
    @Default(0) double popularity,
    required String wikipediaUrl,
    String? mapsUrl,
  }) = _Place;

  factory Place.fromJson(Map<String, dynamic> json) => _$PlaceFromJson(json);
}

@freezed
abstract class PlacesResult with _$PlacesResult {
  const factory PlacesResult({
    required int total,
    @Default(<String>[]) List<String> notes,
    @Default(<Place>[]) List<Place> results,
  }) = _PlacesResult;

  factory PlacesResult.fromJson(Map<String, dynamic> json) => _$PlacesResultFromJson(json);
}

@freezed
abstract class PlacesQuery with _$PlacesQuery {
  const PlacesQuery._();

  const factory PlacesQuery({@Default(PlaceRegion.dublin) PlaceRegion region, PlaceCategory? category}) = _PlacesQuery;

  Map<String, Object?> toQuery() => {'region': region.wire, 'category': category?.wire, 'limit': 100};
}
