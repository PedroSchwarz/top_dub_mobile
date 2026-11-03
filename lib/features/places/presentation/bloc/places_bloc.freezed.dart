// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'places_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlacesEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PlacesEvent()';
}


}

/// @nodoc
class $PlacesEventCopyWith<$Res>  {
$PlacesEventCopyWith(PlacesEvent _, $Res Function(PlacesEvent) __);
}



/// @nodoc


class PlacesRequested implements PlacesEvent {
  const PlacesRequested(this.query);
  

 final  PlacesQuery query;

/// Create a copy of PlacesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacesRequestedCopyWith<PlacesRequested> get copyWith => _$PlacesRequestedCopyWithImpl<PlacesRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesRequested&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'PlacesEvent.requested(query: $query)';
}


}

/// @nodoc
abstract mixin class $PlacesRequestedCopyWith<$Res> implements $PlacesEventCopyWith<$Res> {
  factory $PlacesRequestedCopyWith(PlacesRequested value, $Res Function(PlacesRequested) _then) = _$PlacesRequestedCopyWithImpl;
@useResult
$Res call({
 PlacesQuery query
});


$PlacesQueryCopyWith<$Res> get query;

}
/// @nodoc
class _$PlacesRequestedCopyWithImpl<$Res>
    implements $PlacesRequestedCopyWith<$Res> {
  _$PlacesRequestedCopyWithImpl(this._self, this._then);

  final PlacesRequested _self;
  final $Res Function(PlacesRequested) _then;

/// Create a copy of PlacesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(PlacesRequested(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as PlacesQuery,
  ));
}

/// Create a copy of PlacesEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlacesQueryCopyWith<$Res> get query {
  
  return $PlacesQueryCopyWith<$Res>(_self.query, (value) {
    return _then(_self.copyWith(query: value));
  });
}
}

/// @nodoc


class PlacesRetried implements PlacesEvent {
  const PlacesRetried();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesRetried);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PlacesEvent.retried()';
}


}




/// @nodoc
mixin _$PlacesState {

 SearchStatus get status; PlacesQuery get query; PlacesResult? get result; AppFailure? get failure; String? get failureDetail;
/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlacesStateCopyWith<PlacesState> get copyWith => _$PlacesStateCopyWithImpl<PlacesState>(this as PlacesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlacesState&&(identical(other.status, status) || other.status == status)&&(identical(other.query, query) || other.query == query)&&(identical(other.result, result) || other.result == result)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.failureDetail, failureDetail) || other.failureDetail == failureDetail));
}


@override
int get hashCode => Object.hash(runtimeType,status,query,result,failure,failureDetail);

@override
String toString() {
  return 'PlacesState(status: $status, query: $query, result: $result, failure: $failure, failureDetail: $failureDetail)';
}


}

/// @nodoc
abstract mixin class $PlacesStateCopyWith<$Res>  {
  factory $PlacesStateCopyWith(PlacesState value, $Res Function(PlacesState) _then) = _$PlacesStateCopyWithImpl;
@useResult
$Res call({
 SearchStatus status, PlacesQuery query, PlacesResult? result, AppFailure? failure, String? failureDetail
});


$PlacesQueryCopyWith<$Res> get query;$PlacesResultCopyWith<$Res>? get result;

}
/// @nodoc
class _$PlacesStateCopyWithImpl<$Res>
    implements $PlacesStateCopyWith<$Res> {
  _$PlacesStateCopyWithImpl(this._self, this._then);

  final PlacesState _self;
  final $Res Function(PlacesState) _then;

/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? query = null,Object? result = freezed,Object? failure = freezed,Object? failureDetail = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SearchStatus,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as PlacesQuery,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as PlacesResult?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,failureDetail: freezed == failureDetail ? _self.failureDetail : failureDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlacesQueryCopyWith<$Res> get query {
  
  return $PlacesQueryCopyWith<$Res>(_self.query, (value) {
    return _then(_self.copyWith(query: value));
  });
}/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlacesResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $PlacesResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}



/// @nodoc


class _PlacesState extends PlacesState {
  const _PlacesState({this.status = SearchStatus.initial, this.query = const PlacesQuery(), this.result, this.failure, this.failureDetail}): super._();
  

@override@JsonKey() final  SearchStatus status;
@override@JsonKey() final  PlacesQuery query;
@override final  PlacesResult? result;
@override final  AppFailure? failure;
@override final  String? failureDetail;

/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlacesStateCopyWith<_PlacesState> get copyWith => __$PlacesStateCopyWithImpl<_PlacesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlacesState&&(identical(other.status, status) || other.status == status)&&(identical(other.query, query) || other.query == query)&&(identical(other.result, result) || other.result == result)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.failureDetail, failureDetail) || other.failureDetail == failureDetail));
}


@override
int get hashCode => Object.hash(runtimeType,status,query,result,failure,failureDetail);

@override
String toString() {
  return 'PlacesState(status: $status, query: $query, result: $result, failure: $failure, failureDetail: $failureDetail)';
}


}

/// @nodoc
abstract mixin class _$PlacesStateCopyWith<$Res> implements $PlacesStateCopyWith<$Res> {
  factory _$PlacesStateCopyWith(_PlacesState value, $Res Function(_PlacesState) _then) = __$PlacesStateCopyWithImpl;
@override @useResult
$Res call({
 SearchStatus status, PlacesQuery query, PlacesResult? result, AppFailure? failure, String? failureDetail
});


@override $PlacesQueryCopyWith<$Res> get query;@override $PlacesResultCopyWith<$Res>? get result;

}
/// @nodoc
class __$PlacesStateCopyWithImpl<$Res>
    implements _$PlacesStateCopyWith<$Res> {
  __$PlacesStateCopyWithImpl(this._self, this._then);

  final _PlacesState _self;
  final $Res Function(_PlacesState) _then;

/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? query = null,Object? result = freezed,Object? failure = freezed,Object? failureDetail = freezed,}) {
  return _then(_PlacesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SearchStatus,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as PlacesQuery,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as PlacesResult?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,failureDetail: freezed == failureDetail ? _self.failureDetail : failureDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlacesQueryCopyWith<$Res> get query {
  
  return $PlacesQueryCopyWith<$Res>(_self.query, (value) {
    return _then(_self.copyWith(query: value));
  });
}/// Create a copy of PlacesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlacesResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $PlacesResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

// dart format on
