import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/network/api_client.dart';
import 'package:top_dub/features/news/data/news_models.dart';

class NewsRepository {
  NewsRepository({required ApiClient client}) : _client = client;

  final ApiClient _client;

  /// Latest Irish headlines, newest first. Throws [AppException].
  Future<NewsResult> latest(NewsQuery query) async {
    try {
      final json = await _client.getJson('/news', query: query.toQuery());
      return NewsResult.fromJson(json);
    } on ApiException catch (e) {
      throw AppException.fromApi(e);
    } on TypeError catch (e) {
      throw AppException(AppFailure.unknown, cause: e);
    }
  }
}
