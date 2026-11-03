import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/rentals/data/rental_filters.dart';
import 'package:top_dub/features/rentals/data/rental_models.dart';
import 'package:top_dub/features/rentals/data/rentals_repository.dart';

part 'rentals_search_bloc.freezed.dart';
part 'rentals_search_event.dart';
part 'rentals_search_state.dart';

class RentalsSearchBloc extends Bloc<RentalsSearchEvent, RentalsSearchState> {
  RentalsSearchBloc({required RentalsRepository repository})
    : _repository = repository,
      super(const RentalsSearchState()) {
    // A new search replaces the one in flight: only the latest filters matter.
    on<RentalsSearchSubmitted>(_onSubmitted, transformer: restartable());
    on<RentalsSearchRetried>(_onRetried, transformer: droppable());
  }

  final RentalsRepository _repository;

  Future<void> _onSubmitted(RentalsSearchSubmitted event, Emitter<RentalsSearchState> emit) =>
      _search(event.filters, emit);

  Future<void> _onRetried(RentalsSearchRetried event, Emitter<RentalsSearchState> emit) =>
      _search(state.filters, emit);

  Future<void> _search(RentalFilters filters, Emitter<RentalsSearchState> emit) async {
    // Keep the previous ranking on screen while the new one loads.
    emit(state.copyWith(status: SearchStatus.loading, filters: filters, failure: null, failureDetail: null));
    try {
      final result = await _repository.search(filters);
      emit(state.copyWith(status: SearchStatus.success, result: result));
    } on AppException catch (e, st) {
      addError(e, st);
      emit(state.copyWith(status: SearchStatus.failure, failure: e.failure, failureDetail: e.detail));
    }
  }
}
