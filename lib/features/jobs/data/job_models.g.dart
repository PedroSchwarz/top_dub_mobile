// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Job _$JobFromJson(Map<String, dynamic> json) => _Job(
  id: json['id'] as String,
  source: json['source'] as String,
  title: json['title'] as String,
  company: json['company'] as String?,
  location: json['location'] as String?,
  url: json['url'] as String,
  postedAt: json['posted_at'] as String?,
  salary: json['salary'] as String?,
  snippet: json['snippet'] as String?,
  jobType: json['job_type'] as String?,
);

Map<String, dynamic> _$JobToJson(_Job instance) => <String, dynamic>{
  'id': instance.id,
  'source': instance.source,
  'title': instance.title,
  'company': instance.company,
  'location': instance.location,
  'url': instance.url,
  'posted_at': instance.postedAt,
  'salary': instance.salary,
  'snippet': instance.snippet,
  'job_type': instance.jobType,
};

_JobSearchResult _$JobSearchResultFromJson(Map<String, dynamic> json) =>
    _JobSearchResult(
      total: (json['total'] as num).toInt(),
      sources:
          (json['sources'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const <String, String>{},
      searchLinks:
          (json['search_links'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const <String, String>{},
      results:
          (json['results'] as List<dynamic>?)
              ?.map((e) => Job.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <Job>[],
    );

Map<String, dynamic> _$JobSearchResultToJson(_JobSearchResult instance) =>
    <String, dynamic>{
      'total': instance.total,
      'sources': instance.sources,
      'search_links': instance.searchLinks,
      'results': instance.results.map((e) => e.toJson()).toList(),
    };
