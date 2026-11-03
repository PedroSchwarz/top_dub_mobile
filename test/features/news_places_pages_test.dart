import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:top_dub/app/di/locator.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/features/news/presentation/bloc/news_bloc.dart';
import 'package:top_dub/features/news/presentation/view/news_page.dart';
import 'package:top_dub/features/news/presentation/widgets/article_card.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/places/presentation/bloc/places_bloc.dart';
import 'package:top_dub/features/places/presentation/view/places_page.dart';
import 'package:top_dub/features/places/presentation/widgets/place_card.dart';

import '../helpers/fixtures.dart';
import '../helpers/pump_app.dart';

class _MockNewsBloc extends MockBloc<NewsEvent, NewsState> implements NewsBloc {}

class _MockPlacesBloc extends MockBloc<PlacesEvent, PlacesState> implements PlacesBloc {}

void main() {
  late NewsBloc news;
  late PlacesBloc places;

  setUpAll(() {
    registerFallbackValue(const NewsEvent.refreshed());
    registerFallbackValue(const PlacesEvent.retried());
  });

  setUp(() {
    news = _MockNewsBloc();
    places = _MockPlacesBloc();
    locator
      ..registerFactory<NewsBloc>(() => news)
      ..registerFactory<PlacesBloc>(() => places);
  });

  tearDown(locator.reset);

  group('NewsPage', () {
    testWidgets('loads Irish news on open and shows progress', (tester) async {
      when(() => news.state).thenReturn(const NewsState(status: SearchStatus.loading));
      await tester.pumpApp(const NewsPage());
      verify(() => news.add(const NewsEvent.requested(NewsQuery()))).called(1);
      expect(find.text('Loading the latest headlines…'), findsOneWidget);
    });

    testWidgets('scope change keeps the current filter text', (tester) async {
      const current = NewsQuery(text: 'luas');
      when(() => news.state).thenReturn(NewsState(status: SearchStatus.success, query: current, result: newsResult));
      await tester.pumpApp(const NewsPage());
      await tester.tap(find.text('Dublin').first);
      verify(() => news.add(const NewsEvent.requested(NewsQuery(scope: NewsScope.dublin, text: 'luas')))).called(1);
    });

    testWidgets('wide window lays stories out in columns; refresh button reloads', (tester) async {
      when(() => news.state).thenReturn(NewsState(status: SearchStatus.success, result: newsResult));
      await tester.pumpApp(const NewsPage(), size: const Size(1100, 900));
      final cards = find.byType(ArticleCard);
      expect(cards, findsNWidgets(2));
      expect(tester.getTopLeft(cards.at(0)).dy, tester.getTopLeft(cards.at(1)).dy); // same row

      await tester.tap(find.byTooltip('Refresh'));
      verify(() => news.add(const NewsEvent.refreshed())).called(1);
    });

    testWidgets('failure without stories offers a retry', (tester) async {
      when(() => news.state).thenReturn(const NewsState(status: SearchStatus.failure, failure: AppFailure.network));
      await tester.pumpApp(const NewsPage());
      await tester.tap(find.text('Try again'));
      verify(() => news.add(const NewsEvent.refreshed())).called(1);
    });
  });

  group('PlacesPage', () {
    testWidgets('loads Dublin places on open', (tester) async {
      when(() => places.state).thenReturn(const PlacesState(status: SearchStatus.loading));
      await tester.pumpApp(const PlacesPage());
      verify(() => places.add(const PlacesEvent.requested(PlacesQuery()))).called(1);
      expect(find.text('Finding the best places…'), findsOneWidget);
    });

    testWidgets('category chips request that category, keeping the region', (tester) async {
      const current = PlacesQuery(region: PlaceRegion.ireland);
      when(
        () => places.state,
      ).thenReturn(PlacesState(status: SearchStatus.success, query: current, result: placesResult));
      await tester.pumpApp(const PlacesPage(), size: const Size(1100, 900));
      expect(find.byType(PlaceCard), findsNWidgets(2));

      await tester.tap(find.widgetWithText(ChoiceChip, 'Museums'));
      verify(
        () => places.add(
          const PlacesEvent.requested(PlacesQuery(region: PlaceRegion.ireland, category: PlaceCategory.museum)),
        ),
      ).called(1);
    });

    testWidgets('narrow window at 2x text has no overflow', (tester) async {
      when(() => places.state).thenReturn(PlacesState(status: SearchStatus.success, result: placesResult));
      await tester.pumpApp(const PlacesPage(), size: const Size(360, 800), textScale: 2);
      expect(tester.takeException(), isNull);
    });
  });
}
