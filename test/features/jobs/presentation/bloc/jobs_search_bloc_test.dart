import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/jobs/data/job_filters.dart';
import 'package:top_dub/features/jobs/data/jobs_repository.dart';
import 'package:top_dub/features/jobs/presentation/bloc/jobs_search_bloc.dart';

import '../../../../helpers/fixtures.dart';

class _MockJobsRepository extends Mock implements JobsRepository {}

void main() {
  late JobsRepository repository;
  const filters = JobFilters(query: 'python');

  setUpAll(() => registerFallbackValue(const JobFilters()));
  setUp(() => repository = _MockJobsRepository());

  JobsSearchBloc build() => JobsSearchBloc(repository: repository);

  blocTest<JobsSearchBloc, JobsSearchState>(
    'emits [loading, success]',
    setUp: () => when(() => repository.search(filters)).thenAnswer((_) async => jobResult),
    build: build,
    act: (bloc) => bloc.add(const JobsSearchEvent.submitted(filters)),
    expect: () => [
      const JobsSearchState(status: SearchStatus.loading, filters: filters),
      JobsSearchState(status: SearchStatus.success, filters: filters, result: jobResult),
    ],
  );

  blocTest<JobsSearchBloc, JobsSearchState>(
    'ignores a search without keywords',
    build: build,
    act: (bloc) => bloc.add(const JobsSearchEvent.submitted(JobFilters())),
    expect: () => const <JobsSearchState>[],
    verify: (_) => verifyNever(() => repository.search(any())),
  );

  blocTest<JobsSearchBloc, JobsSearchState>(
    'emits failure',
    setUp: () => when(() => repository.search(any())).thenThrow(const AppException(AppFailure.timeout)),
    build: build,
    act: (bloc) => bloc.add(const JobsSearchEvent.submitted(filters)),
    expect: () => const [
      JobsSearchState(status: SearchStatus.loading, filters: filters),
      JobsSearchState(status: SearchStatus.failure, filters: filters, failure: AppFailure.timeout),
    ],
    errors: () => [isA<AppException>()],
  );
}
