import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/jobs/data/job_models.dart';
import 'package:top_dub/features/jobs/data/jobs_repository.dart';

part 'job_detail_cubit.freezed.dart';
part 'job_detail_state.dart';

class JobDetailCubit extends Cubit<JobDetailState> {
  JobDetailCubit({required JobsRepository repository, required String id})
    : _repository = repository,
      super(JobDetailState(id: id, job: repository.cachedJob(id)));

  final JobsRepository _repository;

  /// Fetches the full posting. Safe to call again to retry.
  Future<void> load() async {
    emit(state.copyWith(status: SearchStatus.loading, failure: null, failureDetail: null));
    try {
      final detail = await _repository.detail(state.id);
      if (!isClosed) emit(state.copyWith(status: SearchStatus.success, detail: detail));
    } on AppException catch (e) {
      if (!isClosed) {
        emit(state.copyWith(status: SearchStatus.failure, failure: e.failure, failureDetail: e.detail));
      }
    }
  }
}
