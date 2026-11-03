import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/rentals/data/rental_filters.dart';
import 'package:top_dub/features/rentals/data/rentals_repository.dart';
import 'package:top_dub/features/rentals/presentation/bloc/rentals_search_bloc.dart';

import '../../../../helpers/fixtures.dart';

class _MockRentalsRepository extends Mock implements RentalsRepository {}

void main() {
  late RentalsRepository repository;
  const filters = RentalFilters(maxPrice: 2500);

  setUpAll(() => registerFallbackValue(const RentalFilters()));
  setUp(() => repository = _MockRentalsRepository());

  RentalsSearchBloc build() => RentalsSearchBloc(repository: repository);

  test('initial state', () => expect(build().state, const RentalsSearchState()));

  blocTest<RentalsSearchBloc, RentalsSearchState>(
    'emits [loading, success] on submit',
    setUp: () => when(() => repository.search(filters)).thenAnswer((_) async => rentalResult),
    build: build,
    act: (bloc) => bloc.add(const RentalsSearchEvent.submitted(filters)),
    expect: () => [
      const RentalsSearchState(status: SearchStatus.loading, filters: filters),
      RentalsSearchState(status: SearchStatus.success, filters: filters, result: rentalResult),
    ],
  );

  blocTest<RentalsSearchBloc, RentalsSearchState>(
    'emits failure with the backend detail and reports the error',
    setUp: () => when(() => repository.search(any()))
        .thenThrow(const AppException(AppFailure.upstream, detail: 'MyHome changed')),
    build: build,
    act: (bloc) => bloc.add(const RentalsSearchEvent.submitted(filters)),
    expect: () => const [
      RentalsSearchState(status: SearchStatus.loading, filters: filters),
      RentalsSearchState(
        status: SearchStatus.failure,
        filters: filters,
        failure: AppFailure.upstream,
        failureDetail: 'MyHome changed',
      ),
    ],
    errors: () => [isA<AppException>()],
  );

  blocTest<RentalsSearchBloc, RentalsSearchState>(
    'keeps the previous ranking visible when a new search fails',
    setUp: () => when(() => repository.search(any())).thenThrow(const AppException(AppFailure.network)),
    build: build,
    seed: () => RentalsSearchState(status: SearchStatus.success, result: rentalResult),
    act: (bloc) => bloc.add(const RentalsSearchEvent.submitted(filters)),
    expect: () => [
      RentalsSearchState(status: SearchStatus.loading, filters: filters, result: rentalResult),
      RentalsSearchState(
        status: SearchStatus.failure,
        filters: filters,
        result: rentalResult,
        failure: AppFailure.network,
      ),
    ],
    errors: () => [isA<AppException>()],
  );

  blocTest<RentalsSearchBloc, RentalsSearchState>(
    'retry re-runs the last filters',
    setUp: () => when(() => repository.search(filters)).thenAnswer((_) async => rentalResult),
    build: build,
    seed: () => const RentalsSearchState(status: SearchStatus.failure, filters: filters, failure: AppFailure.network),
    act: (bloc) => bloc.add(const RentalsSearchEvent.retried()),
    expect: () => [
      const RentalsSearchState(status: SearchStatus.loading, filters: filters),
      RentalsSearchState(status: SearchStatus.success, filters: filters, result: rentalResult),
    ],
    verify: (_) => verify(() => repository.search(filters)).called(1),
  );

  blocTest<RentalsSearchBloc, RentalsSearchState>(
    'a newer search replaces one in flight (restartable)',
    setUp: () {
      when(() => repository.search(const RentalFilters(maxPrice: 1))).thenAnswer(
        (_) => Future.delayed(const Duration(milliseconds: 50), () => rentalResult.copyWith(totalScraped: 1)),
      );
      when(() => repository.search(filters)).thenAnswer((_) async => rentalResult);
    },
    build: build,
    act: (bloc) => bloc
      ..add(const RentalsSearchEvent.submitted(RentalFilters(maxPrice: 1)))
      ..add(const RentalsSearchEvent.submitted(filters)),
    wait: const Duration(milliseconds: 100),
    expect: () => [
      const RentalsSearchState(status: SearchStatus.loading, filters: RentalFilters(maxPrice: 1)),
      const RentalsSearchState(status: SearchStatus.loading, filters: filters),
      RentalsSearchState(status: SearchStatus.success, filters: filters, result: rentalResult),
    ],
  );
}
