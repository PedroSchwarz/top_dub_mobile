// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'jobs_search_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JobsSearchEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobsSearchEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'JobsSearchEvent()';
}


}

/// @nodoc
class $JobsSearchEventCopyWith<$Res>  {
$JobsSearchEventCopyWith(JobsSearchEvent _, $Res Function(JobsSearchEvent) __);
}



/// @nodoc


class JobsSearchSubmitted implements JobsSearchEvent {
  const JobsSearchSubmitted(this.filters);
  

 final  JobFilters filters;

/// Create a copy of JobsSearchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobsSearchSubmittedCopyWith<JobsSearchSubmitted> get copyWith => _$JobsSearchSubmittedCopyWithImpl<JobsSearchSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobsSearchSubmitted&&(identical(other.filters, filters) || other.filters == filters));
}


@override
int get hashCode => Object.hash(runtimeType,filters);

@override
String toString() {
  return 'JobsSearchEvent.submitted(filters: $filters)';
}


}

/// @nodoc
abstract mixin class $JobsSearchSubmittedCopyWith<$Res> implements $JobsSearchEventCopyWith<$Res> {
  factory $JobsSearchSubmittedCopyWith(JobsSearchSubmitted value, $Res Function(JobsSearchSubmitted) _then) = _$JobsSearchSubmittedCopyWithImpl;
@useResult
$Res call({
 JobFilters filters
});


$JobFiltersCopyWith<$Res> get filters;

}
/// @nodoc
class _$JobsSearchSubmittedCopyWithImpl<$Res>
    implements $JobsSearchSubmittedCopyWith<$Res> {
  _$JobsSearchSubmittedCopyWithImpl(this._self, this._then);

  final JobsSearchSubmitted _self;
  final $Res Function(JobsSearchSubmitted) _then;

/// Create a copy of JobsSearchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filters = null,}) {
  return _then(JobsSearchSubmitted(
null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as JobFilters,
  ));
}

/// Create a copy of JobsSearchEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobFiltersCopyWith<$Res> get filters {
  
  return $JobFiltersCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}
}

/// @nodoc


class JobsSearchRetried implements JobsSearchEvent {
  const JobsSearchRetried();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobsSearchRetried);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'JobsSearchEvent.retried()';
}


}




/// @nodoc
mixin _$JobsSearchState {

 SearchStatus get status; JobFilters get filters; JobSearchResult? get result; AppFailure? get failure; String? get failureDetail;
/// Create a copy of JobsSearchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobsSearchStateCopyWith<JobsSearchState> get copyWith => _$JobsSearchStateCopyWithImpl<JobsSearchState>(this as JobsSearchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobsSearchState&&(identical(other.status, status) || other.status == status)&&(identical(other.filters, filters) || other.filters == filters)&&(identical(other.result, result) || other.result == result)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.failureDetail, failureDetail) || other.failureDetail == failureDetail));
}


@override
int get hashCode => Object.hash(runtimeType,status,filters,result,failure,failureDetail);

@override
String toString() {
  return 'JobsSearchState(status: $status, filters: $filters, result: $result, failure: $failure, failureDetail: $failureDetail)';
}


}

/// @nodoc
abstract mixin class $JobsSearchStateCopyWith<$Res>  {
  factory $JobsSearchStateCopyWith(JobsSearchState value, $Res Function(JobsSearchState) _then) = _$JobsSearchStateCopyWithImpl;
@useResult
$Res call({
 SearchStatus status, JobFilters filters, JobSearchResult? result, AppFailure? failure, String? failureDetail
});


$JobFiltersCopyWith<$Res> get filters;$JobSearchResultCopyWith<$Res>? get result;

}
/// @nodoc
class _$JobsSearchStateCopyWithImpl<$Res>
    implements $JobsSearchStateCopyWith<$Res> {
  _$JobsSearchStateCopyWithImpl(this._self, this._then);

  final JobsSearchState _self;
  final $Res Function(JobsSearchState) _then;

/// Create a copy of JobsSearchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? filters = null,Object? result = freezed,Object? failure = freezed,Object? failureDetail = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SearchStatus,filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as JobFilters,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as JobSearchResult?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,failureDetail: freezed == failureDetail ? _self.failureDetail : failureDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of JobsSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobFiltersCopyWith<$Res> get filters {
  
  return $JobFiltersCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}/// Create a copy of JobsSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobSearchResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $JobSearchResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}



/// @nodoc


class _JobsSearchState extends JobsSearchState {
  const _JobsSearchState({this.status = SearchStatus.initial, this.filters = const JobFilters(), this.result, this.failure, this.failureDetail}): super._();
  

@override@JsonKey() final  SearchStatus status;
@override@JsonKey() final  JobFilters filters;
@override final  JobSearchResult? result;
@override final  AppFailure? failure;
@override final  String? failureDetail;

/// Create a copy of JobsSearchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobsSearchStateCopyWith<_JobsSearchState> get copyWith => __$JobsSearchStateCopyWithImpl<_JobsSearchState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobsSearchState&&(identical(other.status, status) || other.status == status)&&(identical(other.filters, filters) || other.filters == filters)&&(identical(other.result, result) || other.result == result)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.failureDetail, failureDetail) || other.failureDetail == failureDetail));
}


@override
int get hashCode => Object.hash(runtimeType,status,filters,result,failure,failureDetail);

@override
String toString() {
  return 'JobsSearchState(status: $status, filters: $filters, result: $result, failure: $failure, failureDetail: $failureDetail)';
}


}

/// @nodoc
abstract mixin class _$JobsSearchStateCopyWith<$Res> implements $JobsSearchStateCopyWith<$Res> {
  factory _$JobsSearchStateCopyWith(_JobsSearchState value, $Res Function(_JobsSearchState) _then) = __$JobsSearchStateCopyWithImpl;
@override @useResult
$Res call({
 SearchStatus status, JobFilters filters, JobSearchResult? result, AppFailure? failure, String? failureDetail
});


@override $JobFiltersCopyWith<$Res> get filters;@override $JobSearchResultCopyWith<$Res>? get result;

}
/// @nodoc
class __$JobsSearchStateCopyWithImpl<$Res>
    implements _$JobsSearchStateCopyWith<$Res> {
  __$JobsSearchStateCopyWithImpl(this._self, this._then);

  final _JobsSearchState _self;
  final $Res Function(_JobsSearchState) _then;

/// Create a copy of JobsSearchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? filters = null,Object? result = freezed,Object? failure = freezed,Object? failureDetail = freezed,}) {
  return _then(_JobsSearchState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SearchStatus,filters: null == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as JobFilters,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as JobSearchResult?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,failureDetail: freezed == failureDetail ? _self.failureDetail : failureDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of JobsSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobFiltersCopyWith<$Res> get filters {
  
  return $JobFiltersCopyWith<$Res>(_self.filters, (value) {
    return _then(_self.copyWith(filters: value));
  });
}/// Create a copy of JobsSearchState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobSearchResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $JobSearchResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

// dart format on
