part of 'jobs_search_bloc.dart';

@freezed
abstract class JobsSearchState with _$JobsSearchState {
  const JobsSearchState._();

  const factory JobsSearchState({
    @Default(SearchStatus.initial) SearchStatus status,
    @Default(JobFilters()) JobFilters filters,
    JobSearchResult? result,
    AppFailure? failure,
    String? failureDetail,
  }) = _JobsSearchState;

  bool get isLoading => status == SearchStatus.loading;
}
