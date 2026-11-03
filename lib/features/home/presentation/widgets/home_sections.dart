import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/l10n_extensions.dart';
import 'package:top_dub/features/home/presentation/bloc/home_state.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// Section title with a "See all" link to the full tab.
class HomeSectionHeader extends StatelessWidget {
  const HomeSectionHeader({required this.title, required this.onSeeAll, this.icon, super.key});

  final String title;
  final IconData? icon;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: AppSpacing.lg, end: AppSpacing.xs),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: AppSizes.iconMd, color: context.palette.textMuted),
            const SizedBox(width: AppSpacing.sm),
          ],
          Expanded(
            child: Semantics(header: true, child: Text(title, style: context.textStyles.titleLarge)),
          ),
          TextButton(
            onPressed: onSeeAll,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.homeSeeAll, semanticsLabel: l10n.homeSeeAllSection(title)),
                const SizedBox(width: AppSpacing.xxs),
                const Icon(Icons.chevron_right_rounded, size: AppSizes.iconMd),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Picks what a section shows: skeletons on first load, an inline error with
/// retry, an empty note, or the content (kept on screen while it reloads).
class HomeSectionBody<T> extends StatelessWidget {
  const HomeSectionBody({
    required this.section,
    required this.loadingLabel,
    required this.skeleton,
    required this.onRetry,
    required this.builder,
    super.key,
  });

  final SectionState<T> section;

  /// Spoken while the skeletons show.
  final String loadingLabel;
  final Widget skeleton;
  final VoidCallback onRetry;
  final Widget Function(BuildContext context, List<T> items) builder;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final items = section.items;
    if (items.isEmpty) {
      if (section.isLoading) return Semantics(label: loadingLabel, liveRegion: true, child: skeleton);
      if (section.failure case final failure?) {
        return _InlineMessage(
          icon: Icons.cloud_off_rounded,
          tone: Tone.danger,
          title: l10n.homeSectionError,
          body: failure.message(l10n),
          action: TextButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded, size: AppSizes.iconMd),
            label: Text(l10n.retry),
          ),
        );
      }
      return _InlineMessage(icon: Icons.inbox_outlined, tone: Tone.neutral, title: l10n.homeSectionEmpty);
    }
    return builder(context, items);
  }
}

class _InlineMessage extends StatelessWidget {
  const _InlineMessage({required this.icon, required this.tone, required this.title, this.body, this.action});

  final IconData icon;
  final Tone tone;
  final String title;
  final String? body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final colors = palette.tone(tone);
    final text = context.textStyles;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: palette.surfaceRaised,
          borderRadius: BorderRadius.circular(AppRadii.lg),
          border: Border.all(color: palette.border),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [
              ExcludeSemantics(
                child: Container(
                  width: AppSizes.avatar,
                  height: AppSizes.avatar,
                  decoration: BoxDecoration(color: colors.container, shape: BoxShape.circle),
                  child: Icon(icon, size: AppSizes.iconMd, color: colors.onContainer),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: text.titleSmall),
                      if (body != null) ...[
                        const SizedBox(height: AppSpacing.xxs),
                        Text(body!, style: text.bodySmall?.copyWith(color: palette.textMuted)),
                      ],
                    ],
                  ),
                ),
              ),
              if (action != null) ...[const SizedBox(width: AppSpacing.sm), action!],
            ],
          ),
        ),
      ),
    );
  }
}

/// A row of fixed-width cards that scrolls sideways. Rows grow with their
/// tallest card instead of fixing a height, so 200% text never clips.
class HomeCarousel extends StatelessWidget {
  const HomeCarousel({required this.children, this.itemWidth = 260, super.key});

  final List<Widget> children;
  final double itemWidth;

  @override
  Widget build(BuildContext context) {
    // Cards widen with the text size so their text keeps the same number of lines.
    final width = MediaQuery.textScalerOf(context).scale(itemWidth).clamp(itemWidth, itemWidth * 1.6);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, child) in children.indexed) ...[
            if (i > 0) const SizedBox(width: AppSpacing.md),
            SizedBox(width: width, child: child),
          ],
        ],
      ),
    );
  }
}

/// Carousel placeholder: a few compact cards with photo and two text lines.
class CompactCardsSkeleton extends StatelessWidget {
  const CompactCardsSkeleton({this.count = 4, super.key});

  final int count;

  @override
  Widget build(BuildContext context) {
    final text = context.textStyles;
    return HomeCarousel(
      children: [
        for (var i = 0; i < count; i++)
          Card(
            child: Shimmer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const AspectRatio(aspectRatio: 4 / 3, child: SkeletonBox(radius: 0)),
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SkeletonBox.line(context, text.titleMedium, widthFactor: 0.55),
                        const SizedBox(height: AppSpacing.xxs),
                        SkeletonBox.line(context, text.bodySmall, widthFactor: 0.9),
                        SkeletonBox.line(context, text.bodySmall, widthFactor: 0.6),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// Headline-list placeholder: rows of text lines with a square thumbnail.
class HeadlinesSkeleton extends StatelessWidget {
  const HeadlinesSkeleton({this.count = 4, super.key});

  final int count;

  @override
  Widget build(BuildContext context) {
    final text = context.textStyles;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Card(
        child: Shimmer(
          child: Column(
            children: [
              for (var i = 0; i < count; i++) ...[
                if (i > 0) const Divider(),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SkeletonBox.line(context, text.labelMedium, widthFactor: 0.35),
                            const SizedBox(height: AppSpacing.xs),
                            SkeletonBox.line(context, text.titleSmall),
                            SkeletonBox.line(context, text.titleSmall, widthFactor: 0.7),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      const SkeletonBox(width: 72, height: 72, radius: AppRadii.md),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
