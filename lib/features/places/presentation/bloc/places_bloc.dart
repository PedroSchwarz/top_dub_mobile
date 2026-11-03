import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/places/data/place_models.dart';
import 'package:top_dub/features/places/data/places_repository.dart';

part 'places_bloc.freezed.dart';
part 'places_event.dart';
part 'places_state.dart';

class PlacesBloc extends Bloc<PlacesEvent, PlacesState> {
  PlacesBloc({required PlacesRepository repository}) : _repository = repository, super(const PlacesState()) {
    on<PlacesRequested>((event, emit) => _load(event.query, emit), transformer: restartable());
    on<PlacesRetried>((_, emit) => _load(state.query, emit), transformer: droppable());
  }

  final PlacesRepository _repository;

  Future<void> _load(PlacesQuery query, Emitter<PlacesState> emit) async {
    emit(state.copyWith(status: SearchStatus.loading, query: query, failure: null, failureDetail: null));
    try {
      final result = await _repository.top(query);
      emit(state.copyWith(status: SearchStatus.success, result: result));
    } on AppException catch (e, st) {
      addError(e, st);
      emit(state.copyWith(status: SearchStatus.failure, failure: e.failure, failureDetail: e.detail));
    }
  }
}
