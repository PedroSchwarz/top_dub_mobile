import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/network/api_client.dart';
import 'package:top_dub/features/jobs/data/job_filters.dart';
import 'package:top_dub/features/jobs/data/job_models.dart';

class JobsRepository {
  JobsRepository({required ApiClient client}) : _client = client;

  final ApiClient _client;

  /// Every job seen this session, so a detail page has a title before its details load.
  final Map<String, Job> _byId = {};

  /// Searches LinkedIn, newest first. Throws [AppException].
  Future<JobSearchResult> search(JobFilters filters) async {
    try {
      final json = await _client.getJson('/jobs/search', query: filters.toQuery());
      final result = JobSearchResult.fromJson(json);
      _byId.addAll({for (final j in result.results) j.id: j});
      return result;
    } on ApiException catch (e) {
      throw AppException.fromApi(e);
    } on TypeError catch (e) {
      throw AppException(AppFailure.unknown, cause: e);
    }
  }

  /// Full description, requirements and criteria for one job. Throws [AppException].
  Future<JobDetail> detail(String id) async {
    try {
      final json = await _client.getJson('/jobs/$id');
      return JobDetail.fromJson(json);
    } on ApiException catch (e) {
      throw AppException.fromApi(e);
    } on TypeError catch (e) {
      throw AppException(AppFailure.unknown, cause: e);
    }
  }

  Job? cachedJob(String id) => _byId[id];
}
