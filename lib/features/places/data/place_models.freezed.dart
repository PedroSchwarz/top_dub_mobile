// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'place_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Place {

 String get id; int get rank; String get name;/// Wire value; see [PlaceCategory.fromWire]. Unknown values are kept, not dropped.
 String get category; String get region; String? get summary; String? get image; double? get lat; double? get lon;/// Straight-line distance from O'Connell Bridge.
 double? get distanceKm;/// Wikipedia language editions covering the place: the popularity signal.
 int get languages;/// [languages] relative to the best-known place (0–1).
 double get popularity; String get wikipediaUrl; String? get mapsUrl;
/// Create a copy of Place
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaceCopyWith<Place> get copyWith => _$PlaceCopyWithImpl<Place>(this as Place, _$identity);

  /// Serializes this Place to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Place&&(identical(other.id, id) || other.id == id)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.region, region) || other.region == region)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.image, image) || other.image == image)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.languages, languages) || other.languages == languages)&&(identical(other.popularity, popularity) || other.popularity == popularity)&&(identical(other.wikipediaUrl, wikipediaUrl) || other.wikipediaUrl == wikipediaUrl)&&(identical(other.mapsUrl, mapsUrl) || other.mapsUrl == mapsUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,rank,name,category,region,summary,image,lat,lon,distanceKm,languages,popularity,wikipediaUrl,mapsUrl);

@override
String toString() {
  return 'Place(id: $id, rank: $rank, name: $name, category: $category, region: $region, summary: $summary, image: $image, lat: $lat, lon: $lon, distanceKm: $distanceKm, languages: $languages, popularity: $popularity, wikipediaUrl: $wikipediaUrl, mapsUrl: $mapsUrl)';
}


}

/// @nodoc
abstract mixin class $PlaceCopyWith<$Res>  {
  factory $PlaceCopyWith(Place value, $Res Function(Place) _then) = _$PlaceCopyWithImpl;
@useResult
$Res call({
 String id, int rank, String name, String category, String region, String? summary, String? image, double? lat, double? lon, double? distanceKm, int languages, double popularity, String wikipediaUrl, String? mapsUrl
});




}
/// @nodoc
class _$PlaceCopyWithImpl<$Res>
    implements $PlaceCopyWith<$Res> {
  _$PlaceCopyWithImpl(this._self, this._then);

  final Place _self;
  final $Res Function(Place) _then;

/// Create a copy of Place
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? rank = null,Object? name = null,Object? category = null,Object? region = null,Object? summary = freezed,Object? image = freezed,Object? lat = freezed,Object? lon = freezed,Object? distanceKm = freezed,Object? languages = null,Object? popularity = null,Object? wikipediaUrl = null,Object? mapsUrl = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,region: null == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as int,popularity: null == popularity ? _self.popularity : popularity // ignore: cast_nullable_to_non_nullable
as double,wikipediaUrl: null == wikipediaUrl ? _self.wikipediaUrl : wikipediaUrl // ignore: cast_nullable_to_non_nullable
as String,mapsUrl: freezed == mapsUrl ? _self.mapsUrl : mapsUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _Place implements Place {
  const _Place({required this.id, required this.rank, required this.name, required this.category, required this.region, this.summary, this.image, this.lat, this.lon, this.distanceKm, this.languages = 0, this.popularity = 0, required this.wikipediaUrl, this.mapsUrl});
  factory _Place.fromJson(Map<String, dynamic> json) => _$PlaceFromJson(json);

@override final  String id;
@override final  int rank;
@override final  String name;
/// Wire value; see [PlaceCategory.fromWire]. Unknown values are kept, not dropped.
@override final  String category;
@override final  String region;
@override final  String? summary;
@override final  String? image;
@override final  double? lat;
@override final  double? lon;
/// Straight-line distance from O'Connell Bridge.
@override final  double? distanceKm;
/// Wikipedia language editions covering the place: the popularity signal.
@override@JsonKey() final  int languages;
/// [languages] relative to the best-known place (0–1).
@override@JsonKey() final  double popularity;
@override final  String wikipediaUrl;
@override final  String? mapsUrl;

/// Create a copy of Place
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaceCopyWith<_Place> get copyWith => __$PlaceCopyWithImpl<_Place>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Place&&(identical(other.id, id) || other.id == id)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.region, region) || other.region == region)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.image, image) || other.image == image)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.languages, languages) || other.languages == languages)&&(identical(other.popularity, popularity) || other.popularity == popularity)&&(identical(other.wikipediaUrl, wikipediaUrl) || other.wikipediaUrl == wikipediaUrl)&&(identical(other.mapsUrl, mapsUrl) || other.mapsUrl == mapsUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,rank,name,category,region,summary,image,lat,lon,distanceKm,languages,popularity,wikipediaUrl,mapsUrl);

@override
String toString() {
  return 'Place(id: $id, rank: $rank, name: $name, category: $category, region: $region, summary: $summary, image: $image, lat: $lat, lon: $lon, distanceKm: $distanceKm, languages: $languages, popularity: $popularity, wikipediaUrl: $wikipediaUrl, mapsUrl: $mapsUrl)';
}


}

/// @nodoc
abstract mixin class _$PlaceCopyWith<$Res> implements $PlaceCopyWith<$Res> {
  factory _$PlaceCopyWith(_Place value, $Res Function(_Place) _then) = __$PlaceCopyWithImpl;
@override @useResult
$Res call({
 String id, int rank, String name, String category, String region, String? summary, String? image, double? lat, double? lon, double? distanceKm, int languages, double popularity, String wikipediaUrl, String? mapsUrl
});




}
/// @nodoc
class __$PlaceCopyWithImpl<$Res>
    implements _$PlaceCopyWith<$Res> {
  __$PlaceCopyWithImpl(this._self, this._then);

  final _Place _self;
  final $Res Function(_Place) _then;

/// Create a copy of Place
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? rank = null,Object? name = null,Object? category = null,Object? region = null,Object? summary = freezed,Object? image = freezed,Object? lat = freezed,Object? lon = freezed,Object? distanceKm = freezed,Object? languages = null,Object? popularity = null,Object? wikipediaUrl = null,Object? mapsUrl = freezed,}) {
  return _then(_Place(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,region: null == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as int,popularity: null == popularity ? _self.popularity : popularity // ignore: cast_nullable_to_non_nullable
as double,wikipediaUrl: null == wikipediaUrl ? _self.wikipediaUrl : wikipediaUrl // ignore: cast_nullable_to_non_nullable
as String,mapsUrl: freezed == mapsUrl ? _self.mapsUrl : mapsUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PlacesResult {

 int get total; List<String> get notes; List<Place> get results;
/// Create a copy of PlacesResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacesResultCopyWith<PlacesResult> get copyWith => _$PlacesResultCopyWithImpl<PlacesResult>(this as PlacesResult, _$identity);

  /// Serializes this PlacesResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesResult&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.notes, notes)&&const DeepCollectionEquality().equals(other.results, results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,const DeepCollectionEquality().hash(notes),const DeepCollectionEquality().hash(results));

@override
String toString() {
  return 'PlacesResult(total: $total, notes: $notes, results: $results)';
}


}

/// @nodoc
abstract mixin class $PlacesResultCopyWith<$Res>  {
  factory $PlacesResultCopyWith(PlacesResult value, $Res Function(PlacesResult) _then) = _$PlacesResultCopyWithImpl;
@useResult
$Res call({
 int total, List<String> notes, List<Place> results
});




}
/// @nodoc
class _$PlacesResultCopyWithImpl<$Res>
    implements $PlacesResultCopyWith<$Res> {
  _$PlacesResultCopyWithImpl(this._self, this._then);

  final PlacesResult _self;
  final $Res Function(PlacesResult) _then;

/// Create a copy of PlacesResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? notes = null,Object? results = null,}) {
  return _then(_self.copyWith(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as List<String>,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<Place>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _PlacesResult implements PlacesResult {
  const _PlacesResult({required this.total, final  List<String> notes = const <String>[], final  List<Place> results = const <Place>[]}): _notes = notes,_results = results;
  factory _PlacesResult.fromJson(Map<String, dynamic> json) => _$PlacesResultFromJson(json);

@override final  int total;
 final  List<String> _notes;
@override@JsonKey() List<String> get notes {
  if (_notes is EqualUnmodifiableListView) return _notes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notes);
}

 final  List<Place> _results;
@override@JsonKey() List<Place> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of PlacesResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlacesResultCopyWith<_PlacesResult> get copyWith => __$PlacesResultCopyWithImpl<_PlacesResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlacesResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlacesResult&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other._notes, _notes)&&const DeepCollectionEquality().equals(other._results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,const DeepCollectionEquality().hash(_notes),const DeepCollectionEquality().hash(_results));

@override
String toString() {
  return 'PlacesResult(total: $total, notes: $notes, results: $results)';
}


}

/// @nodoc
abstract mixin class _$PlacesResultCopyWith<$Res> implements $PlacesResultCopyWith<$Res> {
  factory _$PlacesResultCopyWith(_PlacesResult value, $Res Function(_PlacesResult) _then) = __$PlacesResultCopyWithImpl;
@override @useResult
$Res call({
 int total, List<String> notes, List<Place> results
});




}
/// @nodoc
class __$PlacesResultCopyWithImpl<$Res>
    implements _$PlacesResultCopyWith<$Res> {
  __$PlacesResultCopyWithImpl(this._self, this._then);

  final _PlacesResult _self;
  final $Res Function(_PlacesResult) _then;

/// Create a copy of PlacesResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? notes = null,Object? results = null,}) {
  return _then(_PlacesResult(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,notes: null == notes ? _self._notes : notes // ignore: cast_nullable_to_non_nullable
as List<String>,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<Place>,
  ));
}


}

/// @nodoc
mixin _$PlacesQuery {

 PlaceRegion get region; PlaceCategory? get category;
/// Create a copy of PlacesQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacesQueryCopyWith<PlacesQuery> get copyWith => _$PlacesQueryCopyWithImpl<PlacesQuery>(this as PlacesQuery, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesQuery&&(identical(other.region, region) || other.region == region)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,region,category);

@override
String toString() {
  return 'PlacesQuery(region: $region, category: $category)';
}


}

/// @nodoc
abstract mixin class $PlacesQueryCopyWith<$Res>  {
  factory $PlacesQueryCopyWith(PlacesQuery value, $Res Function(PlacesQuery) _then) = _$PlacesQueryCopyWithImpl;
@useResult
$Res call({
 PlaceRegion region, PlaceCategory? category
});




}
/// @nodoc
class _$PlacesQueryCopyWithImpl<$Res>
    implements $PlacesQueryCopyWith<$Res> {
  _$PlacesQueryCopyWithImpl(this._self, this._then);

  final PlacesQuery _self;
  final $Res Function(PlacesQuery) _then;

/// Create a copy of PlacesQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? region = null,Object? category = freezed,}) {
  return _then(_self.copyWith(
region: null == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as PlaceRegion,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as PlaceCategory?,
  ));
}

}



/// @nodoc


class _PlacesQuery extends PlacesQuery {
  const _PlacesQuery({this.region = PlaceRegion.dublin, this.category}): super._();
  

@override@JsonKey() final  PlaceRegion region;
@override final  PlaceCategory? category;

/// Create a copy of PlacesQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlacesQueryCopyWith<_PlacesQuery> get copyWith => __$PlacesQueryCopyWithImpl<_PlacesQuery>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlacesQuery&&(identical(other.region, region) || other.region == region)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,region,category);

@override
String toString() {
  return 'PlacesQuery(region: $region, category: $category)';
}


}

/// @nodoc
abstract mixin class _$PlacesQueryCopyWith<$Res> implements $PlacesQueryCopyWith<$Res> {
  factory _$PlacesQueryCopyWith(_PlacesQuery value, $Res Function(_PlacesQuery) _then) = __$PlacesQueryCopyWithImpl;
@override @useResult
$Res call({
 PlaceRegion region, PlaceCategory? category
});




}
/// @nodoc
class __$PlacesQueryCopyWithImpl<$Res>
    implements _$PlacesQueryCopyWith<$Res> {
  __$PlacesQueryCopyWithImpl(this._self, this._then);

  final _PlacesQuery _self;
  final $Res Function(_PlacesQuery) _then;

/// Create a copy of PlacesQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? region = null,Object? category = freezed,}) {
  return _then(_PlacesQuery(
region: null == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as PlaceRegion,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as PlaceCategory?,
  ));
}


}

// dart format on
