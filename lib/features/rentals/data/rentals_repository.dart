import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/network/api_client.dart';
import 'package:top_dub/features/rentals/data/rental_filters.dart';
import 'package:top_dub/features/rentals/data/rental_models.dart';

class RentalsRepository {
  RentalsRepository({required ApiClient client}) : _client = client;

  final ApiClient _client;

  /// Every listing seen this session, so a detail page can open without re-scraping.
  final Map<String, RankedListing> _byId = {};

  /// Scrapes and ranks listings. Throws [AppException].
  Future<RentalSearchResult> search(RentalFilters filters) async {
    try {
      final json = await _client.getJson('/rentals/search', query: filters.toQuery());
      final result = RentalSearchResult.fromJson(json);
      _byId.addAll({for (final r in result.results) r.listing.id: r});
      return result;
    } on ApiException catch (e) {
      throw AppException.fromApi(e);
    } on TypeError catch (e) {
      // The backend changed shape: report it instead of crashing the screen.
      throw AppException(AppFailure.unknown, cause: e);
    }
  }

  RankedListing? cachedListing(String id) => _byId[id];
}
