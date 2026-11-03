import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/network/api_client.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/features/news/data/news_repository.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/places/data/places_repository.dart';

import '../helpers/fixtures.dart';

class _MockApiClient extends Mock implements ApiClient {}

void main() {
  late ApiClient client;

  setUp(() => client = _MockApiClient());

  group('NewsRepository', () {
    test('sends scope and filter, parses stories', () async {
      when(() => client.getJson('/news', query: any(named: 'query'))).thenAnswer((_) async => newsJson);

      final result = await NewsRepository(
        client: client,
      ).latest(const NewsQuery(scope: NewsScope.dublin, text: '  luas '));

      expect(result.results.first.dublin, isTrue);
      expect(result.results.last.summary, isNull);
      expect(result.sources['irishexaminer'], 'error: HTTP 503');
      verify(() => client.getJson('/news', query: {'scope': 'dublin', 'q': 'luas', 'limit': 100})).called(1);
    });

    test('maps API errors to AppException', () {
      when(
        () => client.getJson(any(), query: any(named: 'query')),
      ).thenThrow(const ApiException(ApiErrorType.upstream, detail: 'No news feed could be read'));

      expect(
        NewsRepository(client: client).latest(const NewsQuery()),
        throwsA(
          isA<AppException>()
              .having((e) => e.failure, 'failure', AppFailure.upstream)
              .having((e) => e.detail, 'detail', 'No news feed could be read'),
        ),
      );
    });
  });

  group('PlacesRepository', () {
    test('sends region and category, parses places', () async {
      when(() => client.getJson('/places', query: any(named: 'query'))).thenAnswer((_) async => placesJson);

      final result = await PlacesRepository(
        client: client,
      ).top(const PlacesQuery(region: PlaceRegion.ireland, category: PlaceCategory.nature));

      expect(result.results.first.distanceKm, 0.7);
      expect(result.results.first.wikipediaUrl, 'https://en.wikipedia.org/wiki/Dublin_Castle');
      expect(result.results.last.mapsUrl, isNull);
      expect(PlaceCategory.fromWire(result.results.last.category), PlaceCategory.museum);
      verify(
        () => client.getJson('/places', query: {'region': 'ireland', 'category': 'nature', 'limit': 100}),
      ).called(1);
    });

    test('malformed payload becomes an unknown failure', () {
      when(() => client.getJson(any(), query: any(named: 'query'))).thenAnswer((_) async => {'total': 'two'});
      expect(
        PlacesRepository(client: client).top(const PlacesQuery()),
        throwsA(isA<AppException>().having((e) => e.failure, 'failure', AppFailure.unknown)),
      );
    });
  });
}
