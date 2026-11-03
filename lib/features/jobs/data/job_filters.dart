import 'package:freezed_annotation/freezed_annotation.dart';

part 'job_filters.freezed.dart';

enum Workplace { onsite, remote, hybrid }

enum PostedWithin { day, week, month }

enum Experience {
  internship('internship'),
  entry('entry'),
  associate('associate'),
  midSenior('mid_senior'),
  director('director'),
  executive('executive');

  const Experience(this.wire);
  final String wire;
}

enum JobType {
  fullTime('full_time'),
  partTime('part_time'),
  contract('contract'),
  temporary('temporary'),
  internship('internship');

  const JobType(this.wire);
  final String wire;
}

@freezed
abstract class JobFilters with _$JobFilters {
  const JobFilters._();

  const factory JobFilters({
    @Default('') String query,
    @Default('Dublin') String location,
    @Default(<Workplace>{}) Set<Workplace> workplace,
    PostedWithin? postedWithin,
    @Default(<Experience>{}) Set<Experience> experience,
    @Default(<JobType>{}) Set<JobType> jobType,
    int? salaryMin,
    int? radiusKm,
    /// Comma-separated words to drop from titles, e.g. "lead, principal".
    String? exclude,
    @Default(1) int pages,
  }) = _JobFilters;

  bool get isValid => query.trim().isNotEmpty;

  /// Query parameters for `GET /jobs/search`. List values become repeated keys.
  Map<String, Object?> toQuery() => {
    'q': query.trim(),
    'location': location,
    'workplace': [for (final w in workplace) w.name],
    'posted_within': postedWithin?.name,
    'experience': [for (final e in experience) e.wire],
    'job_type': [for (final j in jobType) j.wire],
    'salary_min': salaryMin,
    'radius_km': radiusKm,
    'exclude': exclude,
    'pages': pages,
  };
}
