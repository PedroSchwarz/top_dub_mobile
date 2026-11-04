import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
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
    final palette = context.palette;
    final text = context.textStyles;
    final where = [job.company, job.location].whereType<String>().where((s) => s.isNotEmpty).join(' · ');
    final salary = job.salary;
    final snippet = job.snippet;

    final meta = <({IconData icon, String label})>[
      if (job.postedAt != null) (icon: Icons.schedule_rounded, label: l10n.jobPostedOn(l10n.date(job.postedAt!))),
      if (salary != null && salary.isNotEmpty) (icon: Icons.payments_outlined, label: salary),
    ];

    // One merged node: "title, company, meta…, Shows the full job details".
    return MergeSemantics(
      child: Semantics(
        button: true,
        hint: l10n.openJob,
        child: Card(
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // The list order already conveys position to screen readers.
                  ExcludeSemantics(
                    child: Container(
                      width: AppSizes.avatar,
                      height: AppSizes.avatar,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: palette.surfaceSunken,
                        borderRadius: BorderRadius.circular(AppRadii.md),
                      ),
                      child: Text('$position', style: text.labelLarge.strong.tabular),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(job.title, style: text.titleMedium, maxLines: 3, overflow: TextOverflow.ellipsis),
                        if (where.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.xxs),
                          Text(where, style: text.bodyMedium?.copyWith(color: palette.textMuted)),
                        ],
                        if (snippet != null && snippet.isNotEmpty) ...[
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            snippet,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: text.bodySmall?.copyWith(color: palette.textMuted),
                          ),
                        ],
                        const SizedBox(height: AppSpacing.md),
                        Wrap(
                          spacing: AppSpacing.md,
                          runSpacing: AppSpacing.xs + 2,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            AppPill(label: siteName(job.source), outlined: true),
                            for (final m in meta)
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(m.icon, size: AppSizes.iconSm, color: palette.textMuted),
                                  const SizedBox(width: AppSpacing.xs),
                                  Flexible(
                                    child: Text(m.label, style: text.bodySmall?.copyWith(color: palette.textMuted)),
                                  ),
                                ],
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  ExcludeSemantics(
                    child: Icon(Icons.chevron_right_rounded, size: AppSizes.iconMd, color: palette.textMuted),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
