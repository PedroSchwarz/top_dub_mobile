// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'news_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Article _$ArticleFromJson(Map<String, dynamic> json) => _Article(
  id: json['id'] as String,
  source: json['source'] as String,
  title: json['title'] as String,
  url: json['url'] as String,
  summary: json['summary'] as String?,
  publishedAt: json['published_at'] as String?,
  image: json['image'] as String?,
  category: json['category'] as String?,
  dublin: json['dublin'] as bool? ?? false,
);

Map<String, dynamic> _$ArticleToJson(_Article instance) => <String, dynamic>{
  'id': instance.id,
  'source': instance.source,
  'title': instance.title,
  'url': instance.url,
  'summary': instance.summary,
  'published_at': instance.publishedAt,
  'image': instance.image,
  'category': instance.category,
  'dublin': instance.dublin,
};

_NewsResult _$NewsResultFromJson(Map<String, dynamic> json) => _NewsResult(
  total: (json['total'] as num).toInt(),
  sources:
      (json['sources'] as Map<String, dynamic>?)?.map((k, e) => MapEntry(k, e as String)) ?? const <String, String>{},
  results:
      (json['results'] as List<dynamic>?)?.map((e) => Article.fromJson(e as Map<String, dynamic>)).toList() ??
      const <Article>[],
);

Map<String, dynamic> _$NewsResultToJson(_NewsResult instance) => <String, dynamic>{
  'total': instance.total,
  'sources': instance.sources,
  'results': instance.results.map((e) => e.toJson()).toList(),
};
