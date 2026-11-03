import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:top_dub/app/di/locator.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/rentals/data/rental_filters.dart';
import 'package:top_dub/features/rentals/presentation/bloc/rentals_search_bloc.dart';
import 'package:top_dub/features/rentals/presentation/view/rentals_page.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_card.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_filters_panel.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_app.dart';

class _MockRentalsSearchBloc extends MockBloc<RentalsSearchEvent, RentalsSearchState> implements RentalsSearchBloc {}

void main() {
  late RentalsSearchBloc bloc;

  setUpAll(() => registerFallbackValue(const RentalsSearchEvent.retried()));

  setUp(() {
    bloc = _MockRentalsSearchBloc();
    locator.registerFactory<RentalsSearchBloc>(() => bloc);
  });

  tearDown(locator.reset);

  testWidgets('searches with default filters on open', (tester) async {
    when(() => bloc.state).thenReturn(const RentalsSearchState(status: SearchStatus.loading));
    await tester.pumpApp(const RentalsPage());
    verify(() => bloc.add(const RentalsSearchEvent.submitted(RentalFilters()))).called(1);
    expect(find.text('Ranking rentals…'), findsOneWidget);
  });

  testWidgets('narrow window: filters live in a sheet behind a labelled button', (tester) async {
    when(() => bloc.state).thenReturn(RentalsSearchState(status: SearchStatus.success, result: rentalResult));
    await tester.pumpApp(const RentalsPage(), size: const Size(400, 900));

    expect(find.byType(RentalFiltersPanel), findsNothing);
    expect(find.byType(RentalCard), findsWidgets);
    await tester.tap(find.byTooltip('Filters'));
    await tester.pumpAndSettle();
    expect(find.byType(RentalFiltersPanel), findsOneWidget);
  });

  testWidgets('wide window: filters sit beside results in several columns', (tester) async {
    when(() => bloc.state).thenReturn(RentalsSearchState(status: SearchStatus.success, result: rentalResult));
    await tester.pumpApp(const RentalsPage(), size: const Size(1400, 900));

    expect(find.byType(RentalFiltersPanel), findsOneWidget);
    expect(find.byTooltip('Filters'), findsNothing);
    final first = tester.getTopLeft(find.byType(RentalCard).first);
    final second = tester.getTopLeft(find.byType(RentalCard).last);
    expect(second.dy, first.dy, reason: 'two cards share a row');
  });

  testWidgets('shows the backend error with retry when nothing loaded yet', (tester) async {
    when(() => bloc.state).thenReturn(const RentalsSearchState(
      status: SearchStatus.failure,
      failure: AppFailure.network,
    ));
    await tester.pumpApp(const RentalsPage());
    expect(find.text("Can't reach the top_dub backend. Is it running?"), findsOneWidget);
    await tester.tap(find.text('Try again'));
    verify(() => bloc.add(const RentalsSearchEvent.retried())).called(1);
  });
}
