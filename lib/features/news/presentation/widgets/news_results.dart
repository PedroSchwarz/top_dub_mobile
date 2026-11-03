import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/errors/app_failure.dart';
import 'package:top_dub/core/search_status.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/core/ui/loading_card_list.dart';
import 'package:top_dub/core/ui/responsive_card_list.dart';
import 'package:top_dub/core/ui/status_views.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/features/news/presentation/widgets/article_card.dart';
import 'package:top_dub/features/news/presentation/widgets/article_card_skeleton.dart';
import 'package:top_dub/features/news/presentation/widgets/news_labels.dart';
import 'package:top_dub/l10n/app_localizations.dart';

class NewsResults extends StatelessWidget {
  const NewsResults({
    required this.status,
    required this.result,
    required this.failure,
    required this.failureDetail,
    required this.onRetry,
    required this.onRefresh,
    required this.onOpenUrl,
    this.now,
    super.key,
  });

  final SearchStatus status;
  final NewsResult? result;
  final AppFailure? failure;
  final String? failureDetail;
  final VoidCallback onRetry;

  /// Pull to refresh; completes when the reload finishes.
  final RefreshCallback onRefresh;
  final ValueChanged<String> onOpenUrl;
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final result = this.result;

    if (result == null) {
      return switch (status) {
        SearchStatus.failure => Refreshable(
          onRefresh: onRefresh,
          child: ErrorView(
            message: (failure ?? AppFailure.unknown).message(l10n),
            detail: failureDetail,
            retryLabel: l10n.retry,
            onRetry: onRetry,
          ),
        ),
        _ => LoadingCardList(message: l10n.newsLoading, maxItemWidth: 420, skeleton: const ArticleCardSkeleton()),
      };
    }

    final loading = status == SearchStatus.loading;
    return Column(
      children: [
        SizedBox(
          height: 2,
          child: loading ? LinearProgressIndicator(minHeight: 2, semanticsLabel: l10n.newsLoading) : null,
        ),
        Expanded(
          child: Refreshable(
            onRefresh: onRefresh,
            child: ResponsiveCardList(
              maxItemWidth: 420,
              header: _NewsHeader(result: result),
              itemCount: result.results.length,
              itemBuilder: (context, i) {
                final article = result.results[i];
                return ArticleCard(article: article, now: now, onTap: () => onOpenUrl(article.url));
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _NewsHeader extends StatelessWidget {
  const _NewsHeader({required this.result});

  final NewsResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.textStyles;
    // Only feeds that failed are worth the space; working ones are implied by the stories.
    final failing = result.sources.entries.where((e) => !e.value.startsWith('ok')).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(header: true, child: Text(l10n.newsSummary(result.total), style: text.titleMedium)),
        if (failing.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              for (final MapEntry(:key, :value) in failing)
                // Icon + text: the status never relies on color alone.
                AppPill(
                  icon: Icons.error_outline_rounded,
                  tone: Tone.warning,
                  label: l10n.sourceStatus(publisherName(key), value),
                ),
            ],
          ),
        ],
        if (result.results.isEmpty) ...[
          const SizedBox(height: AppSpacing.xxl),
          Text(l10n.newsEmpty, style: text.bodyLarge),
        ],
      ],
    );
  }
}
