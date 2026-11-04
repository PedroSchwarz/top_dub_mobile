import 'package:freezed_annotation/freezed_annotation.dart';

part 'job_models.freezed.dart';
part 'job_models.g.dart';

@freezed
abstract class Job with _$Job {
  const factory Job({
    required String id,
    required String source,
    required String title,
    String? company,
    String? location,
    required String url,
    String? postedAt,
    String? salary,
    String? snippet,
    String? jobType,
  }) = _Job;

  factory Job.fromJson(Map<String, dynamic> json) => _$JobFromJson(json);
}

@freezed
abstract class JobSearchResult with _$JobSearchResult {
  const factory JobSearchResult({
    required int total,

    /// Per-source status, e.g. {"linkedin": "ok (25)"}.
    @Default(<String, String>{}) Map<String, String> sources,

    /// Pre-filled searches on boards that block scraping (Indeed, IrishJobs, ...).
    @Default(<String, String>{}) Map<String, String> searchLinks,
    @Default(<Job>[]) List<Job> results,
  }) = _JobSearchResult;

  factory JobSearchResult.fromJson(Map<String, dynamic> json) => _$JobSearchResultFromJson(json);
}

/// Everything `GET /jobs/{id}` knows about one posting.
@freezed
abstract class JobDetail with _$JobDetail {
  const factory JobDetail({
    required String id,
    required String url,
    String? title,
    String? company,
    String? location,

    /// One paragraph or list item per line; list items start with "• ".
    @Default('') String description,

    /// Best-effort bullets lifted from the description's "Requirements"-style sections.
    @Default(<String>[]) List<String> requirements,
    @Default(<String>[]) List<String> responsibilities,
    String? seniority,
    String? employmentType,
    String? jobFunction,
    String? industries,
    String? applicants,
    String? postedAgo,
    String? salary,
  }) = _JobDetail;

  factory JobDetail.fromJson(Map<String, dynamic> json) => _$JobDetailFromJson(json);
}
