import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/features/news/data/news_repository.dart';
import 'package:top_dub/features/news/presentation/bloc/news_bloc.dart';

import '../../../../helpers/fixtures.dart';

class _MockNewsRepository extends Mock implements NewsRepository {}

void main() {
  late NewsRepository repository;
  const dublin = NewsQuery(scope: NewsScope.dublin);

  setUpAll(() => registerFallbackValue(const NewsQuery()));
  setUp(() => repository = _MockNewsRepository());

  NewsBloc build() => NewsBloc(repository: repository);

  blocTest<NewsBloc, NewsState>(
    'emits [loading, success] for a request',
    setUp: () => when(() => repository.latest(dublin)).thenAnswer((_) async => newsResult),
    build: build,
    act: (bloc) => bloc.add(const NewsEvent.requested(dublin)),
    expect: () => [
      const NewsState(status: SearchStatus.loading, query: dublin),
      NewsState(status: SearchStatus.success, query: dublin, result: newsResult),
    ],
  );

  blocTest<NewsBloc, NewsState>(
    'refresh reloads the current query and keeps the old stories while loading',
    setUp: () => when(() => repository.latest(dublin)).thenAnswer((_) async => newsResult),
    build: build,
    seed: () => NewsState(status: SearchStatus.success, query: dublin, result: newsResult),
    act: (bloc) => bloc.add(const NewsEvent.refreshed()),
    expect: () => [
      NewsState(status: SearchStatus.loading, query: dublin, result: newsResult),
      NewsState(status: SearchStatus.success, query: dublin, result: newsResult),
    ],
    verify: (_) => verify(() => repository.latest(dublin)).called(1),
  );

  blocTest<NewsBloc, NewsState>(
    'emits failure with the backend detail',
    setUp: () => when(
      () => repository.latest(any()),
    ).thenThrow(const AppException(AppFailure.upstream, detail: 'No news feed could be read')),
    build: build,
    act: (bloc) => bloc.add(const NewsEvent.requested(NewsQuery())),
    expect: () => const [
      NewsState(status: SearchStatus.loading),
      NewsState(
        status: SearchStatus.failure,
        failure: AppFailure.upstream,
        failureDetail: 'No news feed could be read',
      ),
    ],
    errors: () => [isA<AppException>()],
  );
}
