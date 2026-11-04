part of 'job_detail_cubit.dart';

@freezed
abstract class JobDetailState with _$JobDetailState {
  const JobDetailState._();

  const factory JobDetailState({
    required String id,
    @Default(SearchStatus.initial) SearchStatus status,

    /// The search result this page was opened from, when it is still in memory.
    Job? job,
    JobDetail? detail,
    AppFailure? failure,
    String? failureDetail,
  }) = _JobDetailState;

  String? get title => detail?.title ?? job?.title;

  /// Where "Open on LinkedIn" goes, even before (or without) the details.
  String get url {
    final known = detail?.url ?? job?.url;
    if (known != null) return known;
    final postingId = id.split(':').last;
    return 'https://www.linkedin.com/jobs/view/$postingId';
  }
}
