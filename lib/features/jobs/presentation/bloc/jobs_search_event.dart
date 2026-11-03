part of 'jobs_search_bloc.dart';

@freezed
sealed class JobsSearchEvent with _$JobsSearchEvent {
  const factory JobsSearchEvent.submitted(JobFilters filters) = JobsSearchSubmitted;
  const factory JobsSearchEvent.retried() = JobsSearchRetried;
}
