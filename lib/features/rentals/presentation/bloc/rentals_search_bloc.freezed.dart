// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rentals_search_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RentalsSearchEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RentalsSearchEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RentalsSearchEvent()';
}


}

/// @nodoc
class $RentalsSearchEventCopyWith<$Res>  {
$RentalsSearchEventCopyWith(RentalsSearchEvent _, $Res Function(RentalsSearchEvent) __);
}



/// @nodoc


class RentalsSearchSubmitted implements RentalsSearchEvent {
  const RentalsSearchSubmitted(this.filters);
  

 final  RentalFilters filters;

/// Create a copy of RentalsSearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RentalsSearchSubmittedCopyWith<RentalsSearchSubmitted> get copyWith => _$RentalsSearchSubmittedCopyWithImpl<RentalsSearchSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RentalsSearchSubmitted&&(identical(other.filters, filters) || other.filters == filters));
}


@override
int get hashCode => Object.hash(runtimeType,filters);

@override
String toString() {
  return 'RentalsSearchEvent.submitted(filters: $filters)';
}


}

/// @nodoc
abstract mixin class $RentalsSearchSubmittedCopyWith<$Res> implements $RentalsSearchEventCopyWith<$Res> {
  factory $RentalsSearchSubmittedCopyWith(RentalsSearchSubmitted value, $Res Function(RentalsSearchSubmitted) _then) = _$RentalsSearchSubmittedCopyWithImpl;
@useResult
$Res call({
 RentalFilters filters
});


$RentalFiltersCopyWith<$Res> get filters;

}
/// @nodoc
class _$RentalsSearchSubmittedCopyWithImpl<$Res>
    implements $RentalsSearchSubmittedCopyWith<$Res> {
  _$RentalsSearchSubmittedCopyWithImpl(this._self, this._then);

  final RentalsSearchSubmitted _self;
  final $Res Function(RentalsSearchSubmitted) _then;

/// Create a copy of RentalsSearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filters = null,}) {
  return _then(RentalsSearchSubmitted(
null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as RentalFilters,
  ));
}

/// Create a copy of RentalsSearchEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RentalFiltersCopyWith<$Res> get filters {
  
  return $RentalFiltersCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}

/// @nodoc


class RentalsSearchRetried implements RentalsSearchEvent {
  const RentalsSearchRetried();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RentalsSearchRetried);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RentalsSearchEvent.retried()';
}


}




/// @nodoc
mixin _$RentalsSearchState {

 SearchStatus get status; RentalFilters get filters; RentalSearchResult? get result; AppFailure? get failure; String? get failureDetail;
/// Create a copy of RentalsSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RentalsSearchStateCopyWith<RentalsSearchState> get copyWith => _$RentalsSearchStateCopyWithImpl<RentalsSearchState>(this as RentalsSearchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RentalsSearchState&&(identical(other.status, status) || other.status == status)&&(identical(other.filters, filters) || other.filters == filters)&&(identical(other.result, result) || other.result == result)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.failureDetail, failureDetail) || other.failureDetail == failureDetail));
}


@override
int get hashCode => Object.hash(runtimeType,status,filters,result,failure,failureDetail);

@override
String toString() {
  return 'RentalsSearchState(status: $status, filters: $filters, result: $result, failure: $failure, failureDetail: $failureDetail)';
}


}

/// @nodoc
abstract mixin class $RentalsSearchStateCopyWith<$Res>  {
  factory $RentalsSearchStateCopyWith(RentalsSearchState value, $Res Function(RentalsSearchState) _then) = _$RentalsSearchStateCopyWithImpl;
@useResult
$Res call({
 SearchStatus status, RentalFilters filters, RentalSearchResult? result, AppFailure? failure, String? failureDetail
});


$RentalFiltersCopyWith<$Res> get filters;$RentalSearchResultCopyWith<$Res>? get result;

}
/// @nodoc
class _$RentalsSearchStateCopyWithImpl<$Res>
    implements $RentalsSearchStateCopyWith<$Res> {
  _$RentalsSearchStateCopyWithImpl(this._self, this._then);

  final RentalsSearchState _self;
  final $Res Function(RentalsSearchState) _then;

/// Create a copy of RentalsSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? filters = null,Object? result = freezed,Object? failure = freezed,Object? failureDetail = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SearchStatus,filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as RentalFilters,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as RentalSearchResult?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,failureDetail: freezed == failureDetail ? _self.failureDetail : failureDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of RentalsSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RentalFiltersCopyWith<$Res> get filters {
  
  return $RentalFiltersCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}/// Create a copy of RentalsSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RentalSearchResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $RentalSearchResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}



/// @nodoc


class _RentalsSearchState extends RentalsSearchState {
  const _RentalsSearchState({this.status = SearchStatus.initial, this.filters = const RentalFilters(), this.result, this.failure, this.failureDetail}): super._();
  

@override@JsonKey() final  SearchStatus status;
@override@JsonKey() final  RentalFilters filters;
@override final  RentalSearchResult? result;
@override final  AppFailure? failure;
@override final  String? failureDetail;

/// Create a copy of RentalsSearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RentalsSearchStateCopyWith<_RentalsSearchState> get copyWith => __$RentalsSearchStateCopyWithImpl<_RentalsSearchState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RentalsSearchState&&(identical(other.status, status) || other.status == status)&&(identical(other.filters, filters) || other.filters == filters)&&(identical(other.result, result) || other.result == result)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.failureDetail, failureDetail) || other.failureDetail == failureDetail));
}


@override
int get hashCode => Object.hash(runtimeType,status,filters,result,failure,failureDetail);

@override
String toString() {
  return 'RentalsSearchState(status: $status, filters: $filters, result: $result, failure: $failure, failureDetail: $failureDetail)';
}


}

/// @nodoc
abstract mixin class _$RentalsSearchStateCopyWith<$Res> implements $RentalsSearchStateCopyWith<$Res> {
  factory _$RentalsSearchStateCopyWith(_RentalsSearchState value, $Res Function(_RentalsSearchState) _then) = __$RentalsSearchStateCopyWithImpl;
@override @useResult
$Res call({
 SearchStatus status, RentalFilters filters, RentalSearchResult? result, AppFailure? failure, String? failureDetail
});


@override $RentalFiltersCopyWith<$Res> get filters;@override $RentalSearchResultCopyWith<$Res>? get result;

}
/// @nodoc
class __$RentalsSearchStateCopyWithImpl<$Res>
    implements _$RentalsSearchStateCopyWith<$Res> {
  __$RentalsSearchStateCopyWithImpl(this._self, this._then);

  final _RentalsSearchState _self;
  final $Res Function(_RentalsSearchState) _then;

/// Create a copy of RentalsSearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? filters = null,Object? result = freezed,Object? failure = freezed,Object? failureDetail = freezed,}) {
  return _then(_RentalsSearchState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SearchStatus,filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as RentalFilters,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as RentalSearchResult?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,failureDetail: freezed == failureDetail ? _self.failureDetail : failureDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of RentalsSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RentalFiltersCopyWith<$Res> get filters {
  
  return $RentalFiltersCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}/// Create a copy of RentalsSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RentalSearchResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $RentalSearchResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

// dart format on
