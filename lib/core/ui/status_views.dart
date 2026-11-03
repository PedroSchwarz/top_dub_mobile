import 'package:flutter/material.dart';

/// Centered, scrollable status content that survives 200% text scale.
class _StatusLayout extends StatelessWidget {
  const _StatusLayout({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Column(mainAxisSize: MainAxisSize.min, children: children),
      ),
    ),
  );
}

class LoadingView extends StatelessWidget {
  const LoadingView({required this.message, this.hint, super.key});

  final String message;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return _StatusLayout(
      children: [
        const CircularProgressIndicator(),
        const SizedBox(height: 16),
        // liveRegion: screen readers announce the status without moving focus.
        Semantics(liveRegion: true, child: Text(message, style: text.titleMedium, textAlign: TextAlign.center)),
        if (hint != null) ...[
          const SizedBox(height: 8),
          Text(hint!, style: text.bodyMedium, textAlign: TextAlign.center),
        ],
      ],
    );
  }
}

class ErrorView extends StatelessWidget {
  const ErrorView({required this.message, required this.retryLabel, required this.onRetry, this.detail, super.key});

  final String message;
  final String? detail;
  final String retryLabel;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _StatusLayout(
      children: [
        ExcludeSemantics(child: Icon(Icons.error_outline, size: 48, color: theme.colorScheme.error)),
        const SizedBox(height: 16),
        Semantics(
          liveRegion: true,
          child: Text(message, style: theme.textTheme.titleMedium, textAlign: TextAlign.center),
        ),
        if (detail != null && detail!.isNotEmpty) ...[
          const SizedBox(height: 8),
          SelectableText(detail!, style: theme.textTheme.bodyMedium, textAlign: TextAlign.center),
        ],
        const SizedBox(height: 16),
        FilledButton.icon(onPressed: onRetry, icon: const Icon(Icons.refresh), label: Text(retryLabel)),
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
    final theme = Theme.of(context);
    return _StatusLayout(
      children: [
        ExcludeSemantics(child: Icon(icon, size: 48, color: theme.colorScheme.onSurfaceVariant)),
        const SizedBox(height: 16),
        Text(message, style: theme.textTheme.titleMedium, textAlign: TextAlign.center),
        if (actionLabel != null && onAction != null) ...[
          const SizedBox(height: 16),
          FilledButton.tonal(onPressed: onAction, child: Text(actionLabel!)),
        ],
      ],
    );
  }
}
