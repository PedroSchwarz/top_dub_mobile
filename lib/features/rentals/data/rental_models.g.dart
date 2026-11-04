// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rental_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Listing _$ListingFromJson(Map<String, dynamic> json) => _Listing(
  id: json['id'] as String,
  source: json['source'] as String,
  url: json['url'] as String,
  address: json['address'] as String,
  locality: json['locality'] as String?,
  eircode: json['eircode'] as String?,
  propertyType: json['property_type'] as String?,
  priceMonthly: (json['price_monthly'] as num?)?.toDouble(),
  beds: (json['beds'] as num?)?.toInt(),
  baths: (json['baths'] as num?)?.toInt(),
  ber: json['ber'] as String?,
  agent: json['agent'] as String?,
  isPrivateLandlord: json['is_private_landlord'] as bool? ?? false,
  description: json['description'] as String? ?? '',
  features:
      (json['features'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  deposit: (json['deposit'] as num?)?.toDouble(),
  availableFrom: json['available_from'] as String?,
  photo: json['photo'] as String?,
  photos:
      (json['photos'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  listedAt: json['listed_at'] as String?,
  lat: (json['lat'] as num?)?.toDouble(),
  lon: (json['lon'] as num?)?.toDouble(),
);

Map<String, dynamic> _$ListingToJson(_Listing instance) => <String, dynamic>{
  'id': instance.id,
  'source': instance.source,
  'url': instance.url,
  'address': instance.address,
  'locality': instance.locality,
  'eircode': instance.eircode,
  'property_type': instance.propertyType,
  'price_monthly': instance.priceMonthly,
  'beds': instance.beds,
  'baths': instance.baths,
  'ber': instance.ber,
  'agent': instance.agent,
  'is_private_landlord': instance.isPrivateLandlord,
  'description': instance.description,
  'features': instance.features,
  'deposit': instance.deposit,
  'available_from': instance.availableFrom,
  'photo': instance.photo,
  'photos': instance.photos,
  'listed_at': instance.listedAt,
  'lat': instance.lat,
  'lon': instance.lon,
};

_ScoreBreakdown _$ScoreBreakdownFromJson(Map<String, dynamic> json) =>
    _ScoreBreakdown(
      value: (json['value'] as num?)?.toDouble(),
      location: (json['location'] as num?)?.toDouble(),
      reviews: (json['reviews'] as num?)?.toDouble(),
      perks: (json['perks'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$ScoreBreakdownToJson(_ScoreBreakdown instance) =>
    <String, dynamic>{
      'value': instance.value,
      'location': instance.location,
      'reviews': instance.reviews,
      'perks': instance.perks,
    };

_RankedListing _$RankedListingFromJson(Map<String, dynamic> json) =>
    _RankedListing(
      rank: (json['rank'] as num).toInt(),
      score: (json['score'] as num).toDouble(),
      breakdown: ScoreBreakdown.fromJson(
        json['breakdown'] as Map<String, dynamic>,
      ),
      perksFound:
          (json['perks_found'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      distanceKm: (json['distance_km'] as num?)?.toDouble(),
      transitStopsNearby: (json['transit_stops_nearby'] as num?)?.toInt(),
      agentRating: (json['agent_rating'] as num?)?.toDouble(),
      agentRatingCount: (json['agent_rating_count'] as num?)?.toInt(),
      areaMedianPrice: (json['area_median_price'] as num?)?.toDouble(),
      listing: Listing.fromJson(json['listing'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RankedListingToJson(_RankedListing instance) =>
    <String, dynamic>{
      'rank': instance.rank,
      'score': instance.score,
      'breakdown': instance.breakdown.toJson(),
      'perks_found': instance.perksFound,
      'distance_km': instance.distanceKm,
      'transit_stops_nearby': instance.transitStopsNearby,
      'agent_rating': instance.agentRating,
      'agent_rating_count': instance.agentRatingCount,
      'area_median_price': instance.areaMedianPrice,
      'listing': instance.listing.toJson(),
    };

_RentalSearchResult _$RentalSearchResultFromJson(Map<String, dynamic> json) =>
    _RentalSearchResult(
      totalScraped: (json['total_scraped'] as num).toInt(),
      returned: (json['returned'] as num).toInt(),
      weights:
          (json['weights'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toDouble()),
          ) ??
          const <String, double>{},
      notes:
          (json['notes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      results:
          (json['results'] as List<dynamic>?)
              ?.map((e) => RankedListing.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <RankedListing>[],
    );

Map<String, dynamic> _$RentalSearchResultToJson(_RentalSearchResult instance) =>
    <String, dynamic>{
      'total_scraped': instance.totalScraped,
      'returned': instance.returned,
      'weights': instance.weights,
      'notes': instance.notes,
      'results': instance.results.map((e) => e.toJson()).toList(),
    };
