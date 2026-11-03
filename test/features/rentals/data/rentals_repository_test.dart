import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/network/api_client.dart';
import 'package:top_dub/features/rentals/data/rental_filters.dart';
import 'package:top_dub/features/rentals/data/rentals_repository.dart';

import '../../../helpers/fixtures.dart';

class _MockApiClient extends Mock implements ApiClient {}

void main() {
  late ApiClient client;
  late RentalsRepository repository;

  setUp(() {
    client = _MockApiClient();
    repository = RentalsRepository(client: client);
  });

  test('parses the ranking and caches listings by id', () async {
    when(() => client.getJson('/rentals/search', query: any(named: 'query')))
        .thenAnswer((_) async => rentalSearchJson);

    final result = await repository.search(const RentalFilters());

    expect(result.totalScraped, 40);
    expect(result.results.first.listing.priceMonthly, 2300.0);
    expect(result.results.first.breakdown.reviews, isNull);
    expect(result.results.last.listing.isPrivateLandlord, isTrue);
    expect(repository.cachedListing('4801234')?.rank, 1);
    expect(repository.cachedListing('missing'), isNull);
  });

  test('sends filters as backend query params', () async {
    when(() => client.getJson(any(), query: any(named: 'query'))).thenAnswer((_) async => rentalSearchJson);

    await repository.search(const RentalFilters(
      maxPrice: 2500,
      mustHave: {Perk.parking, Perk.petsAllowed},
      target: 'Barrow Street',
      propertyType: PropertyType.apartment,
    ));

    final query = verify(() => client.getJson('/rentals/search', query: captureAny(named: 'query')))
        .captured
        .single as Map<String, Object?>;
    expect(query['max_price'], 2500);
    expect(query['must_have'], 'parking,pets_allowed');
    expect(query['target'], 'Barrow Street');
    expect(query['property_type'], 'apartment');
    expect(query['w_value'], 0.35);
  });

  test('translates ApiException into AppException', () async {
    when(() => client.getJson(any(), query: any(named: 'query')))
        .thenThrow(const ApiException(ApiErrorType.badRequest, statusCode: 400, detail: "Could not geocode 'X'"));

    await expectLater(
      repository.search(const RentalFilters()),
      throwsA(isA<AppException>()
          .having((e) => e.failure, 'failure', AppFailure.badRequest)
          .having((e) => e.detail, 'detail', "Could not geocode 'X'")),
    );
  });

  test('reports an unexpected payload as unknown instead of crashing', () async {
    when(() => client.getJson(any(), query: any(named: 'query'))).thenAnswer((_) async => {'results': 'nope'});
    await expectLater(
      repository.search(const RentalFilters()),
      throwsA(isA<AppException>().having((e) => e.failure, 'failure', AppFailure.unknown)),
    );
  });
}
