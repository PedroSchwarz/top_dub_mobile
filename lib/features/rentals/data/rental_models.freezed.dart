// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rental_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Listing {

 String get id; String get source; String get url; String get address; String? get locality; String? get eircode; String? get propertyType; double? get priceMonthly; int? get beds; int? get baths; String? get ber; String? get agent; bool get isPrivateLandlord; String get description; List<String> get features; double? get deposit; String? get availableFrom; String? get photo;/// Every photo of the property, full size, cover first.
 List<String> get photos; String? get listedAt; double? get lat; double? get lon;
/// Create a copy of Listing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListingCopyWith<Listing> get copyWith => _$ListingCopyWithImpl<Listing>(this as Listing, _$identity);

  /// Serializes this Listing to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Listing&&(identical(other.id, id) || other.id == id)&&(identical(other.source, source) || other.source == source)&&(identical(other.url, url) || other.url == url)&&(identical(other.address, address) || other.address == address)&&(identical(other.locality, locality) || other.locality == locality)&&(identical(other.eircode, eircode) || other.eircode == eircode)&&(identical(other.propertyType, propertyType) || other.propertyType == propertyType)&&(identical(other.priceMonthly, priceMonthly) || other.priceMonthly == priceMonthly)&&(identical(other.beds, beds) || other.beds == beds)&&(identical(other.baths, baths) || other.baths == baths)&&(identical(other.ber, ber) || other.ber == ber)&&(identical(other.agent, agent) || other.agent == agent)&&(identical(other.isPrivateLandlord, isPrivateLandlord) || other.isPrivateLandlord == isPrivateLandlord)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.features, features)&&(identical(other.deposit, deposit) || other.deposit == deposit)&&(identical(other.availableFrom, availableFrom) || other.availableFrom == availableFrom)&&(identical(other.photo, photo) || other.photo == photo)&&const DeepCollectionEquality().equals(other.photos, photos)&&(identical(other.listedAt, listedAt) || other.listedAt == listedAt)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,source,url,address,locality,eircode,propertyType,priceMonthly,beds,baths,ber,agent,isPrivateLandlord,description,const DeepCollectionEquality().hash(features),deposit,availableFrom,photo,const DeepCollectionEquality().hash(photos),listedAt,lat,lon]);

@override
String toString() {
  return 'Listing(id: $id, source: $source, url: $url, address: $address, locality: $locality, eircode: $eircode, propertyType: $propertyType, priceMonthly: $priceMonthly, beds: $beds, baths: $baths, ber: $ber, agent: $agent, isPrivateLandlord: $isPrivateLandlord, description: $description, features: $features, deposit: $deposit, availableFrom: $availableFrom, photo: $photo, photos: $photos, listedAt: $listedAt, lat: $lat, lon: $lon)';
}


}

/// @nodoc
abstract mixin class $ListingCopyWith<$Res>  {
  factory $ListingCopyWith(Listing value, $Res Function(Listing) _then) = _$ListingCopyWithImpl;
@useResult
$Res call({
 String id, String source, String url, String address, String? locality, String? eircode, String? propertyType, double? priceMonthly, int? beds, int? baths, String? ber, String? agent, bool isPrivateLandlord, String description, List<String> features, double? deposit, String? availableFrom, String? photo, List<String> photos, String? listedAt, double? lat, double? lon
});




}
/// @nodoc
class _$ListingCopyWithImpl<$Res>
    implements $ListingCopyWith<$Res> {
  _$ListingCopyWithImpl(this._self, this._then);

  final Listing _self;
  final $Res Function(Listing) _then;

/// Create a copy of Listing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? source = null,Object? url = null,Object? address = null,Object? locality = freezed,Object? eircode = freezed,Object? propertyType = freezed,Object? priceMonthly = freezed,Object? beds = freezed,Object? baths = freezed,Object? ber = freezed,Object? agent = freezed,Object? isPrivateLandlord = null,Object? description = null,Object? features = null,Object? deposit = freezed,Object? availableFrom = freezed,Object? photo = freezed,Object? photos = null,Object? listedAt = freezed,Object? lat = freezed,Object? lon = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,locality: freezed == locality ? _self.locality : locality // ignore: cast_nullable_to_non_nullable
as String?,eircode: freezed == eircode ? _self.eircode : eircode // ignore: cast_nullable_to_non_nullable
as String?,propertyType: freezed == propertyType ? _self.propertyType : propertyType // ignore: cast_nullable_to_non_nullable
as String?,priceMonthly: freezed == priceMonthly ? _self.priceMonthly : priceMonthly // ignore: cast_nullable_to_non_nullable
as double?,beds: freezed == beds ? _self.beds : beds // ignore: cast_nullable_to_non_nullable
as int?,baths: freezed == baths ? _self.baths : baths // ignore: cast_nullable_to_non_nullable
as int?,ber: freezed == ber ? _self.ber : ber // ignore: cast_nullable_to_non_nullable
as String?,agent: freezed == agent ? _self.agent : agent // ignore: cast_nullable_to_non_nullable
as String?,isPrivateLandlord: null == isPrivateLandlord ? _self.isPrivateLandlord : isPrivateLandlord // ignore: cast_nullable_to_non_nullable
as bool,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,features: null == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as List<String>,deposit: freezed == deposit ? _self.deposit : deposit // ignore: cast_nullable_to_non_nullable
as double?,availableFrom: freezed == availableFrom ? _self.availableFrom : availableFrom // ignore: cast_nullable_to_non_nullable
as String?,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as String?,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<String>,listedAt: freezed == listedAt ? _self.listedAt : listedAt // ignore: cast_nullable_to_non_nullable
as String?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _Listing implements Listing {
  const _Listing({required this.id, required this.source, required this.url, required this.address, this.locality, this.eircode, this.propertyType, this.priceMonthly, this.beds, this.baths, this.ber, this.agent, this.isPrivateLandlord = false, this.description = '', final  List<String> features = const <String>[], this.deposit, this.availableFrom, this.photo, final  List<String> photos = const <String>[], this.listedAt, this.lat, this.lon}): _features = features,_photos = photos;
  factory _Listing.fromJson(Map<String, dynamic> json) => _$ListingFromJson(json);

@override final  String id;
@override final  String source;
@override final  String url;
@override final  String address;
@override final  String? locality;
@override final  String? eircode;
@override final  String? propertyType;
@override final  double? priceMonthly;
@override final  int? beds;
@override final  int? baths;
@override final  String? ber;
@override final  String? agent;
@override@JsonKey() final  bool isPrivateLandlord;
@override@JsonKey() final  String description;
 final  List<String> _features;
@override@JsonKey() List<String> get features {
  if (_features is EqualUnmodifiableListView) return _features;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_features);
}

@override final  double? deposit;
@override final  String? availableFrom;
@override final  String? photo;
/// Every photo of the property, full size, cover first.
 final  List<String> _photos;
/// Every photo of the property, full size, cover first.
@override@JsonKey() List<String> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

@override final  String? listedAt;
@override final  double? lat;
@override final  double? lon;

/// Create a copy of Listing
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListingCopyWith<_Listing> get copyWith => __$ListingCopyWithImpl<_Listing>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Listing&&(identical(other.id, id) || other.id == id)&&(identical(other.source, source) || other.source == source)&&(identical(other.url, url) || other.url == url)&&(identical(other.address, address) || other.address == address)&&(identical(other.locality, locality) || other.locality == locality)&&(identical(other.eircode, eircode) || other.eircode == eircode)&&(identical(other.propertyType, propertyType) || other.propertyType == propertyType)&&(identical(other.priceMonthly, priceMonthly) || other.priceMonthly == priceMonthly)&&(identical(other.beds, beds) || other.beds == beds)&&(identical(other.baths, baths) || other.baths == baths)&&(identical(other.ber, ber) || other.ber == ber)&&(identical(other.agent, agent) || other.agent == agent)&&(identical(other.isPrivateLandlord, isPrivateLandlord) || other.isPrivateLandlord == isPrivateLandlord)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._features, _features)&&(identical(other.deposit, deposit) || other.deposit == deposit)&&(identical(other.availableFrom, availableFrom) || other.availableFrom == availableFrom)&&(identical(other.photo, photo) || other.photo == photo)&&const DeepCollectionEquality().equals(other._photos, _photos)&&(identical(other.listedAt, listedAt) || other.listedAt == listedAt)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,source,url,address,locality,eircode,propertyType,priceMonthly,beds,baths,ber,agent,isPrivateLandlord,description,const DeepCollectionEquality().hash(_features),deposit,availableFrom,photo,const DeepCollectionEquality().hash(_photos),listedAt,lat,lon]);

@override
String toString() {
  return 'Listing(id: $id, source: $source, url: $url, address: $address, locality: $locality, eircode: $eircode, propertyType: $propertyType, priceMonthly: $priceMonthly, beds: $beds, baths: $baths, ber: $ber, agent: $agent, isPrivateLandlord: $isPrivateLandlord, description: $description, features: $features, deposit: $deposit, availableFrom: $availableFrom, photo: $photo, photos: $photos, listedAt: $listedAt, lat: $lat, lon: $lon)';
}


}

/// @nodoc
abstract mixin class _$ListingCopyWith<$Res> implements $ListingCopyWith<$Res> {
  factory _$ListingCopyWith(_Listing value, $Res Function(_Listing) _then) = __$ListingCopyWithImpl;
@override @useResult
$Res call({
 String id, String source, String url, String address, String? locality, String? eircode, String? propertyType, double? priceMonthly, int? beds, int? baths, String? ber, String? agent, bool isPrivateLandlord, String description, List<String> features, double? deposit, String? availableFrom, String? photo, List<String> photos, String? listedAt, double? lat, double? lon
});




}
/// @nodoc
class __$ListingCopyWithImpl<$Res>
    implements _$ListingCopyWith<$Res> {
  __$ListingCopyWithImpl(this._self, this._then);

  final _Listing _self;
  final $Res Function(_Listing) _then;

/// Create a copy of Listing
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? source = null,Object? url = null,Object? address = null,Object? locality = freezed,Object? eircode = freezed,Object? propertyType = freezed,Object? priceMonthly = freezed,Object? beds = freezed,Object? baths = freezed,Object? ber = freezed,Object? agent = freezed,Object? isPrivateLandlord = null,Object? description = null,Object? features = null,Object? deposit = freezed,Object? availableFrom = freezed,Object? photo = freezed,Object? photos = null,Object? listedAt = freezed,Object? lat = freezed,Object? lon = freezed,}) {
  return _then(_Listing(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,locality: freezed == locality ? _self.locality : locality // ignore: cast_nullable_to_non_nullable
as String?,eircode: freezed == eircode ? _self.eircode : eircode // ignore: cast_nullable_to_non_nullable
as String?,propertyType: freezed == propertyType ? _self.propertyType : propertyType // ignore: cast_nullable_to_non_nullable
as String?,priceMonthly: freezed == priceMonthly ? _self.priceMonthly : priceMonthly // ignore: cast_nullable_to_non_nullable
as double?,beds: freezed == beds ? _self.beds : beds // ignore: cast_nullable_to_non_nullable
as int?,baths: freezed == baths ? _self.baths : baths // ignore: cast_nullable_to_non_nullable
as int?,ber: freezed == ber ? _self.ber : ber // ignore: cast_nullable_to_non_nullable
as String?,agent: freezed == agent ? _self.agent : agent // ignore: cast_nullable_to_non_nullable
as String?,isPrivateLandlord: null == isPrivateLandlord ? _self.isPrivateLandlord : isPrivateLandlord // ignore: cast_nullable_to_non_nullable
as bool,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,features: null == features ? _self._features : features // ignore: cast_nullable_to_non_nullable
as List<String>,deposit: freezed == deposit ? _self.deposit : deposit // ignore: cast_nullable_to_non_nullable
as double?,availableFrom: freezed == availableFrom ? _self.availableFrom : availableFrom // ignore: cast_nullable_to_non_nullable
as String?,photo: freezed == photo ? _self.photo : photo // ignore: cast_nullable_to_non_nullable
as String?,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<String>,listedAt: freezed == listedAt ? _self.listedAt : listedAt // ignore: cast_nullable_to_non_nullable
as String?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$ScoreBreakdown {

 double? get value; double? get location; double? get reviews; double? get perks;
/// Create a copy of ScoreBreakdown
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScoreBreakdownCopyWith<ScoreBreakdown> get copyWith => _$ScoreBreakdownCopyWithImpl<ScoreBreakdown>(this as ScoreBreakdown, _$identity);

  /// Serializes this ScoreBreakdown to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScoreBreakdown&&(identical(other.value, value) || other.value == value)&&(identical(other.location, location) || other.location == location)&&(identical(other.reviews, reviews) || other.reviews == reviews)&&(identical(other.perks, perks) || other.perks == perks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,value,location,reviews,perks);

@override
String toString() {
  return 'ScoreBreakdown(value: $value, location: $location, reviews: $reviews, perks: $perks)';
}


}

/// @nodoc
abstract mixin class $ScoreBreakdownCopyWith<$Res>  {
  factory $ScoreBreakdownCopyWith(ScoreBreakdown value, $Res Function(ScoreBreakdown) _then) = _$ScoreBreakdownCopyWithImpl;
@useResult
$Res call({
 double? value, double? location, double? reviews, double? perks
});




}
/// @nodoc
class _$ScoreBreakdownCopyWithImpl<$Res>
    implements $ScoreBreakdownCopyWith<$Res> {
  _$ScoreBreakdownCopyWithImpl(this._self, this._then);

  final ScoreBreakdown _self;
  final $Res Function(ScoreBreakdown) _then;

/// Create a copy of ScoreBreakdown
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,Object? location = freezed,Object? reviews = freezed,Object? perks = freezed,}) {
  return _then(_self.copyWith(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as double?,reviews: freezed == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as double?,perks: freezed == perks ? _self.perks : perks // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _ScoreBreakdown implements ScoreBreakdown {
  const _ScoreBreakdown({this.value, this.location, this.reviews, this.perks});
  factory _ScoreBreakdown.fromJson(Map<String, dynamic> json) => _$ScoreBreakdownFromJson(json);

@override final  double? value;
@override final  double? location;
@override final  double? reviews;
@override final  double? perks;

/// Create a copy of ScoreBreakdown
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScoreBreakdownCopyWith<_ScoreBreakdown> get copyWith => __$ScoreBreakdownCopyWithImpl<_ScoreBreakdown>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScoreBreakdownToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScoreBreakdown&&(identical(other.value, value) || other.value == value)&&(identical(other.location, location) || other.location == location)&&(identical(other.reviews, reviews) || other.reviews == reviews)&&(identical(other.perks, perks) || other.perks == perks));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,value,location,reviews,perks);

@override
String toString() {
  return 'ScoreBreakdown(value: $value, location: $location, reviews: $reviews, perks: $perks)';
}


}

/// @nodoc
abstract mixin class _$ScoreBreakdownCopyWith<$Res> implements $ScoreBreakdownCopyWith<$Res> {
  factory _$ScoreBreakdownCopyWith(_ScoreBreakdown value, $Res Function(_ScoreBreakdown) _then) = __$ScoreBreakdownCopyWithImpl;
@override @useResult
$Res call({
 double? value, double? location, double? reviews, double? perks
});




}
/// @nodoc
class __$ScoreBreakdownCopyWithImpl<$Res>
    implements _$ScoreBreakdownCopyWith<$Res> {
  __$ScoreBreakdownCopyWithImpl(this._self, this._then);

  final _ScoreBreakdown _self;
  final $Res Function(_ScoreBreakdown) _then;

/// Create a copy of ScoreBreakdown
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? location = freezed,Object? reviews = freezed,Object? perks = freezed,}) {
  return _then(_ScoreBreakdown(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as double?,reviews: freezed == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as double?,perks: freezed == perks ? _self.perks : perks // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$RankedListing {

 int get rank; double get score; ScoreBreakdown get breakdown; List<String> get perksFound; double? get distanceKm; int? get transitStopsNearby; double? get agentRating; int? get agentRatingCount; double? get areaMedianPrice; Listing get listing;
/// Create a copy of RankedListing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankedListingCopyWith<RankedListing> get copyWith => _$RankedListingCopyWithImpl<RankedListing>(this as RankedListing, _$identity);

  /// Serializes this RankedListing to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RankedListing&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.score, score) || other.score == score)&&(identical(other.breakdown, breakdown) || other.breakdown == breakdown)&&const DeepCollectionEquality().equals(other.perksFound, perksFound)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.transitStopsNearby, transitStopsNearby) || other.transitStopsNearby == transitStopsNearby)&&(identical(other.agentRating, agentRating) || other.agentRating == agentRating)&&(identical(other.agentRatingCount, agentRatingCount) || other.agentRatingCount == agentRatingCount)&&(identical(other.areaMedianPrice, areaMedianPrice) || other.areaMedianPrice == areaMedianPrice)&&(identical(other.listing, listing) || other.listing == listing));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rank,score,breakdown,const DeepCollectionEquality().hash(perksFound),distanceKm,transitStopsNearby,agentRating,agentRatingCount,areaMedianPrice,listing);

@override
String toString() {
  return 'RankedListing(rank: $rank, score: $score, breakdown: $breakdown, perksFound: $perksFound, distanceKm: $distanceKm, transitStopsNearby: $transitStopsNearby, agentRating: $agentRating, agentRatingCount: $agentRatingCount, areaMedianPrice: $areaMedianPrice, listing: $listing)';
}


}

/// @nodoc
abstract mixin class $RankedListingCopyWith<$Res>  {
  factory $RankedListingCopyWith(RankedListing value, $Res Function(RankedListing) _then) = _$RankedListingCopyWithImpl;
@useResult
$Res call({
 int rank, double score, ScoreBreakdown breakdown, List<String> perksFound, double? distanceKm, int? transitStopsNearby, double? agentRating, int? agentRatingCount, double? areaMedianPrice, Listing listing
});


$ScoreBreakdownCopyWith<$Res> get breakdown;$ListingCopyWith<$Res> get listing;

}
/// @nodoc
class _$RankedListingCopyWithImpl<$Res>
    implements $RankedListingCopyWith<$Res> {
  _$RankedListingCopyWithImpl(this._self, this._then);

  final RankedListing _self;
  final $Res Function(RankedListing) _then;

/// Create a copy of RankedListing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rank = null,Object? score = null,Object? breakdown = null,Object? perksFound = null,Object? distanceKm = freezed,Object? transitStopsNearby = freezed,Object? agentRating = freezed,Object? agentRatingCount = freezed,Object? areaMedianPrice = freezed,Object? listing = null,}) {
  return _then(_self.copyWith(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,breakdown: null == breakdown ? _self.breakdown : breakdown // ignore: cast_nullable_to_non_nullable
as ScoreBreakdown,perksFound: null == perksFound ? _self.perksFound : perksFound // ignore: cast_nullable_to_non_nullable
as List<String>,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,transitStopsNearby: freezed == transitStopsNearby ? _self.transitStopsNearby : transitStopsNearby // ignore: cast_nullable_to_non_nullable
as int?,agentRating: freezed == agentRating ? _self.agentRating : agentRating // ignore: cast_nullable_to_non_nullable
as double?,agentRatingCount: freezed == agentRatingCount ? _self.agentRatingCount : agentRatingCount // ignore: cast_nullable_to_non_nullable
as int?,areaMedianPrice: freezed == areaMedianPrice ? _self.areaMedianPrice : areaMedianPrice // ignore: cast_nullable_to_non_nullable
as double?,listing: null == listing ? _self.listing : listing // ignore: cast_nullable_to_non_nullable
as Listing,
  ));
}
/// Create a copy of RankedListing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScoreBreakdownCopyWith<$Res> get breakdown {
  
  return $ScoreBreakdownCopyWith<$Res>(_self.breakdown, (value) {
    return _then(_self.copyWith(breakdown: value));
  });
}/// Create a copy of RankedListing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListingCopyWith<$Res> get listing {
  
  return $ListingCopyWith<$Res>(_self.listing, (value) {
    return _then(_self.copyWith(listing: value));
  });
}
}



/// @nodoc
@JsonSerializable()

class _RankedListing implements RankedListing {
  const _RankedListing({required this.rank, required this.score, required this.breakdown, final  List<String> perksFound = const <String>[], this.distanceKm, this.transitStopsNearby, this.agentRating, this.agentRatingCount, this.areaMedianPrice, required this.listing}): _perksFound = perksFound;
  factory _RankedListing.fromJson(Map<String, dynamic> json) => _$RankedListingFromJson(json);

@override final  int rank;
@override final  double score;
@override final  ScoreBreakdown breakdown;
 final  List<String> _perksFound;
@override@JsonKey() List<String> get perksFound {
  if (_perksFound is EqualUnmodifiableListView) return _perksFound;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_perksFound);
}

@override final  double? distanceKm;
@override final  int? transitStopsNearby;
@override final  double? agentRating;
@override final  int? agentRatingCount;
@override final  double? areaMedianPrice;
@override final  Listing listing;

/// Create a copy of RankedListing
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RankedListingCopyWith<_RankedListing> get copyWith => __$RankedListingCopyWithImpl<_RankedListing>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RankedListingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RankedListing&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.score, score) || other.score == score)&&(identical(other.breakdown, breakdown) || other.breakdown == breakdown)&&const DeepCollectionEquality().equals(other._perksFound, _perksFound)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.transitStopsNearby, transitStopsNearby) || other.transitStopsNearby == transitStopsNearby)&&(identical(other.agentRating, agentRating) || other.agentRating == agentRating)&&(identical(other.agentRatingCount, agentRatingCount) || other.agentRatingCount == agentRatingCount)&&(identical(other.areaMedianPrice, areaMedianPrice) || other.areaMedianPrice == areaMedianPrice)&&(identical(other.listing, listing) || other.listing == listing));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,rank,score,breakdown,const DeepCollectionEquality().hash(_perksFound),distanceKm,transitStopsNearby,agentRating,agentRatingCount,areaMedianPrice,listing);

@override
String toString() {
  return 'RankedListing(rank: $rank, score: $score, breakdown: $breakdown, perksFound: $perksFound, distanceKm: $distanceKm, transitStopsNearby: $transitStopsNearby, agentRating: $agentRating, agentRatingCount: $agentRatingCount, areaMedianPrice: $areaMedianPrice, listing: $listing)';
}


}

/// @nodoc
abstract mixin class _$RankedListingCopyWith<$Res> implements $RankedListingCopyWith<$Res> {
  factory _$RankedListingCopyWith(_RankedListing value, $Res Function(_RankedListing) _then) = __$RankedListingCopyWithImpl;
@override @useResult
$Res call({
 int rank, double score, ScoreBreakdown breakdown, List<String> perksFound, double? distanceKm, int? transitStopsNearby, double? agentRating, int? agentRatingCount, double? areaMedianPrice, Listing listing
});


@override $ScoreBreakdownCopyWith<$Res> get breakdown;@override $ListingCopyWith<$Res> get listing;

}
/// @nodoc
class __$RankedListingCopyWithImpl<$Res>
    implements _$RankedListingCopyWith<$Res> {
  __$RankedListingCopyWithImpl(this._self, this._then);

  final _RankedListing _self;
  final $Res Function(_RankedListing) _then;

/// Create a copy of RankedListing
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rank = null,Object? score = null,Object? breakdown = null,Object? perksFound = null,Object? distanceKm = freezed,Object? transitStopsNearby = freezed,Object? agentRating = freezed,Object? agentRatingCount = freezed,Object? areaMedianPrice = freezed,Object? listing = null,}) {
  return _then(_RankedListing(
rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,breakdown: null == breakdown ? _self.breakdown : breakdown // ignore: cast_nullable_to_non_nullable
as ScoreBreakdown,perksFound: null == perksFound ? _self._perksFound : perksFound // ignore: cast_nullable_to_non_nullable
as List<String>,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,transitStopsNearby: freezed == transitStopsNearby ? _self.transitStopsNearby : transitStopsNearby // ignore: cast_nullable_to_non_nullable
as int?,agentRating: freezed == agentRating ? _self.agentRating : agentRating // ignore: cast_nullable_to_non_nullable
as double?,agentRatingCount: freezed == agentRatingCount ? _self.agentRatingCount : agentRatingCount // ignore: cast_nullable_to_non_nullable
as int?,areaMedianPrice: freezed == areaMedianPrice ? _self.areaMedianPrice : areaMedianPrice // ignore: cast_nullable_to_non_nullable
as double?,listing: null == listing ? _self.listing : listing // ignore: cast_nullable_to_non_nullable
as Listing,
  ));
}

/// Create a copy of RankedListing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScoreBreakdownCopyWith<$Res> get breakdown {
  
  return $ScoreBreakdownCopyWith<$Res>(_self.breakdown, (value) {
    return _then(_self.copyWith(breakdown: value));
  });
}/// Create a copy of RankedListing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListingCopyWith<$Res> get listing {
  
  return $ListingCopyWith<$Res>(_self.listing, (value) {
    return _then(_self.copyWith(listing: value));
  });
}
}


/// @nodoc
mixin _$RentalSearchResult {

 int get totalScraped; int get returned; Map<String, double> get weights; List<String> get notes; List<RankedListing> get results;
/// Create a copy of RentalSearchResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RentalSearchResultCopyWith<RentalSearchResult> get copyWith => _$RentalSearchResultCopyWithImpl<RentalSearchResult>(this as RentalSearchResult, _$identity);

  /// Serializes this RentalSearchResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RentalSearchResult&&(identical(other.totalScraped, totalScraped) || other.totalScraped == totalScraped)&&(identical(other.returned, returned) || other.returned == returned)&&const DeepCollectionEquality().equals(other.weights, weights)&&const DeepCollectionEquality().equals(other.notes, notes)&&const DeepCollectionEquality().equals(other.results, results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalScraped,returned,const DeepCollectionEquality().hash(weights),const DeepCollectionEquality().hash(notes),const DeepCollectionEquality().hash(results));

@override
String toString() {
  return 'RentalSearchResult(totalScraped: $totalScraped, returned: $returned, weights: $weights, notes: $notes, results: $results)';
}


}

/// @nodoc
abstract mixin class $RentalSearchResultCopyWith<$Res>  {
  factory $RentalSearchResultCopyWith(RentalSearchResult value, $Res Function(RentalSearchResult) _then) = _$RentalSearchResultCopyWithImpl;
@useResult
$Res call({
 int totalScraped, int returned, Map<String, double> weights, List<String> notes, List<RankedListing> results
});




}
/// @nodoc
class _$RentalSearchResultCopyWithImpl<$Res>
    implements $RentalSearchResultCopyWith<$Res> {
  _$RentalSearchResultCopyWithImpl(this._self, this._then);

  final RentalSearchResult _self;
  final $Res Function(RentalSearchResult) _then;

/// Create a copy of RentalSearchResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalScraped = null,Object? returned = null,Object? weights = null,Object? notes = null,Object? results = null,}) {
  return _then(_self.copyWith(
totalScraped: null == totalScraped ? _self.totalScraped : totalScraped // ignore: cast_nullable_to_non_nullable
as int,returned: null == returned ? _self.returned : returned // ignore: cast_nullable_to_non_nullable
as int,weights: null == weights ? _self.weights : weights // ignore: cast_nullable_to_non_nullable
as Map<String, double>,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as List<String>,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<RankedListing>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _RentalSearchResult implements RentalSearchResult {
  const _RentalSearchResult({required this.totalScraped, required this.returned, final  Map<String, double> weights = const <String, double>{}, final  List<String> notes = const <String>[], final  List<RankedListing> results = const <RankedListing>[]}): _weights = weights,_notes = notes,_results = results;
  factory _RentalSearchResult.fromJson(Map<String, dynamic> json) => _$RentalSearchResultFromJson(json);

@override final  int totalScraped;
@override final  int returned;
 final  Map<String, double> _weights;
@override@JsonKey() Map<String, double> get weights {
  if (_weights is EqualUnmodifiableMapView) return _weights;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_weights);
}

 final  List<String> _notes;
@override@JsonKey() List<String> get notes {
  if (_notes is EqualUnmodifiableListView) return _notes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notes);
}

 final  List<RankedListing> _results;
@override@JsonKey() List<RankedListing> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of RentalSearchResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RentalSearchResultCopyWith<_RentalSearchResult> get copyWith => __$RentalSearchResultCopyWithImpl<_RentalSearchResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RentalSearchResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RentalSearchResult&&(identical(other.totalScraped, totalScraped) || other.totalScraped == totalScraped)&&(identical(other.returned, returned) || other.returned == returned)&&const DeepCollectionEquality().equals(other._weights, _weights)&&const DeepCollectionEquality().equals(other._notes, _notes)&&const DeepCollectionEquality().equals(other._results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,totalScraped,returned,const DeepCollectionEquality().hash(_weights),const DeepCollectionEquality().hash(_notes),const DeepCollectionEquality().hash(_results));

@override
String toString() {
  return 'RentalSearchResult(totalScraped: $totalScraped, returned: $returned, weights: $weights, notes: $notes, results: $results)';
}


}

/// @nodoc
abstract mixin class _$RentalSearchResultCopyWith<$Res> implements $RentalSearchResultCopyWith<$Res> {
  factory _$RentalSearchResultCopyWith(_RentalSearchResult value, $Res Function(_RentalSearchResult) _then) = __$RentalSearchResultCopyWithImpl;
@override @useResult
$Res call({
 int totalScraped, int returned, Map<String, double> weights, List<String> notes, List<RankedListing> results
});




}
/// @nodoc
class __$RentalSearchResultCopyWithImpl<$Res>
    implements _$RentalSearchResultCopyWith<$Res> {
  __$RentalSearchResultCopyWithImpl(this._self, this._then);

  final _RentalSearchResult _self;
  final $Res Function(_RentalSearchResult) _then;

/// Create a copy of RentalSearchResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalScraped = null,Object? returned = null,Object? weights = null,Object? notes = null,Object? results = null,}) {
  return _then(_RentalSearchResult(
totalScraped: null == totalScraped ? _self.totalScraped : totalScraped // ignore: cast_nullable_to_non_nullable
as int,returned: null == returned ? _self.returned : returned // ignore: cast_nullable_to_non_nullable
as int,weights: null == weights ? _self._weights : weights // ignore: cast_nullable_to_non_nullable
as Map<String, double>,notes: null == notes ? _self._notes : notes // ignore: cast_nullable_to_non_nullable
as List<String>,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<RankedListing>,
  ));
}


}

// dart format on
