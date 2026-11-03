import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/places/data/places_repository.dart';
import 'package:top_dub/features/places/presentation/bloc/places_bloc.dart';

import '../../../../helpers/fixtures.dart';

class _MockPlacesRepository extends Mock implements PlacesRepository {}

void main() {
  late PlacesRepository repository;
  const nature = PlacesQuery(region: PlaceRegion.ireland, category: PlaceCategory.nature);

  setUpAll(() => registerFallbackValue(const PlacesQuery()));
  setUp(() => repository = _MockPlacesRepository());

  PlacesBloc build() => PlacesBloc(repository: repository);

  blocTest<PlacesBloc, PlacesState>(
    'emits [loading, success]',
    setUp: () => when(() => repository.top(nature)).thenAnswer((_) async => placesResult),
    build: build,
    act: (bloc) => bloc.add(const PlacesEvent.requested(nature)),
    expect: () => [
      const PlacesState(status: SearchStatus.loading, query: nature),
      PlacesState(status: SearchStatus.success, query: nature, result: placesResult),
    ],
  );

  blocTest<PlacesBloc, PlacesState>(
    'a newer request replaces the one in flight',
    setUp: () {
      final slow = Completer<PlacesResult>();
      when(() => repository.top(const PlacesQuery())).thenAnswer((_) => slow.future);
      when(() => repository.top(nature)).thenAnswer((_) async => placesResult);
    },
    build: build,
    act: (bloc) => bloc
      ..add(const PlacesEvent.requested(PlacesQuery()))
      ..add(const PlacesEvent.requested(nature)),
    expect: () => [
      const PlacesState(status: SearchStatus.loading),
      const PlacesState(status: SearchStatus.loading, query: nature),
      PlacesState(status: SearchStatus.success, query: nature, result: placesResult),
    ],
  );

  blocTest<PlacesBloc, PlacesState>(
    'retry after a failure reloads the same query',
    setUp: () => when(() => repository.top(nature)).thenAnswer((_) async => placesResult),
    build: build,
    seed: () => const PlacesState(status: SearchStatus.failure, query: nature, failure: AppFailure.network),
    act: (bloc) => bloc.add(const PlacesEvent.retried()),
    expect: () => [
      const PlacesState(status: SearchStatus.loading, query: nature),
      PlacesState(status: SearchStatus.success, query: nature, result: placesResult),
    ],
  );
}
