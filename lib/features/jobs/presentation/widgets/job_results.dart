import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/core/ui/form_layout.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/core/ui/loading_card_list.dart';
import 'package:top_dub/core/ui/responsive_card_list.dart';
import 'package:top_dub/core/ui/status_views.dart';
import 'package:top_dub/features/jobs/data/job_models.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_labels.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_tile.dart';
import 'package:top_dub/features/jobs/presentation/widgets/job_tile_skeleton.dart';
import 'package:top_dub/l10n/app_localizations.dart';

class JobResults extends StatelessWidget {
  const JobResults({
    required this.status,
    required this.result,
    required this.failure,
    required this.failureDetail,
    required this.onRetry,
    required this.onOpenUrl,
    required this.onOpenJob,
    this.onStartSearch,
    this.onRefresh,
    super.key,
  });

  final SearchStatus status;
  final JobSearchResult? result;
  final AppFailure? failure;
  final String? failureDetail;
  final VoidCallback onRetry;
  final ValueChanged<String> onOpenUrl;

  /// Shows a job's full details.
  final ValueChanged<Job> onOpenJob;

  /// Opens the filters; null when they are already on screen.
  final VoidCallback? onStartSearch;

  /// Pull to refresh; null until a search has run.
  final RefreshCallback? onRefresh;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final result = this.result;

    if (result == null) {
      return switch (status) {
        SearchStatus.initial => EmptyView(
          icon: Icons.work_outline,
          message: l10n.jobsIdle,
          actionLabel: onStartSearch == null ? null : l10n.jobsStartSearch,
          onAction: onStartSearch,
        ),
        SearchStatus.failure => Refreshable(
          onRefresh: onRefresh,
          child: ErrorView(
            message: (failure ?? AppFailure.unknown).message(l10n),
            detail: failureDetail,
            retryLabel: l10n.retry,
            onRetry: onRetry,
          ),
        ),
        _ => LoadingCardList(message: l10n.jobsLoading, maxItemWidth: 560, skeleton: const JobTileSkeleton()),
      };
    }

    final loading = status == SearchStatus.loading;
    return Column(
      children: [
        SizedBox(
          height: 2,
          child: loading ? LinearProgressIndicator(minHeight: 2, semanticsLabel: l10n.jobsLoading) : null,
        ),
        Expanded(
          child: Refreshable(
            onRefresh: onRefresh,
            child: ResponsiveCardList(
              maxItemWidth: 560,
              header: _JobsHeader(result: result, onOpenUrl: onOpenUrl),
              itemCount: result.results.length,
              itemBuilder: (context, i) {
                final job = result.results[i];
                return JobTile(job: job, position: i + 1, onTap: () => onOpenJob(job));
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _JobsHeader extends StatelessWidget {
  const _JobsHeader({required this.result, required this.onOpenUrl});

  final JobSearchResult result;
  final ValueChanged<String> onOpenUrl;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    final text = context.textStyles;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(header: true, child: Text(l10n.jobsSummary(result.total), style: text.titleMedium)),
        if (result.sources.isNotEmpty) ...[
          SectionHeader(l10n.sourcesTitle, style: text.labelLarge?.copyWith(color: palette.textMuted)),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.none, // chips already pad to a 48dp tap target
            children: [
              for (final MapEntry(:key, :value) in result.sources.entries)
                // Icon + text: the status never relies on color alone.
                Builder(
                  builder: (context) {
                    final (icon, tone) = switch (value) {
                      _ when value.startsWith('ok') => (Icons.check_circle_rounded, Tone.success),
                      _ when value.startsWith('skipped') => (Icons.remove_circle_outline_rounded, Tone.neutral),
                      _ => (Icons.error_rounded, Tone.danger),
                    };
                    return Chip(
                      avatar: Icon(icon, size: AppSizes.iconSm, color: palette.tone(tone).solid),
                      label: Text(l10n.sourceStatus(siteName(key), value)),
                    );
                  },
                ),
            ],
          ),
        ],
        if (result.searchLinks.isNotEmpty) ...[
          SectionHeader(l10n.searchElsewhere, style: text.labelLarge?.copyWith(color: palette.textMuted)),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.none, // chips already pad to a 48dp tap target
            children: [
              for (final MapEntry(:key, :value) in result.searchLinks.entries)
                Tooltip(
                  message: l10n.searchOn(siteName(key)),
                  child: ActionChip(
                    avatar: const Icon(Icons.arrow_outward_rounded, size: AppSizes.iconSm),
                    label: Text(siteName(key)),
                    onPressed: () => onOpenUrl(value),
                  ),
                ),
            ],
          ),
        ],
        if (result.results.isEmpty) ...[
          const SizedBox(height: AppSpacing.xxl),
          Text(l10n.jobsEmpty, style: text.bodyLarge?.copyWith(color: palette.textMuted)),
        ],
      ],
    );
  }
}
