import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/network_photo.dart';
import 'package:top_dub/features/news/data/news_models.dart';
import 'package:top_dub/features/news/presentation/widgets/news_labels.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// A dense headline row (publisher · time, title, thumbnail) for lists inside a card.
class ArticleRow extends StatelessWidget {
  const ArticleRow({required this.article, required this.onTap, this.now, super.key});

  final Article article;
  final VoidCallback onTap;
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = context.palette;
    final text = context.textStyles;
    final image = article.image;
    final published = article.publishedAt;
    final meta = [
      publisherName(article.source),
      if (published != null) publishedAgo(l10n, published, now: now),
    ].join(' · ');

    return MergeSemantics(
      child: Semantics(
        button: true,
        hint: l10n.newsOpenStory,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(meta, style: text.labelMedium?.copyWith(color: palette.textMuted)),
                      const SizedBox(height: AppSpacing.xs),
                      Text(article.title, style: text.titleSmall, maxLines: 3, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                if (image != null) ...[
                  const SizedBox(width: AppSpacing.md),
                  // Decorative: the headline already says what the story is about.
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadii.md),
                    child: SizedBox.square(
                      dimension: 72,
                      child: NetworkPhoto(url: image, placeholderIcon: Icons.newspaper_rounded),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
