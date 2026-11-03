// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rental_filters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RankingWeights {

 double get value; double get location; double get reviews; double get perks;
/// Create a copy of RankingWeights
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RankingWeightsCopyWith<RankingWeights> get copyWith => _$RankingWeightsCopyWithImpl<RankingWeights>(this as RankingWeights, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RankingWeights&&(identical(other.value, value) || other.value == value)&&(identical(other.location, location) || other.location == location)&&(identical(other.reviews, reviews) || other.reviews == reviews)&&(identical(other.perks, perks) || other.perks == perks));
}


@override
int get hashCode => Object.hash(runtimeType,value,location,reviews,perks);

@override
String toString() {
  return 'RankingWeights(value: $value, location: $location, reviews: $reviews, perks: $perks)';
}


}

/// @nodoc
abstract mixin class $RankingWeightsCopyWith<$Res>  {
  factory $RankingWeightsCopyWith(RankingWeights value, $Res Function(RankingWeights) _then) = _$RankingWeightsCopyWithImpl;
@useResult
$Res call({
 double value, double location, double reviews, double perks
});




}
/// @nodoc
class _$RankingWeightsCopyWithImpl<$Res>
    implements $RankingWeightsCopyWith<$Res> {
  _$RankingWeightsCopyWithImpl(this._self, this._then);

  final RankingWeights _self;
  final $Res Function(RankingWeights) _then;

/// Create a copy of RankingWeights
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? location = null,Object? reviews = null,Object? perks = null,}) {
  return _then(_self.copyWith(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as double,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as double,perks: null == perks ? _self.perks : perks // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}



/// @nodoc


class _RankingWeights implements RankingWeights {
  const _RankingWeights({this.value = 0.35, this.location = 0.35, this.reviews = 0.1, this.perks = 0.2});
  

@override@JsonKey() final  double value;
@override@JsonKey() final  double location;
@override@JsonKey() final  double reviews;
@override@JsonKey() final  double perks;

/// Create a copy of RankingWeights
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RankingWeightsCopyWith<_RankingWeights> get copyWith => __$RankingWeightsCopyWithImpl<_RankingWeights>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RankingWeights&&(identical(other.value, value) || other.value == value)&&(identical(other.location, location) || other.location == location)&&(identical(other.reviews, reviews) || other.reviews == reviews)&&(identical(other.perks, perks) || other.perks == perks));
}


@override
int get hashCode => Object.hash(runtimeType,value,location,reviews,perks);

@override
String toString() {
  return 'RankingWeights(value: $value, location: $location, reviews: $reviews, perks: $perks)';
}


}

/// @nodoc
abstract mixin class _$RankingWeightsCopyWith<$Res> implements $RankingWeightsCopyWith<$Res> {
  factory _$RankingWeightsCopyWith(_RankingWeights value, $Res Function(_RankingWeights) _then) = __$RankingWeightsCopyWithImpl;
@override @useResult
$Res call({
 double value, double location, double reviews, double perks
});




}
/// @nodoc
class __$RankingWeightsCopyWithImpl<$Res>
    implements _$RankingWeightsCopyWith<$Res> {
  __$RankingWeightsCopyWithImpl(this._self, this._then);

  final _RankingWeights _self;
  final $Res Function(_RankingWeights) _then;

/// Create a copy of RankingWeights
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? location = null,Object? reviews = null,Object? perks = null,}) {
  return _then(_RankingWeights(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as double,reviews: null == reviews ? _self.reviews : reviews // ignore: cast_nullable_to_non_nullable
as double,perks: null == perks ? _self.perks : perks // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$RentalFilters {

 int? get minPrice; int? get maxPrice; int? get minBeds; int? get maxBeds; PropertyType? get propertyType; Set<Perk> get mustHave;/// Commute destination, e.g. "Grand Canal Dock". Null means O'Connell Bridge.
 String? get target; RankingWeights get weights; int get pages; bool get details; bool get transit; int get limit;
/// Create a copy of RentalFilters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RentalFiltersCopyWith<RentalFilters> get copyWith => _$RentalFiltersCopyWithImpl<RentalFilters>(this as RentalFilters, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RentalFilters&&(identical(other.minPrice, minPrice) || other.minPrice == minPrice)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice)&&(identical(other.minBeds, minBeds) || other.minBeds == minBeds)&&(identical(other.maxBeds, maxBeds) || other.maxBeds == maxBeds)&&(identical(other.propertyType, propertyType) || other.propertyType == propertyType)&&const DeepCollectionEquality().equals(other.mustHave, mustHave)&&(identical(other.target, target) || other.target == target)&&(identical(other.weights, weights) || other.weights == weights)&&(identical(other.pages, pages) || other.pages == pages)&&(identical(other.details, details) || other.details == details)&&(identical(other.transit, transit) || other.transit == transit)&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode => Object.hash(runtimeType,minPrice,maxPrice,minBeds,maxBeds,propertyType,const DeepCollectionEquality().hash(mustHave),target,weights,pages,details,transit,limit);

@override
String toString() {
  return 'RentalFilters(minPrice: $minPrice, maxPrice: $maxPrice, minBeds: $minBeds, maxBeds: $maxBeds, propertyType: $propertyType, mustHave: $mustHave, target: $target, weights: $weights, pages: $pages, details: $details, transit: $transit, limit: $limit)';
}


}

/// @nodoc
abstract mixin class $RentalFiltersCopyWith<$Res>  {
  factory $RentalFiltersCopyWith(RentalFilters value, $Res Function(RentalFilters) _then) = _$RentalFiltersCopyWithImpl;
@useResult
$Res call({
 int? minPrice, int? maxPrice, int? minBeds, int? maxBeds, PropertyType? propertyType, Set<Perk> mustHave, String? target, RankingWeights weights, int pages, bool details, bool transit, int limit
});


$RankingWeightsCopyWith<$Res> get weights;

}
/// @nodoc
class _$RentalFiltersCopyWithImpl<$Res>
    implements $RentalFiltersCopyWith<$Res> {
  _$RentalFiltersCopyWithImpl(this._self, this._then);

  final RentalFilters _self;
  final $Res Function(RentalFilters) _then;

/// Create a copy of RentalFilters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minPrice = freezed,Object? maxPrice = freezed,Object? minBeds = freezed,Object? maxBeds = freezed,Object? propertyType = freezed,Object? mustHave = null,Object? target = freezed,Object? weights = null,Object? pages = null,Object? details = null,Object? transit = null,Object? limit = null,}) {
  return _then(_self.copyWith(
minPrice: freezed == minPrice ? _self.minPrice : minPrice // ignore: cast_nullable_to_non_nullable
as int?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as int?,minBeds: freezed == minBeds ? _self.minBeds : minBeds // ignore: cast_nullable_to_non_nullable
as int?,maxBeds: freezed == maxBeds ? _self.maxBeds : maxBeds // ignore: cast_nullable_to_non_nullable
as int?,propertyType: freezed == propertyType ? _self.propertyType : propertyType // ignore: cast_nullable_to_non_nullable
as PropertyType?,mustHave: null == mustHave ? _self.mustHave : mustHave // ignore: cast_nullable_to_non_nullable
as Set<Perk>,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String?,weights: null == weights ? _self.weights : weights // ignore: cast_nullable_to_non_nullable
as RankingWeights,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as bool,transit: null == transit ? _self.transit : transit // ignore: cast_nullable_to_non_nullable
as bool,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of RentalFilters
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RankingWeightsCopyWith<$Res> get weights {
  
  return $RankingWeightsCopyWith<$Res>(_self.weights, (value) {
    return _then(_self.copyWith(weights: value));
  });
}
}



/// @nodoc


class _RentalFilters extends RentalFilters {
  const _RentalFilters({this.minPrice, this.maxPrice, this.minBeds, this.maxBeds, this.propertyType, final  Set<Perk> mustHave = const <Perk>{}, this.target, this.weights = const RankingWeights(), this.pages = 2, this.details = true, this.transit = true, this.limit = 25}): _mustHave = mustHave,super._();
  

@override final  int? minPrice;
@override final  int? maxPrice;
@override final  int? minBeds;
@override final  int? maxBeds;
@override final  PropertyType? propertyType;
 final  Set<Perk> _mustHave;
@override@JsonKey() Set<Perk> get mustHave {
  if (_mustHave is EqualUnmodifiableSetView) return _mustHave;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_mustHave);
}

/// Commute destination, e.g. "Grand Canal Dock". Null means O'Connell Bridge.
@override final  String? target;
@override@JsonKey() final  RankingWeights weights;
@override@JsonKey() final  int pages;
@override@JsonKey() final  bool details;
@override@JsonKey() final  bool transit;
@override@JsonKey() final  int limit;

/// Create a copy of RentalFilters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RentalFiltersCopyWith<_RentalFilters> get copyWith => __$RentalFiltersCopyWithImpl<_RentalFilters>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RentalFilters&&(identical(other.minPrice, minPrice) || other.minPrice == minPrice)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice)&&(identical(other.minBeds, minBeds) || other.minBeds == minBeds)&&(identical(other.maxBeds, maxBeds) || other.maxBeds == maxBeds)&&(identical(other.propertyType, propertyType) || other.propertyType == propertyType)&&const DeepCollectionEquality().equals(other._mustHave, _mustHave)&&(identical(other.target, target) || other.target == target)&&(identical(other.weights, weights) || other.weights == weights)&&(identical(other.pages, pages) || other.pages == pages)&&(identical(other.details, details) || other.details == details)&&(identical(other.transit, transit) || other.transit == transit)&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode => Object.hash(runtimeType,minPrice,maxPrice,minBeds,maxBeds,propertyType,const DeepCollectionEquality().hash(_mustHave),target,weights,pages,details,transit,limit);

@override
String toString() {
  return 'RentalFilters(minPrice: $minPrice, maxPrice: $maxPrice, minBeds: $minBeds, maxBeds: $maxBeds, propertyType: $propertyType, mustHave: $mustHave, target: $target, weights: $weights, pages: $pages, details: $details, transit: $transit, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$RentalFiltersCopyWith<$Res> implements $RentalFiltersCopyWith<$Res> {
  factory _$RentalFiltersCopyWith(_RentalFilters value, $Res Function(_RentalFilters) _then) = __$RentalFiltersCopyWithImpl;
@override @useResult
$Res call({
 int? minPrice, int? maxPrice, int? minBeds, int? maxBeds, PropertyType? propertyType, Set<Perk> mustHave, String? target, RankingWeights weights, int pages, bool details, bool transit, int limit
});


@override $RankingWeightsCopyWith<$Res> get weights;

}
/// @nodoc
class __$RentalFiltersCopyWithImpl<$Res>
    implements _$RentalFiltersCopyWith<$Res> {
  __$RentalFiltersCopyWithImpl(this._self, this._then);

  final _RentalFilters _self;
  final $Res Function(_RentalFilters) _then;

/// Create a copy of RentalFilters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minPrice = freezed,Object? maxPrice = freezed,Object? minBeds = freezed,Object? maxBeds = freezed,Object? propertyType = freezed,Object? mustHave = null,Object? target = freezed,Object? weights = null,Object? pages = null,Object? details = null,Object? transit = null,Object? limit = null,}) {
  return _then(_RentalFilters(
minPrice: freezed == minPrice ? _self.minPrice : minPrice // ignore: cast_nullable_to_non_nullable
as int?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as int?,minBeds: freezed == minBeds ? _self.minBeds : minBeds // ignore: cast_nullable_to_non_nullable
as int?,maxBeds: freezed == maxBeds ? _self.maxBeds : maxBeds // ignore: cast_nullable_to_non_nullable
as int?,propertyType: freezed == propertyType ? _self.propertyType : propertyType // ignore: cast_nullable_to_non_nullable
as PropertyType?,mustHave: null == mustHave ? _self._mustHave : mustHave // ignore: cast_nullable_to_non_nullable
as Set<Perk>,target: freezed == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as String?,weights: null == weights ? _self.weights : weights // ignore: cast_nullable_to_non_nullable
as RankingWeights,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as bool,transit: null == transit ? _self.transit : transit // ignore: cast_nullable_to_non_nullable
as bool,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of RentalFilters
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RankingWeightsCopyWith<$Res> get weights {
  
  return $RankingWeightsCopyWith<$Res>(_self.weights, (value) {
    return _then(_self.copyWith(weights: value));
  });
}
}

// dart format on
