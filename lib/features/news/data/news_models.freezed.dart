// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'news_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Article {

 String get id; String get source; String get title; String get url; String? get summary;/// ISO 8601, UTC.
 String? get publishedAt; String? get image; String? get category; bool get dublin;
/// Create a copy of Article
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArticleCopyWith<Article> get copyWith => _$ArticleCopyWithImpl<Article>(this as Article, _$identity);

  /// Serializes this Article to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Article&&(identical(other.id, id) || other.id == id)&&(identical(other.source, source) || other.source == source)&&(identical(other.title, title) || other.title == title)&&(identical(other.url, url) || other.url == url)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.image, image) || other.image == image)&&(identical(other.category, category) || other.category == category)&&(identical(other.dublin, dublin) || other.dublin == dublin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,source,title,url,summary,publishedAt,image,category,dublin);

@override
String toString() {
  return 'Article(id: $id, source: $source, title: $title, url: $url, summary: $summary, publishedAt: $publishedAt, image: $image, category: $category, dublin: $dublin)';
}


}

/// @nodoc
abstract mixin class $ArticleCopyWith<$Res>  {
  factory $ArticleCopyWith(Article value, $Res Function(Article) _then) = _$ArticleCopyWithImpl;
@useResult
$Res call({
 String id, String source, String title, String url, String? summary, String? publishedAt, String? image, String? category, bool dublin
});




}
/// @nodoc
class _$ArticleCopyWithImpl<$Res>
    implements $ArticleCopyWith<$Res> {
  _$ArticleCopyWithImpl(this._self, this._then);

  final Article _self;
  final $Res Function(Article) _then;

/// Create a copy of Article
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? source = null,Object? title = null,Object? url = null,Object? summary = freezed,Object? publishedAt = freezed,Object? image = freezed,Object? category = freezed,Object? dublin = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,dublin: null == dublin ? _self.dublin : dublin // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _Article implements Article {
  const _Article({required this.id, required this.source, required this.title, required this.url, this.summary, this.publishedAt, this.image, this.category, this.dublin = false});
  factory _Article.fromJson(Map<String, dynamic> json) => _$ArticleFromJson(json);

@override final  String id;
@override final  String source;
@override final  String title;
@override final  String url;
@override final  String? summary;
/// ISO 8601, UTC.
@override final  String? publishedAt;
@override final  String? image;
@override final  String? category;
@override@JsonKey() final  bool dublin;

/// Create a copy of Article
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArticleCopyWith<_Article> get copyWith => __$ArticleCopyWithImpl<_Article>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArticleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Article&&(identical(other.id, id) || other.id == id)&&(identical(other.source, source) || other.source == source)&&(identical(other.title, title) || other.title == title)&&(identical(other.url, url) || other.url == url)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.publishedAt, publishedAt) || other.publishedAt == publishedAt)&&(identical(other.image, image) || other.image == image)&&(identical(other.category, category) || other.category == category)&&(identical(other.dublin, dublin) || other.dublin == dublin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,source,title,url,summary,publishedAt,image,category,dublin);

@override
String toString() {
  return 'Article(id: $id, source: $source, title: $title, url: $url, summary: $summary, publishedAt: $publishedAt, image: $image, category: $category, dublin: $dublin)';
}


}

/// @nodoc
abstract mixin class _$ArticleCopyWith<$Res> implements $ArticleCopyWith<$Res> {
  factory _$ArticleCopyWith(_Article value, $Res Function(_Article) _then) = __$ArticleCopyWithImpl;
@override @useResult
$Res call({
 String id, String source, String title, String url, String? summary, String? publishedAt, String? image, String? category, bool dublin
});




}
/// @nodoc
class __$ArticleCopyWithImpl<$Res>
    implements _$ArticleCopyWith<$Res> {
  __$ArticleCopyWithImpl(this._self, this._then);

  final _Article _self;
  final $Res Function(_Article) _then;

/// Create a copy of Article
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? source = null,Object? title = null,Object? url = null,Object? summary = freezed,Object? publishedAt = freezed,Object? image = freezed,Object? category = freezed,Object? dublin = null,}) {
  return _then(_Article(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,publishedAt: freezed == publishedAt ? _self.publishedAt : publishedAt // ignore: cast_nullable_to_non_nullable
as String?,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,dublin: null == dublin ? _self.dublin : dublin // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$NewsResult {

 int get total;/// Per-feed status, e.g. {"rte": "ok (30)", "irishexaminer": "error: HTTP 503"}.
 Map<String, String> get sources; List<Article> get results;
/// Create a copy of NewsResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewsResultCopyWith<NewsResult> get copyWith => _$NewsResultCopyWithImpl<NewsResult>(this as NewsResult, _$identity);

  /// Serializes this NewsResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsResult&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.sources, sources)&&const DeepCollectionEquality().equals(other.results, results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,const DeepCollectionEquality().hash(sources),const DeepCollectionEquality().hash(results));

@override
String toString() {
  return 'NewsResult(total: $total, sources: $sources, results: $results)';
}


}

/// @nodoc
abstract mixin class $NewsResultCopyWith<$Res>  {
  factory $NewsResultCopyWith(NewsResult value, $Res Function(NewsResult) _then) = _$NewsResultCopyWithImpl;
@useResult
$Res call({
 int total, Map<String, String> sources, List<Article> results
});




}
/// @nodoc
class _$NewsResultCopyWithImpl<$Res>
    implements $NewsResultCopyWith<$Res> {
  _$NewsResultCopyWithImpl(this._self, this._then);

  final NewsResult _self;
  final $Res Function(NewsResult) _then;

/// Create a copy of NewsResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? sources = null,Object? results = null,}) {
  return _then(_self.copyWith(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as Map<String, String>,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<Article>,
  ));
}

}



/// @nodoc
@JsonSerializable()

class _NewsResult implements NewsResult {
  const _NewsResult({required this.total, final  Map<String, String> sources = const <String, String>{}, final  List<Article> results = const <Article>[]}): _sources = sources,_results = results;
  factory _NewsResult.fromJson(Map<String, dynamic> json) => _$NewsResultFromJson(json);

@override final  int total;
/// Per-feed status, e.g. {"rte": "ok (30)", "irishexaminer": "error: HTTP 503"}.
 final  Map<String, String> _sources;
/// Per-feed status, e.g. {"rte": "ok (30)", "irishexaminer": "error: HTTP 503"}.
@override@JsonKey() Map<String, String> get sources {
  if (_sources is EqualUnmodifiableMapView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_sources);
}

 final  List<Article> _results;
@override@JsonKey() List<Article> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of NewsResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewsResultCopyWith<_NewsResult> get copyWith => __$NewsResultCopyWithImpl<_NewsResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NewsResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewsResult&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other._sources, _sources)&&const DeepCollectionEquality().equals(other._results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,const DeepCollectionEquality().hash(_sources),const DeepCollectionEquality().hash(_results));

@override
String toString() {
  return 'NewsResult(total: $total, sources: $sources, results: $results)';
}


}

/// @nodoc
abstract mixin class _$NewsResultCopyWith<$Res> implements $NewsResultCopyWith<$Res> {
  factory _$NewsResultCopyWith(_NewsResult value, $Res Function(_NewsResult) _then) = __$NewsResultCopyWithImpl;
@override @useResult
$Res call({
 int total, Map<String, String> sources, List<Article> results
});




}
/// @nodoc
class __$NewsResultCopyWithImpl<$Res>
    implements _$NewsResultCopyWith<$Res> {
  __$NewsResultCopyWithImpl(this._self, this._then);

  final _NewsResult _self;
  final $Res Function(_NewsResult) _then;

/// Create a copy of NewsResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? sources = null,Object? results = null,}) {
  return _then(_NewsResult(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as Map<String, String>,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<Article>,
  ));
}


}

/// @nodoc
mixin _$NewsQuery {

 NewsScope get scope; String get text;
/// Create a copy of NewsQuery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewsQueryCopyWith<NewsQuery> get copyWith => _$NewsQueryCopyWithImpl<NewsQuery>(this as NewsQuery, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsQuery&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode => Object.hash(runtimeType,scope,text);

@override
String toString() {
  return 'NewsQuery(scope: $scope, text: $text)';
}


}

/// @nodoc
abstract mixin class $NewsQueryCopyWith<$Res>  {
  factory $NewsQueryCopyWith(NewsQuery value, $Res Function(NewsQuery) _then) = _$NewsQueryCopyWithImpl;
@useResult
$Res call({
 NewsScope scope, String text
});




}
/// @nodoc
class _$NewsQueryCopyWithImpl<$Res>
    implements $NewsQueryCopyWith<$Res> {
  _$NewsQueryCopyWithImpl(this._self, this._then);

  final NewsQuery _self;
  final $Res Function(NewsQuery) _then;

/// Create a copy of NewsQuery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scope = null,Object? text = null,}) {
  return _then(_self.copyWith(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as NewsScope,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}



/// @nodoc


class _NewsQuery extends NewsQuery {
  const _NewsQuery({this.scope = NewsScope.ireland, this.text = ''}): super._();
  

@override@JsonKey() final  NewsScope scope;
@override@JsonKey() final  String text;

/// Create a copy of NewsQuery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewsQueryCopyWith<_NewsQuery> get copyWith => __$NewsQueryCopyWithImpl<_NewsQuery>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewsQuery&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode => Object.hash(runtimeType,scope,text);

@override
String toString() {
  return 'NewsQuery(scope: $scope, text: $text)';
}


}

/// @nodoc
abstract mixin class _$NewsQueryCopyWith<$Res> implements $NewsQueryCopyWith<$Res> {
  factory _$NewsQueryCopyWith(_NewsQuery value, $Res Function(_NewsQuery) _then) = __$NewsQueryCopyWithImpl;
@override @useResult
$Res call({
 NewsScope scope, String text
});




}
/// @nodoc
class __$NewsQueryCopyWithImpl<$Res>
    implements _$NewsQueryCopyWith<$Res> {
  __$NewsQueryCopyWithImpl(this._self, this._then);

  final _NewsQuery _self;
  final $Res Function(_NewsQuery) _then;

/// Create a copy of NewsQuery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scope = null,Object? text = null,}) {
  return _then(_NewsQuery(
scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as NewsScope,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
