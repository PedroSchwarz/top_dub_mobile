import 'package:flutter_test/flutter_test.dart';
import 'package:top_dub/features/jobs/data/job_filters.dart';

void main() {
  test('toQuery uses backend enum values', () {
    const filters = JobFilters(
      query: '  python  ',
      workplace: {Workplace.remote, Workplace.hybrid},
      postedWithin: PostedWithin.week,
      experience: {Experience.midSenior},
      jobType: {JobType.fullTime},
      exclude: 'principal',
    );
    expect(filters.toQuery(), containsPair('q', 'python'));
    expect(filters.toQuery()['workplace'], ['remote', 'hybrid']);
    expect(filters.toQuery()['posted_within'], 'week');
    expect(filters.toQuery()['experience'], ['mid_senior']);
    expect(filters.toQuery()['job_type'], ['full_time']);
  });

  test('requires keywords', () {
    expect(const JobFilters().isValid, isFalse);
    expect(const JobFilters(query: ' ').isValid, isFalse);
    expect(const JobFilters(query: 'flutter').isValid, isTrue);
  });
}
