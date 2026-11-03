import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/loading_card_list.dart';

/// Loading placeholder shaped like an [ArticleCard].
class ArticleCardSkeleton extends StatelessWidget {
  const ArticleCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final text = context.textStyles;
    return SkeletonCard(
      media: const AspectRatio(aspectRatio: 16 / 9, child: SkeletonBox(radius: 0)),
      children: [
        SkeletonBox.line(context, text.labelMedium, widthFactor: 0.4),
        const SizedBox(height: AppSpacing.sm),
        SkeletonBox.line(context, text.titleMedium),
        SkeletonBox.line(context, text.titleMedium, widthFactor: 0.65),
        const SizedBox(height: AppSpacing.xs),
        SkeletonBox.line(context, text.bodyMedium),
        SkeletonBox.line(context, text.bodyMedium, widthFactor: 0.8),
      ],
    );
  }
}
