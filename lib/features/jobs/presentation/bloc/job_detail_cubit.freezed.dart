// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_detail_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JobDetailState {

 String get id; SearchStatus get status;/// The search result this page was opened from, when it is still in memory.
 Job? get job; JobDetail? get detail; AppFailure? get failure; String? get failureDetail;
/// Create a copy of JobDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobDetailStateCopyWith<JobDetailState> get copyWith => _$JobDetailStateCopyWithImpl<JobDetailState>(this as JobDetailState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobDetailState&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.job, job) || other.job == job)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.failureDetail, failureDetail) || other.failureDetail == failureDetail));
}


@override
int get hashCode => Object.hash(runtimeType,id,status,job,detail,failure,failureDetail);

@override
String toString() {
  return 'JobDetailState(id: $id, status: $status, job: $job, detail: $detail, failure: $failure, failureDetail: $failureDetail)';
}


}

/// @nodoc
abstract mixin class $JobDetailStateCopyWith<$Res>  {
  factory $JobDetailStateCopyWith(JobDetailState value, $Res Function(JobDetailState) _then) = _$JobDetailStateCopyWithImpl;
@useResult
$Res call({
 String id, SearchStatus status, Job? job, JobDetail? detail, AppFailure? failure, String? failureDetail
});


$JobCopyWith<$Res>? get job;$JobDetailCopyWith<$Res>? get detail;

}
/// @nodoc
class _$JobDetailStateCopyWithImpl<$Res>
    implements $JobDetailStateCopyWith<$Res> {
  _$JobDetailStateCopyWithImpl(this._self, this._then);

  final JobDetailState _self;
  final $Res Function(JobDetailState) _then;

/// Create a copy of JobDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? job = freezed,Object? detail = freezed,Object? failure = freezed,Object? failureDetail = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SearchStatus,job: freezed == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as Job?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as JobDetail?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,failureDetail: freezed == failureDetail ? _self.failureDetail : failureDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of JobDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobCopyWith<$Res>? get job {
    if (_self.job == null) {
    return null;
  }

  return $JobCopyWith<$Res>(_self.job!, (value) {
    return _then(_self.copyWith(job: value));
  });
}/// Create a copy of JobDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobDetailCopyWith<$Res>? get detail {
    if (_self.detail == null) {
    return null;
  }

  return $JobDetailCopyWith<$Res>(_self.detail!, (value) {
    return _then(_self.copyWith(detail: value));
  });
}
}



/// @nodoc


class _JobDetailState extends JobDetailState {
  const _JobDetailState({required this.id, this.status = SearchStatus.initial, this.job, this.detail, this.failure, this.failureDetail}): super._();
  

@override final  String id;
@override@JsonKey() final  SearchStatus status;
/// The search result this page was opened from, when it is still in memory.
@override final  Job? job;
@override final  JobDetail? detail;
@override final  AppFailure? failure;
@override final  String? failureDetail;

/// Create a copy of JobDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobDetailStateCopyWith<_JobDetailState> get copyWith => __$JobDetailStateCopyWithImpl<_JobDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobDetailState&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.job, job) || other.job == job)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.failureDetail, failureDetail) || other.failureDetail == failureDetail));
}


@override
int get hashCode => Object.hash(runtimeType,id,status,job,detail,failure,failureDetail);

@override
String toString() {
  return 'JobDetailState(id: $id, status: $status, job: $job, detail: $detail, failure: $failure, failureDetail: $failureDetail)';
}


}

/// @nodoc
abstract mixin class _$JobDetailStateCopyWith<$Res> implements $JobDetailStateCopyWith<$Res> {
  factory _$JobDetailStateCopyWith(_JobDetailState value, $Res Function(_JobDetailState) _then) = __$JobDetailStateCopyWithImpl;
@override @useResult
$Res call({
 String id, SearchStatus status, Job? job, JobDetail? detail, AppFailure? failure, String? failureDetail
});


@override $JobCopyWith<$Res>? get job;@override $JobDetailCopyWith<$Res>? get detail;

}
/// @nodoc
class __$JobDetailStateCopyWithImpl<$Res>
    implements _$JobDetailStateCopyWith<$Res> {
  __$JobDetailStateCopyWithImpl(this._self, this._then);

  final _JobDetailState _self;
  final $Res Function(_JobDetailState) _then;

/// Create a copy of JobDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? job = freezed,Object? detail = freezed,Object? failure = freezed,Object? failureDetail = freezed,}) {
  return _then(_JobDetailState(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SearchStatus,job: freezed == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as Job?,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as JobDetail?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,failureDetail: freezed == failureDetail ? _self.failureDetail : failureDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of JobDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobCopyWith<$Res>? get job {
    if (_self.job == null) {
    return null;
  }

  return $JobCopyWith<$Res>(_self.job!, (value) {
    return _then(_self.copyWith(job: value));
  });
}/// Create a copy of JobDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JobDetailCopyWith<$Res>? get detail {
    if (_self.detail == null) {
    return null;
  }

  return $JobDetailCopyWith<$Res>(_self.detail!, (value) {
    return _then(_self.copyWith(detail: value));
  });
}
}

// dart format on
