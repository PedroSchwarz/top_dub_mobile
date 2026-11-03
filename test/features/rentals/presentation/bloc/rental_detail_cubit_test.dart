import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:top_dub/features/rentals/data/rentals_repository.dart';
import 'package:top_dub/features/rentals/presentation/bloc/rental_detail_cubit.dart';

import '../../../../helpers/fixtures.dart';

class _MockRentalsRepository extends Mock implements RentalsRepository {}

void main() {
  late RentalsRepository repository;
  setUp(() => repository = _MockRentalsRepository());

  blocTest<RentalDetailCubit, RentalDetailState>(
    'finds a listing from earlier searches',
    setUp: () => when(() => repository.cachedListing('4801234')).thenReturn(topListing),
    build: () => RentalDetailCubit(repository: repository),
    act: (cubit) => cubit.load('4801234'),
    expect: () => [RentalDetailState.found(topListing)],
  );

  blocTest<RentalDetailCubit, RentalDetailState>(
    'reports not found for an unseen id (deep link)',
    setUp: () => when(() => repository.cachedListing(any())).thenReturn(null),
    build: () => RentalDetailCubit(repository: repository),
    act: (cubit) => cubit.load('nope'),
    expect: () => const [RentalDetailState.notFound('nope')],
  );
}
