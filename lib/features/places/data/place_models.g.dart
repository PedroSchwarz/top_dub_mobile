// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'place_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Place _$PlaceFromJson(Map<String, dynamic> json) => _Place(
  id: json['id'] as String,
  rank: (json['rank'] as num).toInt(),
  name: json['name'] as String,
  category: json['category'] as String,
  region: json['region'] as String,
  summary: json['summary'] as String?,
  image: json['image'] as String?,
  lat: (json['lat'] as num?)?.toDouble(),
  lon: (json['lon'] as num?)?.toDouble(),
  distanceKm: (json['distance_km'] as num?)?.toDouble(),
  languages: (json['languages'] as num?)?.toInt() ?? 0,
  popularity: (json['popularity'] as num?)?.toDouble() ?? 0,
  wikipediaUrl: json['wikipedia_url'] as String,
  mapsUrl: json['maps_url'] as String?,
);

Map<String, dynamic> _$PlaceToJson(_Place instance) => <String, dynamic>{
  'id': instance.id,
  'rank': instance.rank,
  'name': instance.name,
  'category': instance.category,
  'region': instance.region,
  'summary': instance.summary,
  'image': instance.image,
  'lat': instance.lat,
  'lon': instance.lon,
  'distance_km': instance.distanceKm,
  'languages': instance.languages,
  'popularity': instance.popularity,
  'wikipedia_url': instance.wikipediaUrl,
  'maps_url': instance.mapsUrl,
};

_PlacesResult _$PlacesResultFromJson(Map<String, dynamic> json) => _PlacesResult(
  total: (json['total'] as num).toInt(),
  notes: (json['notes'] as List<dynamic>?)?.map((e) => e as String).toList() ?? const <String>[],
  results:
      (json['results'] as List<dynamic>?)?.map((e) => Place.fromJson(e as Map<String, dynamic>)).toList() ??
      const <Place>[],
);

Map<String, dynamic> _$PlacesResultToJson(_PlacesResult instance) => <String, dynamic>{
  'total': instance.total,
  'notes': instance.notes,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
