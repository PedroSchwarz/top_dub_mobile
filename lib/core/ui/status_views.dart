import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/design_system.dart';

/// Centered, scrollable status content that survives 200% text scale.
class _StatusLayout extends StatelessWidget {
  const _StatusLayout({required this.children});

  final List<Widget> children;

  // Always scrollable and at least viewport-tall, so it works inside a RefreshIndicator.
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: constraints.hasBoundedHeight ? constraints.maxHeight - AppSpacing.xxl * 2 : 0,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(mainAxisSize: MainAxisSize.min, children: children),
          ),
        ),
      ),
    ),
  );
}

/// A soft, tinted disc holding the status icon or spinner.
class _StatusIcon extends StatelessWidget {
  const _StatusIcon({required this.child, this.tone = Tone.neutral});

  final Widget child;
  final Tone tone;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      width: AppSizes.statusIcon,
      height: AppSizes.statusIcon,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: context.palette.tone(tone).container, shape: BoxShape.circle),
      child: IconTheme.merge(
        data: IconThemeData(size: AppSizes.iconXl, color: context.palette.tone(tone).onContainer),
        child: child,
      ),
    ),
  );
}

class _StatusText extends StatelessWidget {
  const _StatusText({required this.title, this.body, this.liveRegion = false});

  final String title;
  final String? body;
  final bool liveRegion;

  @override
  Widget build(BuildContext context) {
    final text = context.textStyles;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: AppSpacing.xl),
        // liveRegion: screen readers announce the status without moving focus.
        Semantics(
          liveRegion: liveRegion,
          child: Text(title, style: text.titleMedium, textAlign: TextAlign.center),
        ),
        if (body != null && body!.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            body!,
            style: text.bodyMedium?.copyWith(color: context.palette.textMuted),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}

class LoadingView extends StatelessWidget {
  const LoadingView({required this.message, this.hint, super.key});

  final String message;
  final String? hint;

  @override
  Widget build(BuildContext context) => _StatusLayout(
    children: [
      const _StatusIcon(child: SizedBox.square(dimension: 28, child: CircularProgressIndicator(strokeWidth: 2.5))),
      _StatusText(title: message, body: hint, liveRegion: true),
    ],
  );
}

class ErrorView extends StatelessWidget {
  const ErrorView({required this.message, required this.retryLabel, required this.onRetry, this.detail, super.key});

  final String message;
  final String? detail;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return _StatusLayout(
      children: [
        const _StatusIcon(tone: Tone.danger, child: Icon(Icons.cloud_off_rounded)),
        _StatusText(title: message, liveRegion: true),
        if (detail != null && detail!.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: context.palette.surfaceSunken,
              borderRadius: BorderRadius.circular(AppRadii.sm),
            ),
            child: SelectableText(
              detail!,
              style: context.textStyles.bodySmall?.copyWith(color: context.palette.textMuted),
              textAlign: TextAlign.center,
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.xxl),
        FilledButton.icon(onPressed: onRetry, icon: const Icon(Icons.refresh_rounded), label: Text(retryLabel)),
      ],
    );
  }
}

class EmptyView extends StatelessWidget {
  const EmptyView({required this.icon, required this.message, this.actionLabel, this.onAction, super.key});

  final IconData icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return _StatusLayout(
      children: [
        _StatusIcon(child: Icon(icon)),
        _StatusText(title: message),
        if (actionLabel != null && onAction != null) ...[
          const SizedBox(height: AppSpacing.xxl),
          OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
        ],
      ],
    );
  }
}

/// Pull to refresh around [child] when [onRefresh] is given; [child] as-is otherwise.
class Refreshable extends StatelessWidget {
  const Refreshable({required this.onRefresh, required this.child, super.key});

  final RefreshCallback? onRefresh;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final onRefresh = this.onRefresh;
    return onRefresh == null ? child : RefreshIndicator(onRefresh: onRefresh, child: child);
  }
}
