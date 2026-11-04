import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/core/ui/breakpoints.dart';
import 'package:top_dub/core/ui/form_layout.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/core/ui/markdown_text.dart';
import 'package:top_dub/core/ui/status_views.dart';
import 'package:top_dub/features/jobs/presentation/bloc/job_detail_cubit.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_labels.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// One job: what the search already knew, then requirements, responsibilities,
/// criteria and the full description once `GET /jobs/{id}` answers.
class JobDetailView extends StatelessWidget {
  const JobDetailView({required this.state, required this.onRetry, required this.onOpenJob, super.key});

  final JobDetailState state;
  final VoidCallback onRetry;
  final VoidCallback onOpenJob;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final detail = state.detail;

    // Without the search result there is nothing to show yet: use a full-screen status.
    if (detail == null && state.job == null) {
      return switch (state.status) {
        SearchStatus.failure => ErrorView(
          message: (state.failure ?? AppFailure.unknown).message(l10n),
          detail: state.failureDetail,
          retryLabel: l10n.retry,
          onRetry: onRetry,
        ),
        _ => LoadingView(message: l10n.jobDetailLoading),
      };
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final gutter = constraints.maxWidth >= Breakpoints.expanded ? AppSpacing.xxxl : AppSpacing.lg;
        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(gutter, AppSpacing.xl, gutter, AppSpacing.huge),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: Breakpoints.maxContentWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _Header(state: state, onOpenJob: onOpenJob),
                  if (detail != null)
                    ..._detailSections(context, l10n)
                  else if (state.status == SearchStatus.failure) ...[
                    const SizedBox(height: AppSpacing.xxl),
                    _InlineError(
                      message: (state.failure ?? AppFailure.unknown).message(l10n),
                      detail: state.failureDetail,
                      onRetry: onRetry,
                    ),
                  ] else ...[
                    const SizedBox(height: AppSpacing.xxl),
                    LinearProgressIndicator(semanticsLabel: l10n.jobDetailLoading),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  List<Widget> _detailSections(BuildContext context, AppLocalizations l10n) {
    final detail = state.detail!;
    final text = context.textStyles;
    final criteria = <String>[
      if (detail.seniority != null) l10n.jobSeniority(detail.seniority!),
      if (detail.employmentType != null) l10n.jobEmploymentType(detail.employmentType!),
      if (detail.jobFunction != null) l10n.jobFunction(detail.jobFunction!),
      if (detail.industries != null) l10n.jobIndustries(detail.industries!),
    ];
    return [
      if (criteria.isNotEmpty) ...[
        SectionHeader(l10n.detailsTitle, style: text.titleMedium),
        _BulletList(items: criteria, icon: Icons.info_outline_rounded),
      ],
      if (detail.requirements.isNotEmpty) ...[
        SectionHeader(l10n.jobRequirementsTitle, style: text.titleMedium),
        _BulletList(items: detail.requirements, icon: Icons.check_rounded, tone: Tone.success),
      ],
      if (detail.responsibilities.isNotEmpty) ...[
        SectionHeader(l10n.jobResponsibilitiesTitle, style: text.titleMedium),
        _BulletList(items: detail.responsibilities, icon: Icons.arrow_right_rounded),
      ],
      if (detail.description.isNotEmpty) ...[
        SectionHeader(l10n.descriptionTitle, style: text.titleMedium),
        MarkdownText(detail.description),
      ],
    ];
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.state, required this.onOpenJob});

  final JobDetailState state;
  final VoidCallback onOpenJob;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    final text = context.textStyles;
    final detail = state.detail;
    final job = state.job;
    final source = job?.source ?? state.id.split(':').first;

    final where = [
      detail?.company ?? job?.company,
      detail?.location ?? job?.location,
    ].whereType<String>().where((s) => s.isNotEmpty).join(' · ');
    final salary = detail?.salary ?? job?.salary;
    final posted = detail?.postedAgo ?? (job?.postedAt == null ? null : l10n.jobPostedOn(l10n.date(job!.postedAt!)));

    final meta = <({IconData icon, String label})>[
      if (posted != null) (icon: Icons.schedule_rounded, label: posted),
      if (detail?.applicants != null) (icon: Icons.people_outline_rounded, label: detail!.applicants!),
      if (salary != null && salary.isNotEmpty) (icon: Icons.payments_outlined, label: salary),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.title != null) Semantics(header: true, child: Text(state.title!, style: text.headlineSmall)),
        if (where.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          SelectableText(where, style: text.bodyLarge?.copyWith(color: palette.textMuted)),
        ],
        const SizedBox(height: AppSpacing.lg),
        Wrap(
          spacing: AppSpacing.md,
          runSpacing: AppSpacing.sm,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            AppPill(label: siteName(source), outlined: true),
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
        const SizedBox(height: AppSpacing.xl),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: FilledButton.icon(
            onPressed: onOpenJob,
            icon: const Icon(Icons.open_in_new_rounded, size: AppSizes.iconMd),
            label: Text(l10n.openOnSite(siteName(source))),
          ),
        ),
      ],
    );
  }
}

class _BulletList extends StatelessWidget {
  const _BulletList({required this.items, required this.icon, this.tone = Tone.neutral});

  final List<String> items;
  final IconData icon;
  final Tone tone;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final color = tone == Tone.neutral ? palette.textMuted : palette.tone(tone).solid;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ExcludeSemantics(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 2, right: AppSpacing.sm),
                    child: Icon(icon, size: AppSizes.iconSm, color: color),
                  ),
                ),
                Expanded(child: Text(item, style: context.textStyles.bodyMedium?.copyWith(height: 1.5))),
              ],
            ),
          ),
      ],
    );
  }
}

/// A failure below content that is still useful (title, company, open button).
class _InlineError extends StatelessWidget {
  const _InlineError({required this.message, required this.detail, required this.onRetry});

  final String message;
  final String? detail;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    final text = context.textStyles;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: palette.tone(Tone.danger).container,
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              liveRegion: true,
              child: Text(message, style: text.titleSmall?.copyWith(color: palette.tone(Tone.danger).onContainer)),
            ),
            if (detail != null && detail!.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.xs),
              SelectableText(detail!, style: text.bodySmall?.copyWith(color: palette.tone(Tone.danger).onContainer)),
            ],
            const SizedBox(height: AppSpacing.md),
            OutlinedButton.icon(onPressed: onRetry, icon: const Icon(Icons.refresh_rounded), label: Text(l10n.retry)),
          ],
        ),
      ),
    );
  }
}
