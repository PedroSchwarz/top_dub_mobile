import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/markdown_text.dart';
import 'package:top_dub/core/ui/network_photo.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/features/news/presentation/widgets/news_labels.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// One headline. It has a single action (open the story), so the card is one
/// merged button for screen readers: "title, publisher, time, summary".
class ArticleCard extends StatelessWidget {
  const ArticleCard({required this.article, required this.onTap, this.now, super.key});

  final Article article;
  final VoidCallback onTap;

  /// Reference time for "N min ago"; defaults to the current time.
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    final text = context.textStyles;
    final image = article.image;
    final summary = switch (article.summary) {
      final s? => MarkdownText.plainText(s),
      null => null,
    };
    final published = article.publishedAt;
    final category = article.category;

    return MergeSemantics(
      child: Semantics(
        button: true,
        hint: l10n.newsOpenStory,
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Decorative: the headline already says what the story is about.
                if (image != null)
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: NetworkPhoto(url: image, placeholderIcon: Icons.newspaper_rounded),
                  ),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: AppSpacing.sm,
                        runSpacing: AppSpacing.xs,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          AppPill(label: publisherName(article.source), outlined: true),
                          if (article.dublin) AppPill(label: l10n.newsScopeDublin, tone: Tone.info),
                          if (published != null)
                            Text(
                              publishedAgo(l10n, published, now: now),
                              style: text.bodySmall?.copyWith(color: palette.textMuted),
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(article.title, style: text.titleMedium, maxLines: 4, overflow: TextOverflow.ellipsis),
                      if (summary != null && summary.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          summary,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: text.bodyMedium?.copyWith(color: palette.textMuted),
                        ),
                      ],
                      if (category != null && category.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Row(
                          children: [
                            Expanded(
                              child: Text(category, style: text.labelMedium?.copyWith(color: palette.textMuted)),
                            ),
                            ExcludeSemantics(
                              child: Icon(Icons.arrow_outward_rounded, size: AppSizes.iconMd, color: palette.textMuted),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
