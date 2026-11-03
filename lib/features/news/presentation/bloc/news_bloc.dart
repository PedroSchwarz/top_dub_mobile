import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/features/news/data/news_repository.dart';

part 'news_bloc.freezed.dart';
part 'news_event.dart';
part 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  NewsBloc({required NewsRepository repository}) : _repository = repository, super(const NewsState()) {
    // A new scope or filter replaces the request in flight; refreshes while loading are ignored.
    on<NewsRequested>((event, emit) => _load(event.query, emit), transformer: restartable());
    on<NewsRefreshed>((_, emit) => _load(state.query, emit), transformer: droppable());
  }

  final NewsRepository _repository;

  Future<void> _load(NewsQuery query, Emitter<NewsState> emit) async {
    emit(state.copyWith(status: SearchStatus.loading, query: query, failure: null, failureDetail: null));
    try {
      final result = await _repository.latest(query);
      emit(state.copyWith(status: SearchStatus.success, result: result));
    } on AppException catch (e, st) {
      addError(e, st);
      emit(state.copyWith(status: SearchStatus.failure, failure: e.failure, failureDetail: e.detail));
    }
  }
}
