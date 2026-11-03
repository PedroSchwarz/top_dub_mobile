// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_filters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JobFilters {

 String get query; String get location; Set<Workplace> get workplace; PostedWithin? get postedWithin; Set<Experience> get experience; Set<JobType> get jobType; int? get salaryMin; int? get radiusKm;/// Comma-separated words to drop from titles, e.g. "lead, principal".
 String? get exclude; int get pages;
/// Create a copy of JobFilters
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobFiltersCopyWith<JobFilters> get copyWith => _$JobFiltersCopyWithImpl<JobFilters>(this as JobFilters, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobFilters&&(identical(other.query, query) || other.query == query)&&(identical(other.location, location) || other.location == location)&&const DeepCollectionEquality().equals(other.workplace, workplace)&&(identical(other.postedWithin, postedWithin) || other.postedWithin == postedWithin)&&const DeepCollectionEquality().equals(other.experience, experience)&&const DeepCollectionEquality().equals(other.jobType, jobType)&&(identical(other.salaryMin, salaryMin) || other.salaryMin == salaryMin)&&(identical(other.radiusKm, radiusKm) || other.radiusKm == radiusKm)&&(identical(other.exclude, exclude) || other.exclude == exclude)&&(identical(other.pages, pages) || other.pages == pages));
}


@override
int get hashCode => Object.hash(runtimeType,query,location,const DeepCollectionEquality().hash(workplace),postedWithin,const DeepCollectionEquality().hash(experience),const DeepCollectionEquality().hash(jobType),salaryMin,radiusKm,exclude,pages);

@override
String toString() {
  return 'JobFilters(query: $query, location: $location, workplace: $workplace, postedWithin: $postedWithin, experience: $experience, jobType: $jobType, salaryMin: $salaryMin, radiusKm: $radiusKm, exclude: $exclude, pages: $pages)';
}


}

/// @nodoc
abstract mixin class $JobFiltersCopyWith<$Res>  {
  factory $JobFiltersCopyWith(JobFilters value, $Res Function(JobFilters) _then) = _$JobFiltersCopyWithImpl;
@useResult
$Res call({
 String query, String location, Set<Workplace> workplace, PostedWithin? postedWithin, Set<Experience> experience, Set<JobType> jobType, int? salaryMin, int? radiusKm, String? exclude, int pages
});




}
/// @nodoc
class _$JobFiltersCopyWithImpl<$Res>
    implements $JobFiltersCopyWith<$Res> {
  _$JobFiltersCopyWithImpl(this._self, this._then);

  final JobFilters _self;
  final $Res Function(JobFilters) _then;

/// Create a copy of JobFilters
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? location = null,Object? workplace = null,Object? postedWithin = freezed,Object? experience = null,Object? jobType = null,Object? salaryMin = freezed,Object? radiusKm = freezed,Object? exclude = freezed,Object? pages = null,}) {
  return _then(_self.copyWith(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,workplace: null == workplace ? _self.workplace : workplace // ignore: cast_nullable_to_non_nullable
as Set<Workplace>,postedWithin: freezed == postedWithin ? _self.postedWithin : postedWithin // ignore: cast_nullable_to_non_nullable
as PostedWithin?,experience: null == experience ? _self.experience : experience // ignore: cast_nullable_to_non_nullable
as Set<Experience>,jobType: null == jobType ? _self.jobType : jobType // ignore: cast_nullable_to_non_nullable
as Set<JobType>,salaryMin: freezed == salaryMin ? _self.salaryMin : salaryMin // ignore: cast_nullable_to_non_nullable
as int?,radiusKm: freezed == radiusKm ? _self.radiusKm : radiusKm // ignore: cast_nullable_to_non_nullable
as int?,exclude: freezed == exclude ? _self.exclude : exclude // ignore: cast_nullable_to_non_nullable
as String?,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}



/// @nodoc


class _JobFilters extends JobFilters {
  const _JobFilters({this.query = '', this.location = 'Dublin', final  Set<Workplace> workplace = const <Workplace>{}, this.postedWithin, final  Set<Experience> experience = const <Experience>{}, final  Set<JobType> jobType = const <JobType>{}, this.salaryMin, this.radiusKm, this.exclude, this.pages = 1}): _workplace = workplace,_experience = experience,_jobType = jobType,super._();
  

@override@JsonKey() final  String query;
@override@JsonKey() final  String location;
 final  Set<Workplace> _workplace;
@override@JsonKey() Set<Workplace> get workplace {
  if (_workplace is EqualUnmodifiableSetView) return _workplace;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_workplace);
}

@override final  PostedWithin? postedWithin;
 final  Set<Experience> _experience;
@override@JsonKey() Set<Experience> get experience {
  if (_experience is EqualUnmodifiableSetView) return _experience;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_experience);
}

 final  Set<JobType> _jobType;
@override@JsonKey() Set<JobType> get jobType {
  if (_jobType is EqualUnmodifiableSetView) return _jobType;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_jobType);
}

@override final  int? salaryMin;
@override final  int? radiusKm;
/// Comma-separated words to drop from titles, e.g. "lead, principal".
@override final  String? exclude;
@override@JsonKey() final  int pages;

/// Create a copy of JobFilters
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobFiltersCopyWith<_JobFilters> get copyWith => __$JobFiltersCopyWithImpl<_JobFilters>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobFilters&&(identical(other.query, query) || other.query == query)&&(identical(other.location, location) || other.location == location)&&const DeepCollectionEquality().equals(other._workplace, _workplace)&&(identical(other.postedWithin, postedWithin) || other.postedWithin == postedWithin)&&const DeepCollectionEquality().equals(other._experience, _experience)&&const DeepCollectionEquality().equals(other._jobType, _jobType)&&(identical(other.salaryMin, salaryMin) || other.salaryMin == salaryMin)&&(identical(other.radiusKm, radiusKm) || other.radiusKm == radiusKm)&&(identical(other.exclude, exclude) || other.exclude == exclude)&&(identical(other.pages, pages) || other.pages == pages));
}


@override
int get hashCode => Object.hash(runtimeType,query,location,const DeepCollectionEquality().hash(_workplace),postedWithin,const DeepCollectionEquality().hash(_experience),const DeepCollectionEquality().hash(_jobType),salaryMin,radiusKm,exclude,pages);

@override
String toString() {
  return 'JobFilters(query: $query, location: $location, workplace: $workplace, postedWithin: $postedWithin, experience: $experience, jobType: $jobType, salaryMin: $salaryMin, radiusKm: $radiusKm, exclude: $exclude, pages: $pages)';
}


}

/// @nodoc
abstract mixin class _$JobFiltersCopyWith<$Res> implements $JobFiltersCopyWith<$Res> {
  factory _$JobFiltersCopyWith(_JobFilters value, $Res Function(_JobFilters) _then) = __$JobFiltersCopyWithImpl;
@override @useResult
$Res call({
 String query, String location, Set<Workplace> workplace, PostedWithin? postedWithin, Set<Experience> experience, Set<JobType> jobType, int? salaryMin, int? radiusKm, String? exclude, int pages
});




}
/// @nodoc
class __$JobFiltersCopyWithImpl<$Res>
    implements _$JobFiltersCopyWith<$Res> {
  __$JobFiltersCopyWithImpl(this._self, this._then);

  final _JobFilters _self;
  final $Res Function(_JobFilters) _then;

/// Create a copy of JobFilters
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? location = null,Object? workplace = null,Object? postedWithin = freezed,Object? experience = null,Object? jobType = null,Object? salaryMin = freezed,Object? radiusKm = freezed,Object? exclude = freezed,Object? pages = null,}) {
  return _then(_JobFilters(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,workplace: null == workplace ? _self._workplace : workplace // ignore: cast_nullable_to_non_nullable
as Set<Workplace>,postedWithin: freezed == postedWithin ? _self.postedWithin : postedWithin // ignore: cast_nullable_to_non_nullable
as PostedWithin?,experience: null == experience ? _self._experience : experience // ignore: cast_nullable_to_non_nullable
as Set<Experience>,jobType: null == jobType ? _self._jobType : jobType // ignore: cast_nullable_to_non_nullable
as Set<JobType>,salaryMin: freezed == salaryMin ? _self.salaryMin : salaryMin // ignore: cast_nullable_to_non_nullable
as int?,radiusKm: freezed == radiusKm ? _self.radiusKm : radiusKm // ignore: cast_nullable_to_non_nullable
as int?,exclude: freezed == exclude ? _self.exclude : exclude // ignore: cast_nullable_to_non_nullable
as String?,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
