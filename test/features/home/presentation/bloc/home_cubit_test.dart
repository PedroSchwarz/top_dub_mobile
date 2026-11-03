import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/home/presentation/bloc/home_cubit.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/features/news/data/news_repository.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/places/data/places_repository.dart';
import 'package:top_dub/features/rentals/data/rental_filters.dart';
import 'package:top_dub/features/rentals/data/rentals_repository.dart';

import '../../../../helpers/fixtures.dart';

class _MockRentals extends Mock implements RentalsRepository {}

class _MockNews extends Mock implements NewsRepository {}

class _MockPlaces extends Mock implements PlacesRepository {}

void main() {
  late RentalsRepository rentals;
  late NewsRepository news;
  late PlacesRepository places;

  setUpAll(() {
    registerFallbackValue(const RentalFilters());
    registerFallbackValue(const NewsQuery());
    registerFallbackValue(const PlacesQuery());
  });

  setUp(() {
    rentals = _MockRentals();
    news = _MockNews();
    places = _MockPlaces();
    when(() => rentals.search(any())).thenAnswer((_) async => rentalResult);
    when(() => news.latest(any())).thenAnswer((_) async => newsResult);
    when(() => places.top(any())).thenAnswer((_) async => placesResult);
  });

  HomeCubit build() => HomeCubit(rentals: rentals, news: news, places: places);

  blocTest<HomeCubit, HomeState>(
    'load fills every section, using one page of rentals and Dublin news',
    build: build,
    act: (c) => c.load(),
    verify: (c) {
      expect(c.state.isLoading, isFalse);
      expect(c.state.rentals.items, rentalResult.results);
      expect(c.state.news.items, newsResult.results.take(HomeCubit.headlineCount));
      expect(c.state.places.items, placesResult.results);
      verify(() => rentals.search(HomeCubit.previewFilters)).called(1);
      verify(() => news.latest(const NewsQuery(scope: NewsScope.dublin))).called(1);
    },
  );

  blocTest<HomeCubit, HomeState>(
    'a failing section does not hold back the others',
    setUp: () => when(() => news.latest(any())).thenThrow(const AppException(AppFailure.network)),
    build: build,
    act: (c) => c.load(),
    errors: () => [isA<AppException>()],
    verify: (c) {
      expect(c.state.news.status, SearchStatus.failure);
      expect(c.state.news.failure, AppFailure.network);
      expect(c.state.rentals.status, SearchStatus.success);
      expect(c.state.places.status, SearchStatus.success);
    },
  );

  blocTest<HomeCubit, HomeState>(
    'reloading a section keeps its items on screen until the new ones arrive',
    build: build,
    seed: () => HomeState(places: SectionState(status: SearchStatus.success, items: placesResult.results)),
    act: (c) => c.reload(HomeSection.places),
    expect: () => [
      HomeState(places: SectionState(status: SearchStatus.loading, items: placesResult.results)),
      HomeState(places: SectionState(status: SearchStatus.success, items: placesResult.results)),
    ],
  );
}
