import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:top_dub/app/di/locator.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/home/presentation/bloc/home_cubit.dart';
import 'package:top_dub/features/home/presentation/view/home_page.dart';
import 'package:top_dub/features/home/presentation/widgets/job_search_card.dart';
import 'package:top_dub/features/news/presentation/widgets/article_row.dart';
import 'package:top_dub/features/places/presentation/widgets/place_compact_card.dart';
import 'package:top_dub/features/rentals/presentation/widgets/rental_compact_card.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_app.dart';

class _MockHomeCubit extends MockCubit<HomeState> implements HomeCubit {}

void main() {
  late HomeCubit cubit;
  final morning = DateTime(2026, 11, 3, 9);

  setUpAll(() => registerFallbackValue(HomeSection.rentals));

  setUp(() {
    cubit = _MockHomeCubit();
    locator.registerFactory<HomeCubit>(() => cubit);
  });

  tearDown(locator.reset);

  final loaded = HomeState(
    rentals: SectionState(status: SearchStatus.success, items: rentalResult.results),
    news: SectionState(status: SearchStatus.success, items: newsResult.results),
    places: SectionState(status: SearchStatus.success, items: placesResult.results),
  );

  testWidgets('loads on open and shows shimmer skeletons, announced by name', (tester) async {
    final handle = tester.ensureSemantics();
    when(() => cubit.state).thenReturn(const HomeState());
    await tester.pumpApp(HomePage(now: morning));
    verify(() => cubit.load()).called(1);
    expect(find.text('Good morning'), findsOneWidget);
    expect(find.byType(Shimmer), findsWidgets);
    expect(find.bySemanticsLabel('Ranking rentals…'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('shows a preview of every feature with See all links', (tester) async {
    when(() => cubit.state).thenReturn(loaded);
    await tester.pumpApp(HomePage(now: morning), size: const Size(400, 2400));
    expect(find.byType(RentalCompactCard), findsNWidgets(rentalResult.results.length));
    expect(find.byType(ArticleRow), findsNWidgets(newsResult.results.length));
    expect(find.byType(PlaceCompactCard), findsWidgets);
    expect(find.byType(JobSearchCard), findsOneWidget);
    expect(find.text('See all'), findsNWidgets(3));
    expect(find.bySemanticsLabel('See all Top rentals'), findsOneWidget);
    expect(find.byType(Shimmer), findsNothing);
  });

  testWidgets('a failed section explains itself and retries only that section', (tester) async {
    when(() => cubit.state).thenReturn(
      loaded.copyWith(news: const SectionState(status: SearchStatus.failure, failure: AppFailure.network)),
    );
    await tester.pumpApp(HomePage(now: morning), size: const Size(400, 2400));
    expect(find.text("Couldn't load this section."), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Try again'));
    verify(() => cubit.reload(HomeSection.news)).called(1);
  });

  testWidgets('pull to refresh reloads every section', (tester) async {
    whenListen(cubit, Stream.fromIterable([loaded]), initialState: loaded);
    await tester.pumpApp(HomePage(now: morning));
    clearInteractions(cubit);
    await tester.fling(find.text('Good morning'), const Offset(0, 400), 1000);
    await tester.pumpAndSettle();
    verify(() => cubit.load()).called(1);
  });

  testWidgets('job search hands the keywords on, and needs some first', (tester) async {
    final searches = <String>[];
    await tester.pumpApp(Scaffold(body: JobSearchCard(onSearch: searches.add)));
    expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed, isNull);
    await tester.enterText(find.byType(TextField), '  flutter  ');
    await tester.pump();
    await tester.tap(find.byType(FilledButton));
    expect(searches, ['flutter']);
  });

  for (final mode in [ThemeMode.light, ThemeMode.dark]) {
    testWidgets('meets tap target, label and contrast guidelines (${mode.name})', (tester) async {
      final handle = tester.ensureSemantics();
      when(() => cubit.state).thenReturn(loaded);
      await tester.pumpApp(HomePage(now: morning), size: const Size(1000, 2400), themeMode: mode);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
    });
  }

  for (final state in [const HomeState(), loaded]) {
    testWidgets('fits a narrow phone at 2x text (${state.isLoading ? 'loading' : 'loaded'})', (tester) async {
      when(() => cubit.state).thenReturn(state);
      await tester.pumpApp(HomePage(now: morning), size: const Size(320, 900), textScale: 2);
      expect(tester.takeException(), isNull);
    });
  }
}
