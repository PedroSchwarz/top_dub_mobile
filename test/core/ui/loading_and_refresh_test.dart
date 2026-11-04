import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:top_dub/app/di/locator.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/jobs/data/job_filters.dart';
import 'package:top_dub/features/jobs/presentation/bloc/jobs_search_bloc.dart';
import 'package:top_dub/features/jobs/presentation/view/jobs_page.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_results.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_tile_skeleton.dart';
import 'package:top_dub/features/news/presentation/widgets/article_card_skeleton.dart';
import 'package:top_dub/features/news/presentation/widgets/news_results.dart';
import 'package:top_dub/features/places/presentation/widgets/place_card_skeleton.dart';
import 'package:top_dub/features/places/presentation/widgets/places_results.dart';
import 'package:top_dub/features/rentals/presentation/bloc/rentals_search_bloc.dart';
import 'package:top_dub/features/rentals/presentation/view/rentals_page.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_card_skeleton.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_results.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/pump_app.dart';

class _MockRentalsBloc extends MockBloc<RentalsSearchEvent, RentalsSearchState> implements RentalsSearchBloc {}

class _MockJobsBloc extends MockBloc<JobsSearchEvent, JobsSearchState> implements JobsSearchBloc {}

void main() {
  group('first load shows skeleton cards under the loading message', () {
    final cases = <String, (Widget, Type, String)>{
      'rentals': (
        RentalResults(
          status: SearchStatus.loading,
          result: null,
          failure: null,
          failureDetail: null,
          onRetry: () {},
          onOpen: (_) {},
        ),
        RentalCardSkeleton,
        'Ranking rentals…',
      ),
      'jobs': (
        JobResults(
          status: SearchStatus.loading,
          result: null,
          failure: null,
          failureDetail: null,
          onRetry: () {},
          onOpenUrl: (_) {},
          onOpenJob: (_) {},
        ),
        JobTileSkeleton,
        'Searching job boards…',
      ),
      'news': (
        NewsResults(
          status: SearchStatus.loading,
          result: null,
          failure: null,
          failureDetail: null,
          onRetry: () {},
          onRefresh: () async {},
          onOpenUrl: (_) {},
        ),
        ArticleCardSkeleton,
        'Loading the latest headlines…',
      ),
      'places': (
        PlacesResults(
          status: SearchStatus.loading,
          result: null,
          failure: null,
          failureDetail: null,
          onRetry: () {},
          onOpenUrl: (_) {},
        ),
        PlaceCardSkeleton,
        'Finding the best places…',
      ),
    };
    for (final MapEntry(key: name, value: (widget, skeleton, message)) in cases.entries) {
      testWidgets(name, (tester) async {
        await tester.pumpApp(Scaffold(body: widget));
        expect(find.byType(skeleton), findsWidgets);
        expect(find.byType(Shimmer), findsWidgets);
        expect(find.text(message), findsOneWidget);
      });
    }

    testWidgets('skeletons fit 2x text on a narrow phone', (tester) async {
      await tester.pumpApp(
        Scaffold(
          body: RentalResults(
            status: SearchStatus.loading,
            result: null,
            failure: null,
            failureDetail: null,
            onRetry: () {},
            onOpen: (_) {},
          ),
        ),
        size: const Size(320, 900),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('shimmer holds still when the user asks for reduced motion', (tester) async {
    await tester.pumpApp(
      const MediaQuery(
        data: MediaQueryData(disableAnimations: true),
        child: Shimmer(child: SkeletonBox(width: 100, height: 20)),
      ),
    );
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('an error with nothing loaded can still be pulled to refresh', (tester) async {
    var refreshes = 0;
    await tester.pumpApp(
      Scaffold(
        body: RentalResults(
          status: SearchStatus.failure,
          result: null,
          failure: AppFailure.network,
          failureDetail: null,
          onRetry: () {},
          onOpen: (_) {},
          onRefresh: () async => refreshes++,
        ),
      ),
    );
    await tester.fling(find.byType(SingleChildScrollView), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    expect(refreshes, 1);
  });

  group('pages', () {
    setUpAll(() {
      registerFallbackValue(const RentalsSearchEvent.retried());
      registerFallbackValue(const JobsSearchEvent.retried());
    });

    tearDown(locator.reset);

    testWidgets('rentals: pull to refresh re-runs the current search', (tester) async {
      final bloc = _MockRentalsBloc();
      locator.registerFactory<RentalsSearchBloc>(() => bloc);
      final loaded = RentalsSearchState(status: SearchStatus.success, result: rentalResult);
      whenListen(bloc, Stream.fromIterable([loaded]), initialState: loaded);
      await tester.pumpApp(const RentalsPage());
      await tester.fling(find.text('Top 2 of 40 listings scraped'), const Offset(0, 400), 1000);
      await tester.pumpAndSettle();
      verify(() => bloc.add(const RentalsSearchEvent.retried())).called(1);
    });

    testWidgets('jobs: a ?q= link runs that search, and a repeat link runs it again', (tester) async {
      final bloc = _MockJobsBloc();
      locator.registerFactory<JobsSearchBloc>(() => bloc);
      when(() => bloc.state).thenReturn(const JobsSearchState());
      await tester.pumpApp(const JobsPage(initialQuery: 'flutter', requestId: '1'));
      verify(() => bloc.add(const JobsSearchEvent.submitted(JobFilters(query: 'flutter')))).called(1);

      await tester.pumpApp(const JobsPage(initialQuery: 'flutter', requestId: '2'));
      verify(() => bloc.add(const JobsSearchEvent.submitted(JobFilters(query: 'flutter')))).called(1);
    });
  });
}
