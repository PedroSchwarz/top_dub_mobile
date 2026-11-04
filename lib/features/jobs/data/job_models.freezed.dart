// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Job {

 String get id; String get source; String get title; String? get company; String? get location; String get url; String? get postedAt; String? get salary; String? get snippet; String? get jobType;
/// Create a copy of Job
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobCopyWith<Job> get copyWith => _$JobCopyWithImpl<Job>(this as Job, _$identity);

  /// Serializes this Job to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Job&&(identical(other.id, id) || other.id == id)&&(identical(other.source, source) || other.source == source)&&(identical(other.title, title) || other.title == title)&&(identical(other.company, company) || other.company == company)&&(identical(other.location, location) || other.location == location)&&(identical(other.url, url) || other.url == url)&&(identical(other.postedAt, postedAt) || other.postedAt == postedAt)&&(identical(other.salary, salary) || other.salary == salary)&&(identical(other.snippet, snippet) || other.snippet == snippet)&&(identical(other.jobType, jobType) || other.jobType == jobType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,source,title,company,location,url,postedAt,salary,snippet,jobType);

@override
String toString() {
  return 'Job(id: $id, source: $source, title: $title, company: $company, location: $location, url: $url, postedAt: $postedAt, salary: $salary, snippet: $snippet, jobType: $jobType)';
}


}

/// @nodoc
abstract mixin class $JobCopyWith<$Res>  {
  factory $JobCopyWith(Job value, $Res Function(Job) _then) = _$JobCopyWithImpl;
@useResult
$Res call({
 String id, String source, String title, String? company, String? location, String url, String? postedAt, String? salary, String? snippet, String? jobType
});




}
/// @nodoc
class _$JobCopyWithImpl<$Res>
    implements $JobCopyWith<$Res> {
  _$JobCopyWithImpl(this._self, this._then);

  final Job _self;
  final $Res Function(Job) _then;

/// Create a copy of Job
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? source = null,Object? title = null,Object? company = freezed,Object? location = freezed,Object? url = null,Object? postedAt = freezed,Object? salary = freezed,Object? snippet = freezed,Object? jobType = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,postedAt: freezed == postedAt ? _self.postedAt : postedAt // ignore: cast_nullable_to_non_nullable
as String?,salary: freezed == salary ? _self.salary : salary // ignore: cast_nullable_to_non_nullable
as String?,snippet: freezed == snippet ? _self.snippet : snippet // ignore: cast_nullable_to_non_nullable
as String?,jobType: freezed == jobType ? _self.jobType : jobType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _Job implements Job {
  const _Job({required this.id, required this.source, required this.title, this.company, this.location, required this.url, this.postedAt, this.salary, this.snippet, this.jobType});
  factory _Job.fromJson(Map<String, dynamic> json) => _$JobFromJson(json);

@override final  String id;
@override final  String source;
@override final  String title;
@override final  String? company;
@override final  String? location;
@override final  String url;
@override final  String? postedAt;
@override final  String? salary;
@override final  String? snippet;
@override final  String? jobType;

/// Create a copy of Job
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobCopyWith<_Job> get copyWith => __$JobCopyWithImpl<_Job>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JobToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Job&&(identical(other.id, id) || other.id == id)&&(identical(other.source, source) || other.source == source)&&(identical(other.title, title) || other.title == title)&&(identical(other.company, company) || other.company == company)&&(identical(other.location, location) || other.location == location)&&(identical(other.url, url) || other.url == url)&&(identical(other.postedAt, postedAt) || other.postedAt == postedAt)&&(identical(other.salary, salary) || other.salary == salary)&&(identical(other.snippet, snippet) || other.snippet == snippet)&&(identical(other.jobType, jobType) || other.jobType == jobType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,source,title,company,location,url,postedAt,salary,snippet,jobType);

@override
String toString() {
  return 'Job(id: $id, source: $source, title: $title, company: $company, location: $location, url: $url, postedAt: $postedAt, salary: $salary, snippet: $snippet, jobType: $jobType)';
}


}

/// @nodoc
abstract mixin class _$JobCopyWith<$Res> implements $JobCopyWith<$Res> {
  factory _$JobCopyWith(_Job value, $Res Function(_Job) _then) = __$JobCopyWithImpl;
@override @useResult
$Res call({
 String id, String source, String title, String? company, String? location, String url, String? postedAt, String? salary, String? snippet, String? jobType
});




}
/// @nodoc
class __$JobCopyWithImpl<$Res>
    implements _$JobCopyWith<$Res> {
  __$JobCopyWithImpl(this._self, this._then);

  final _Job _self;
  final $Res Function(_Job) _then;

/// Create a copy of Job
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? source = null,Object? title = null,Object? company = freezed,Object? location = freezed,Object? url = null,Object? postedAt = freezed,Object? salary = freezed,Object? snippet = freezed,Object? jobType = freezed,}) {
  return _then(_Job(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,postedAt: freezed == postedAt ? _self.postedAt : postedAt // ignore: cast_nullable_to_non_nullable
as String?,salary: freezed == salary ? _self.salary : salary // ignore: cast_nullable_to_non_nullable
as String?,snippet: freezed == snippet ? _self.snippet : snippet // ignore: cast_nullable_to_non_nullable
as String?,jobType: freezed == jobType ? _self.jobType : jobType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$JobSearchResult {

 int get total;/// Per-source status, e.g. {"linkedin": "ok (25)"}.
 Map<String, String> get sources;/// Pre-filled searches on boards that block scraping (Indeed, IrishJobs, ...).
 Map<String, String> get searchLinks; List<Job> get results;
/// Create a copy of JobSearchResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobSearchResultCopyWith<JobSearchResult> get copyWith => _$JobSearchResultCopyWithImpl<JobSearchResult>(this as JobSearchResult, _$identity);

  /// Serializes this JobSearchResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobSearchResult&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.sources, sources)&&const DeepCollectionEquality().equals(other.searchLinks, searchLinks)&&const DeepCollectionEquality().equals(other.results, results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,const DeepCollectionEquality().hash(sources),const DeepCollectionEquality().hash(searchLinks),const DeepCollectionEquality().hash(results));

@override
String toString() {
  return 'JobSearchResult(total: $total, sources: $sources, searchLinks: $searchLinks, results: $results)';
}


}

/// @nodoc
abstract mixin class $JobSearchResultCopyWith<$Res>  {
  factory $JobSearchResultCopyWith(JobSearchResult value, $Res Function(JobSearchResult) _then) = _$JobSearchResultCopyWithImpl;
@useResult
$Res call({
 int total, Map<String, String> sources, Map<String, String> searchLinks, List<Job> results
});




}
/// @nodoc
class _$JobSearchResultCopyWithImpl<$Res>
    implements $JobSearchResultCopyWith<$Res> {
  _$JobSearchResultCopyWithImpl(this._self, this._then);

  final JobSearchResult _self;
  final $Res Function(JobSearchResult) _then;

/// Create a copy of JobSearchResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? sources = null,Object? searchLinks = null,Object? results = null,}) {
  return _then(_self.copyWith(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as Map<String, String>,searchLinks: null == searchLinks ? _self.searchLinks : searchLinks // ignore: cast_nullable_to_non_nullable
as Map<String, String>,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<Job>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _JobSearchResult implements JobSearchResult {
  const _JobSearchResult({required this.total, final  Map<String, String> sources = const <String, String>{}, final  Map<String, String> searchLinks = const <String, String>{}, final  List<Job> results = const <Job>[]}): _sources = sources,_searchLinks = searchLinks,_results = results;
  factory _JobSearchResult.fromJson(Map<String, dynamic> json) => _$JobSearchResultFromJson(json);

@override final  int total;
/// Per-source status, e.g. {"linkedin": "ok (25)"}.
 final  Map<String, String> _sources;
/// Per-source status, e.g. {"linkedin": "ok (25)"}.
@override@JsonKey() Map<String, String> get sources {
  if (_sources is EqualUnmodifiableMapView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_sources);
}

/// Pre-filled searches on boards that block scraping (Indeed, IrishJobs, ...).
 final  Map<String, String> _searchLinks;
/// Pre-filled searches on boards that block scraping (Indeed, IrishJobs, ...).
@override@JsonKey() Map<String, String> get searchLinks {
  if (_searchLinks is EqualUnmodifiableMapView) return _searchLinks;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_searchLinks);
}

 final  List<Job> _results;
@override@JsonKey() List<Job> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of JobSearchResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobSearchResultCopyWith<_JobSearchResult> get copyWith => __$JobSearchResultCopyWithImpl<_JobSearchResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JobSearchResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobSearchResult&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other._sources, _sources)&&const DeepCollectionEquality().equals(other._searchLinks, _searchLinks)&&const DeepCollectionEquality().equals(other._results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,const DeepCollectionEquality().hash(_sources),const DeepCollectionEquality().hash(_searchLinks),const DeepCollectionEquality().hash(_results));

@override
String toString() {
  return 'JobSearchResult(total: $total, sources: $sources, searchLinks: $searchLinks, results: $results)';
}


}

/// @nodoc
abstract mixin class _$JobSearchResultCopyWith<$Res> implements $JobSearchResultCopyWith<$Res> {
  factory _$JobSearchResultCopyWith(_JobSearchResult value, $Res Function(_JobSearchResult) _then) = __$JobSearchResultCopyWithImpl;
@override @useResult
$Res call({
 int total, Map<String, String> sources, Map<String, String> searchLinks, List<Job> results
});




}
/// @nodoc
class __$JobSearchResultCopyWithImpl<$Res>
    implements _$JobSearchResultCopyWith<$Res> {
  __$JobSearchResultCopyWithImpl(this._self, this._then);

  final _JobSearchResult _self;
  final $Res Function(_JobSearchResult) _then;

/// Create a copy of JobSearchResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? sources = null,Object? searchLinks = null,Object? results = null,}) {
  return _then(_JobSearchResult(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as Map<String, String>,searchLinks: null == searchLinks ? _self._searchLinks : searchLinks // ignore: cast_nullable_to_non_nullable
as Map<String, String>,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<Job>,
  ));
}


}


/// @nodoc
mixin _$JobDetail {

 String get id; String get url; String? get title; String? get company; String? get location;/// One paragraph or list item per line; list items start with "• ".
 String get description;/// Best-effort bullets lifted from the description's "Requirements"-style sections.
 List<String> get requirements; List<String> get responsibilities; String? get seniority; String? get employmentType; String? get jobFunction; String? get industries; String? get applicants; String? get postedAgo; String? get salary;
/// Create a copy of JobDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobDetailCopyWith<JobDetail> get copyWith => _$JobDetailCopyWithImpl<JobDetail>(this as JobDetail, _$identity);

  /// Serializes this JobDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.url, url) || other.url == url)&&(identical(other.title, title) || other.title == title)&&(identical(other.company, company) || other.company == company)&&(identical(other.location, location) || other.location == location)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.requirements, requirements)&&const DeepCollectionEquality().equals(other.responsibilities, responsibilities)&&(identical(other.seniority, seniority) || other.seniority == seniority)&&(identical(other.employmentType, employmentType) || other.employmentType == employmentType)&&(identical(other.jobFunction, jobFunction) || other.jobFunction == jobFunction)&&(identical(other.industries, industries) || other.industries == industries)&&(identical(other.applicants, applicants) || other.applicants == applicants)&&(identical(other.postedAgo, postedAgo) || other.postedAgo == postedAgo)&&(identical(other.salary, salary) || other.salary == salary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,url,title,company,location,description,const DeepCollectionEquality().hash(requirements),const DeepCollectionEquality().hash(responsibilities),seniority,employmentType,jobFunction,industries,applicants,postedAgo,salary);

@override
String toString() {
  return 'JobDetail(id: $id, url: $url, title: $title, company: $company, location: $location, description: $description, requirements: $requirements, responsibilities: $responsibilities, seniority: $seniority, employmentType: $employmentType, jobFunction: $jobFunction, industries: $industries, applicants: $applicants, postedAgo: $postedAgo, salary: $salary)';
}


}

/// @nodoc
abstract mixin class $JobDetailCopyWith<$Res>  {
  factory $JobDetailCopyWith(JobDetail value, $Res Function(JobDetail) _then) = _$JobDetailCopyWithImpl;
@useResult
$Res call({
 String id, String url, String? title, String? company, String? location, String description, List<String> requirements, List<String> responsibilities, String? seniority, String? employmentType, String? jobFunction, String? industries, String? applicants, String? postedAgo, String? salary
});




}
/// @nodoc
class _$JobDetailCopyWithImpl<$Res>
    implements $JobDetailCopyWith<$Res> {
  _$JobDetailCopyWithImpl(this._self, this._then);

  final JobDetail _self;
  final $Res Function(JobDetail) _then;

/// Create a copy of JobDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? url = null,Object? title = freezed,Object? company = freezed,Object? location = freezed,Object? description = null,Object? requirements = null,Object? responsibilities = null,Object? seniority = freezed,Object? employmentType = freezed,Object? jobFunction = freezed,Object? industries = freezed,Object? applicants = freezed,Object? postedAgo = freezed,Object? salary = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,requirements: null == requirements ? _self.requirements : requirements // ignore: cast_nullable_to_non_nullable
as List<String>,responsibilities: null == responsibilities ? _self.responsibilities : responsibilities // ignore: cast_nullable_to_non_nullable
as List<String>,seniority: freezed == seniority ? _self.seniority : seniority // ignore: cast_nullable_to_non_nullable
as String?,employmentType: freezed == employmentType ? _self.employmentType : employmentType // ignore: cast_nullable_to_non_nullable
as String?,jobFunction: freezed == jobFunction ? _self.jobFunction : jobFunction // ignore: cast_nullable_to_non_nullable
as String?,industries: freezed == industries ? _self.industries : industries // ignore: cast_nullable_to_non_nullable
as String?,applicants: freezed == applicants ? _self.applicants : applicants // ignore: cast_nullable_to_non_nullable
as String?,postedAgo: freezed == postedAgo ? _self.postedAgo : postedAgo // ignore: cast_nullable_to_non_nullable
as String?,salary: freezed == salary ? _self.salary : salary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _JobDetail implements JobDetail {
  const _JobDetail({required this.id, required this.url, this.title, this.company, this.location, this.description = '', final  List<String> requirements = const <String>[], final  List<String> responsibilities = const <String>[], this.seniority, this.employmentType, this.jobFunction, this.industries, this.applicants, this.postedAgo, this.salary}): _requirements = requirements,_responsibilities = responsibilities;
  factory _JobDetail.fromJson(Map<String, dynamic> json) => _$JobDetailFromJson(json);

@override final  String id;
@override final  String url;
@override final  String? title;
@override final  String? company;
@override final  String? location;
/// One paragraph or list item per line; list items start with "• ".
@override@JsonKey() final  String description;
/// Best-effort bullets lifted from the description's "Requirements"-style sections.
 final  List<String> _requirements;
/// Best-effort bullets lifted from the description's "Requirements"-style sections.
@override@JsonKey() List<String> get requirements {
  if (_requirements is EqualUnmodifiableListView) return _requirements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requirements);
}

 final  List<String> _responsibilities;
@override@JsonKey() List<String> get responsibilities {
  if (_responsibilities is EqualUnmodifiableListView) return _responsibilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_responsibilities);
}

@override final  String? seniority;
@override final  String? employmentType;
@override final  String? jobFunction;
@override final  String? industries;
@override final  String? applicants;
@override final  String? postedAgo;
@override final  String? salary;

/// Create a copy of JobDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobDetailCopyWith<_JobDetail> get copyWith => __$JobDetailCopyWithImpl<_JobDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JobDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.url, url) || other.url == url)&&(identical(other.title, title) || other.title == title)&&(identical(other.company, company) || other.company == company)&&(identical(other.location, location) || other.location == location)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._requirements, _requirements)&&const DeepCollectionEquality().equals(other._responsibilities, _responsibilities)&&(identical(other.seniority, seniority) || other.seniority == seniority)&&(identical(other.employmentType, employmentType) || other.employmentType == employmentType)&&(identical(other.jobFunction, jobFunction) || other.jobFunction == jobFunction)&&(identical(other.industries, industries) || other.industries == industries)&&(identical(other.applicants, applicants) || other.applicants == applicants)&&(identical(other.postedAgo, postedAgo) || other.postedAgo == postedAgo)&&(identical(other.salary, salary) || other.salary == salary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,url,title,company,location,description,const DeepCollectionEquality().hash(_requirements),const DeepCollectionEquality().hash(_responsibilities),seniority,employmentType,jobFunction,industries,applicants,postedAgo,salary);

@override
String toString() {
  return 'JobDetail(id: $id, url: $url, title: $title, company: $company, location: $location, description: $description, requirements: $requirements, responsibilities: $responsibilities, seniority: $seniority, employmentType: $employmentType, jobFunction: $jobFunction, industries: $industries, applicants: $applicants, postedAgo: $postedAgo, salary: $salary)';
}


}

/// @nodoc
abstract mixin class _$JobDetailCopyWith<$Res> implements $JobDetailCopyWith<$Res> {
  factory _$JobDetailCopyWith(_JobDetail value, $Res Function(_JobDetail) _then) = __$JobDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String url, String? title, String? company, String? location, String description, List<String> requirements, List<String> responsibilities, String? seniority, String? employmentType, String? jobFunction, String? industries, String? applicants, String? postedAgo, String? salary
});




}
/// @nodoc
class __$JobDetailCopyWithImpl<$Res>
    implements _$JobDetailCopyWith<$Res> {
  __$JobDetailCopyWithImpl(this._self, this._then);

  final _JobDetail _self;
  final $Res Function(_JobDetail) _then;

/// Create a copy of JobDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? url = null,Object? title = freezed,Object? company = freezed,Object? location = freezed,Object? description = null,Object? requirements = null,Object? responsibilities = null,Object? seniority = freezed,Object? employmentType = freezed,Object? jobFunction = freezed,Object? industries = freezed,Object? applicants = freezed,Object? postedAgo = freezed,Object? salary = freezed,}) {
  return _then(_JobDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,company: freezed == company ? _self.company : company // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,requirements: null == requirements ? _self._requirements : requirements // ignore: cast_nullable_to_non_nullable
as List<String>,responsibilities: null == responsibilities ? _self._responsibilities : responsibilities // ignore: cast_nullable_to_non_nullable
as List<String>,seniority: freezed == seniority ? _self.seniority : seniority // ignore: cast_nullable_to_non_nullable
as String?,employmentType: freezed == employmentType ? _self.employmentType : employmentType // ignore: cast_nullable_to_non_nullable
as String?,jobFunction: freezed == jobFunction ? _self.jobFunction : jobFunction // ignore: cast_nullable_to_non_nullable
as String?,industries: freezed == industries ? _self.industries : industries // ignore: cast_nullable_to_non_nullable
as String?,applicants: freezed == applicants ? _self.applicants : applicants // ignore: cast_nullable_to_non_nullable
as String?,postedAgo: freezed == postedAgo ? _self.postedAgo : postedAgo // ignore: cast_nullable_to_non_nullable
as String?,salary: freezed == salary ? _self.salary : salary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
