// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'news_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NewsEvent()';
}


}

/// @nodoc
class $NewsEventCopyWith<$Res>  {
$NewsEventCopyWith(NewsEvent _, $Res Function(NewsEvent) __);
}



/// @nodoc


class NewsRequested implements NewsEvent {
  const NewsRequested(this.query);
  

 final  NewsQuery query;

/// Create a copy of NewsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewsRequestedCopyWith<NewsRequested> get copyWith => _$NewsRequestedCopyWithImpl<NewsRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsRequested&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'NewsEvent.requested(query: $query)';
}


}

/// @nodoc
abstract mixin class $NewsRequestedCopyWith<$Res> implements $NewsEventCopyWith<$Res> {
  factory $NewsRequestedCopyWith(NewsRequested value, $Res Function(NewsRequested) _then) = _$NewsRequestedCopyWithImpl;
@useResult
$Res call({
 NewsQuery query
});


$NewsQueryCopyWith<$Res> get query;

}
/// @nodoc
class _$NewsRequestedCopyWithImpl<$Res>
    implements $NewsRequestedCopyWith<$Res> {
  _$NewsRequestedCopyWithImpl(this._self, this._then);

  final NewsRequested _self;
  final $Res Function(NewsRequested) _then;

/// Create a copy of NewsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(NewsRequested(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as NewsQuery,
  ));
}

/// Create a copy of NewsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewsQueryCopyWith<$Res> get query {
  
  return $NewsQueryCopyWith<$Res>(_self.query, (value) {
    return _then(_self.copyWith(query: value));
  });
}
}

/// @nodoc


class NewsRefreshed implements NewsEvent {
  const NewsRefreshed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NewsEvent.refreshed()';
}


}




/// @nodoc
mixin _$NewsState {

 SearchStatus get status; NewsQuery get query;/// Kept while a new request loads, so the list doesn't blank out.
 NewsResult? get result; AppFailure? get failure; String? get failureDetail;
/// Create a copy of NewsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewsStateCopyWith<NewsState> get copyWith => _$NewsStateCopyWithImpl<NewsState>(this as NewsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsState&&(identical(other.status, status) || other.status == status)&&(identical(other.query, query) || other.query == query)&&(identical(other.result, result) || other.result == result)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.failureDetail, failureDetail) || other.failureDetail == failureDetail));
}


@override
int get hashCode => Object.hash(runtimeType,status,query,result,failure,failureDetail);

@override
String toString() {
  return 'NewsState(status: $status, query: $query, result: $result, failure: $failure, failureDetail: $failureDetail)';
}


}

/// @nodoc
abstract mixin class $NewsStateCopyWith<$Res>  {
  factory $NewsStateCopyWith(NewsState value, $Res Function(NewsState) _then) = _$NewsStateCopyWithImpl;
@useResult
$Res call({
 SearchStatus status, NewsQuery query, NewsResult? result, AppFailure? failure, String? failureDetail
});


$NewsQueryCopyWith<$Res> get query;$NewsResultCopyWith<$Res>? get result;

}
/// @nodoc
class _$NewsStateCopyWithImpl<$Res>
    implements $NewsStateCopyWith<$Res> {
  _$NewsStateCopyWithImpl(this._self, this._then);

  final NewsState _self;
  final $Res Function(NewsState) _then;

/// Create a copy of NewsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? query = null,Object? result = freezed,Object? failure = freezed,Object? failureDetail = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SearchStatus,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as NewsQuery,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as NewsResult?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,failureDetail: freezed == failureDetail ? _self.failureDetail : failureDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of NewsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewsQueryCopyWith<$Res> get query {
  
  return $NewsQueryCopyWith<$Res>(_self.query, (value) {
    return _then(_self.copyWith(query: value));
  });
}/// Create a copy of NewsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewsResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $NewsResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}



/// @nodoc


class _NewsState extends NewsState {
  const _NewsState({this.status = SearchStatus.initial, this.query = const NewsQuery(), this.result, this.failure, this.failureDetail}): super._();
  

@override@JsonKey() final  SearchStatus status;
@override@JsonKey() final  NewsQuery query;
/// Kept while a new request loads, so the list doesn't blank out.
@override final  NewsResult? result;
@override final  AppFailure? failure;
@override final  String? failureDetail;

/// Create a copy of NewsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewsStateCopyWith<_NewsState> get copyWith => __$NewsStateCopyWithImpl<_NewsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewsState&&(identical(other.status, status) || other.status == status)&&(identical(other.query, query) || other.query == query)&&(identical(other.result, result) || other.result == result)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.failureDetail, failureDetail) || other.failureDetail == failureDetail));
}


@override
int get hashCode => Object.hash(runtimeType,status,query,result,failure,failureDetail);

@override
String toString() {
  return 'NewsState(status: $status, query: $query, result: $result, failure: $failure, failureDetail: $failureDetail)';
}


}

/// @nodoc
abstract mixin class _$NewsStateCopyWith<$Res> implements $NewsStateCopyWith<$Res> {
  factory _$NewsStateCopyWith(_NewsState value, $Res Function(_NewsState) _then) = __$NewsStateCopyWithImpl;
@override @useResult
$Res call({
 SearchStatus status, NewsQuery query, NewsResult? result, AppFailure? failure, String? failureDetail
});


@override $NewsQueryCopyWith<$Res> get query;@override $NewsResultCopyWith<$Res>? get result;

}
/// @nodoc
class __$NewsStateCopyWithImpl<$Res>
    implements _$NewsStateCopyWith<$Res> {
  __$NewsStateCopyWithImpl(this._self, this._then);

  final _NewsState _self;
  final $Res Function(_NewsState) _then;

/// Create a copy of NewsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? query = null,Object? result = freezed,Object? failure = freezed,Object? failureDetail = freezed,}) {
  return _then(_NewsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SearchStatus,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as NewsQuery,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as NewsResult?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as AppFailure?,failureDetail: freezed == failureDetail ? _self.failureDetail : failureDetail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of NewsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewsQueryCopyWith<$Res> get query {
  
  return $NewsQueryCopyWith<$Res>(_self.query, (value) {
    return _then(_self.copyWith(query: value));
  });
}/// Create a copy of NewsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewsResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $NewsResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

// dart format on
