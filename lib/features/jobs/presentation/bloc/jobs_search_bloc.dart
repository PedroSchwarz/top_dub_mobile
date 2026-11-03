import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/jobs/data/job_filters.dart';
import 'package:top_dub/features/jobs/data/job_models.dart';
import 'package:top_dub/features/jobs/data/jobs_repository.dart';

part 'jobs_search_bloc.freezed.dart';
part 'jobs_search_event.dart';
part 'jobs_search_state.dart';

class JobsSearchBloc extends Bloc<JobsSearchEvent, JobsSearchState> {
  JobsSearchBloc({required JobsRepository repository})
    : _repository = repository,
      super(const JobsSearchState()) {
    on<JobsSearchSubmitted>(_onSubmitted, transformer: restartable());
    on<JobsSearchRetried>(_onRetried, transformer: droppable());
  }

  final JobsRepository _repository;

  Future<void> _onSubmitted(JobsSearchSubmitted event, Emitter<JobsSearchState> emit) =>
      _search(event.filters, emit);

  Future<void> _onRetried(JobsSearchRetried event, Emitter<JobsSearchState> emit) => _search(state.filters, emit);

  Future<void> _search(JobFilters filters, Emitter<JobsSearchState> emit) async {
    if (!filters.isValid) return; // the form blocks this; guard anyway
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
