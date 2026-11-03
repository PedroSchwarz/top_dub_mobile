import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/loading_card_list.dart';

/// Loading placeholder shaped like a [JobTile].
class JobTileSkeleton extends StatelessWidget {
  const JobTileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final text = context.textStyles;
    return SkeletonCard(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SkeletonBox(width: AppSizes.avatar, height: AppSizes.avatar, radius: AppRadii.md),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SkeletonBox.line(context, text.titleMedium, widthFactor: 0.8),
                  const SizedBox(height: AppSpacing.xxs),
                  SkeletonBox.line(context, text.bodyMedium, widthFactor: 0.5),
                  const SizedBox(height: AppSpacing.sm),
                  SkeletonBox.line(context, text.bodySmall),
                  SkeletonBox.line(context, text.bodySmall, widthFactor: 0.7),
                  const SizedBox(height: AppSpacing.md),
                  SkeletonBox.line(context, text.labelMedium, widthFactor: 0.45),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
