import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/network/api_client.dart';
import 'package:top_dub/features/jobs/data/job_filters.dart';
import 'package:top_dub/features/jobs/data/job_models.dart';

class JobsRepository {
  JobsRepository({required ApiClient client}) : _client = client;

  final ApiClient _client;

  /// Searches LinkedIn (and Jooble when configured), newest first. Throws [AppException].
  Future<JobSearchResult> search(JobFilters filters) async {
    try {
      final json = await _client.getJson('/jobs/search', query: filters.toQuery());
      return JobSearchResult.fromJson(json);
    } on ApiException catch (e) {
      throw AppException.fromApi(e);
    } on TypeError catch (e) {
      throw AppException(AppFailure.unknown, cause: e);
    }
  }
}
