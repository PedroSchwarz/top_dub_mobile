import 'package:top_dub/features/jobs/data/job_filters.dart';
import 'package:top_dub/l10n/app_localizations.dart';

extension WorkplaceLabel on Workplace {
  String label(AppLocalizations l10n) => switch (this) {
    Workplace.onsite => l10n.workplaceOnsite,
    Workplace.remote => l10n.workplaceRemote,
    Workplace.hybrid => l10n.workplaceHybrid,
  };
}

extension PostedWithinLabel on PostedWithin? {
  String label(AppLocalizations l10n) => switch (this) {
    null => l10n.postedAny,
    PostedWithin.day => l10n.postedDay,
    PostedWithin.week => l10n.postedWeek,
    PostedWithin.month => l10n.postedMonth,
  };
}

extension ExperienceLabel on Experience {
  String label(AppLocalizations l10n) => switch (this) {
    Experience.internship => l10n.experienceInternship,
    Experience.entry => l10n.experienceEntry,
    Experience.associate => l10n.experienceAssociate,
    Experience.midSenior => l10n.experienceMidSenior,
    Experience.director => l10n.experienceDirector,
    Experience.executive => l10n.experienceExecutive,
  };
}

extension JobTypeLabel on JobType {
  String label(AppLocalizations l10n) => switch (this) {
    JobType.fullTime => l10n.jobTypeFullTime,
    JobType.partTime => l10n.jobTypePartTime,
    JobType.contract => l10n.jobTypeContract,
    JobType.temporary => l10n.jobTypeTemporary,
    JobType.internship => l10n.jobTypeInternship,
  };
}

/// Brand names for backend source / link keys. Not translated.
String siteName(String key) =>
    const {
      'linkedin': 'LinkedIn',
      'jooble': 'Jooble',
      'indeed': 'Indeed',
      'irishjobs': 'IrishJobs',
      'jobs_ie': 'Jobs.ie',
      'glassdoor': 'Glassdoor',
    }[key] ??
    key;
