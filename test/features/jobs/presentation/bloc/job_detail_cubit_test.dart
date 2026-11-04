import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/features/jobs/data/jobs_repository.dart';
import 'package:top_dub/features/jobs/presentation/bloc/job_detail_cubit.dart';

import '../../../../helpers/fixtures.dart';

class _MockJobsRepository extends Mock implements JobsRepository {}

void main() {
  late JobsRepository repository;
  final job = jobResult.results.single;

  setUp(() {
    repository = _MockJobsRepository();
    when(() => repository.cachedJob(any())).thenReturn(null);
  });

  blocTest<JobDetailCubit, JobDetailState>(
    'starts from the cached search result, then loads the details',
    setUp: () {
      when(() => repository.cachedJob('li-1')).thenReturn(job);
      when(() => repository.detail('li-1')).thenAnswer((_) async => jobDetail);
    },
    build: () => JobDetailCubit(repository: repository, id: 'li-1'),
    act: (cubit) => cubit.load(),
    expect: () => [
      JobDetailState(id: 'li-1', job: job, status: SearchStatus.loading),
      JobDetailState(id: 'li-1', job: job, status: SearchStatus.success, detail: jobDetail),
    ],
  );

  blocTest<JobDetailCubit, JobDetailState>(
    'reports a failure and keeps a LinkedIn URL to fall back on (deep link)',
    setUp: () => when(
      () => repository.detail(any()),
    ).thenThrow(const AppException(AppFailure.upstream, detail: 'LinkedIn rate-limited the request')),
    build: () => JobDetailCubit(repository: repository, id: 'linkedin:42'),
    act: (cubit) => cubit.load(),
    expect: () => const [
      JobDetailState(id: 'linkedin:42', status: SearchStatus.loading),
      JobDetailState(
        id: 'linkedin:42',
        status: SearchStatus.failure,
        failure: AppFailure.upstream,
        failureDetail: 'LinkedIn rate-limited the request',
      ),
    ],
    verify: (cubit) => expect(cubit.state.url, 'https://www.linkedin.com/jobs/view/42'),
  );
}
