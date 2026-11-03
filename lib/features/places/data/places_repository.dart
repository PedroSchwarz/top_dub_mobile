import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/network/api_client.dart';
import 'package:top_dub/features/places/data/place_models.dart';

class PlacesRepository {
  PlacesRepository({required ApiClient client}) : _client = client;

  final ApiClient _client;

  /// Places to visit, most famous first. Throws [AppException].
  Future<PlacesResult> top(PlacesQuery query) async {
    try {
      final json = await _client.getJson('/places', query: query.toQuery());
      return PlacesResult.fromJson(json);
    } on ApiException catch (e) {
      throw AppException.fromApi(e);
    } on TypeError catch (e) {
      throw AppException(AppFailure.unknown, cause: e);
    }
  }
}
