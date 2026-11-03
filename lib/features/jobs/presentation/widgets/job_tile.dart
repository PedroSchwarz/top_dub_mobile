import 'package:flutter/material.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/features/jobs/data/job_models.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_labels.dart';
import 'package:top_dub/l10n/app_localizations.dart';

class JobTile extends StatelessWidget {
  const JobTile({required this.job, required this.position, required this.onTap, super.key});

  final Job job;

  /// 1-based position in the newest-first list.
  final int position;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final where = [job.company, job.location].whereType<String>().where((s) => s.isNotEmpty).join(' · ');
    final meta = [
      if (job.postedAt != null) l10n.jobPostedOn(l10n.date(job.postedAt!)),
      if (job.salary != null && job.salary!.isNotEmpty) job.salary!,
      siteName(job.source),
    ].join(' · ');

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        onTap: onTap,
        // The list order already conveys position to screen readers.
        leading: ExcludeSemantics(
          child: CircleAvatar(
            backgroundColor: theme.colorScheme.secondaryContainer,
            foregroundColor: theme.colorScheme.onSecondaryContainer,
            child: Text('$position'),
          ),
        ),
        title: Text(job.title, maxLines: 3, overflow: TextOverflow.ellipsis),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (where.isNotEmpty) Text(where),
            Text(meta, style: theme.textTheme.bodySmall),
            if (job.snippet != null && job.snippet!.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(job.snippet!, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodySmall),
            ],
          ],
        ),
        trailing: Tooltip(message: l10n.openJob, child: const Icon(Icons.open_in_new)),
      ),
    );
  }
}
