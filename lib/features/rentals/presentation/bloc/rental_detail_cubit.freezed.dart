// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rental_detail_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RentalDetailState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RentalDetailState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RentalDetailState()';
}


}

/// @nodoc
class $RentalDetailStateCopyWith<$Res>  {
$RentalDetailStateCopyWith(RentalDetailState _, $Res Function(RentalDetailState) __);
}



/// @nodoc


class RentalDetailStateInitial implements RentalDetailState {
  const RentalDetailStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RentalDetailStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RentalDetailState.initial()';
}


}




/// @nodoc


class RentalDetailStateFound implements RentalDetailState {
  const RentalDetailStateFound(this.ranked);
  

 final  RankedListing ranked;

/// Create a copy of RentalDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RentalDetailStateFoundCopyWith<RentalDetailStateFound> get copyWith => _$RentalDetailStateFoundCopyWithImpl<RentalDetailStateFound>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RentalDetailStateFound&&(identical(other.ranked, ranked) || other.ranked == ranked));
}


@override
int get hashCode => Object.hash(runtimeType,ranked);

@override
String toString() {
  return 'RentalDetailState.found(ranked: $ranked)';
}


}

/// @nodoc
abstract mixin class $RentalDetailStateFoundCopyWith<$Res> implements $RentalDetailStateCopyWith<$Res> {
  factory $RentalDetailStateFoundCopyWith(RentalDetailStateFound value, $Res Function(RentalDetailStateFound) _then) = _$RentalDetailStateFoundCopyWithImpl;
@useResult
$Res call({
 RankedListing ranked
});


$RankedListingCopyWith<$Res> get ranked;

}
/// @nodoc
class _$RentalDetailStateFoundCopyWithImpl<$Res>
    implements $RentalDetailStateFoundCopyWith<$Res> {
  _$RentalDetailStateFoundCopyWithImpl(this._self, this._then);

  final RentalDetailStateFound _self;
  final $Res Function(RentalDetailStateFound) _then;

/// Create a copy of RentalDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ranked = null,}) {
  return _then(RentalDetailStateFound(
null == ranked ? _self.ranked : ranked // ignore: cast_nullable_to_non_nullable
as RankedListing,
  ));
}

/// Create a copy of RentalDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RankedListingCopyWith<$Res> get ranked {
  
  return $RankedListingCopyWith<$Res>(_self.ranked, (value) {
    return _then(_self.copyWith(ranked: value));
  });
}
}

/// @nodoc


class RentalDetailStateNotFound implements RentalDetailState {
  const RentalDetailStateNotFound(this.id);
  

 final  String id;

/// Create a copy of RentalDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RentalDetailStateNotFoundCopyWith<RentalDetailStateNotFound> get copyWith => _$RentalDetailStateNotFoundCopyWithImpl<RentalDetailStateNotFound>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RentalDetailStateNotFound&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'RentalDetailState.notFound(id: $id)';
}


}

/// @nodoc
abstract mixin class $RentalDetailStateNotFoundCopyWith<$Res> implements $RentalDetailStateCopyWith<$Res> {
  factory $RentalDetailStateNotFoundCopyWith(RentalDetailStateNotFound value, $Res Function(RentalDetailStateNotFound) _then) = _$RentalDetailStateNotFoundCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$RentalDetailStateNotFoundCopyWithImpl<$Res>
    implements $RentalDetailStateNotFoundCopyWith<$Res> {
  _$RentalDetailStateNotFoundCopyWithImpl(this._self, this._then);

  final RentalDetailStateNotFound _self;
  final $Res Function(RentalDetailStateNotFound) _then;

/// Create a copy of RentalDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(RentalDetailStateNotFound(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
