import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:markdown/markdown.dart' as md;
import 'package:top_dub/core/design_system/design_system.dart';
import 'package:top_dub/core/ui/open_url.dart';

/// Long-form text (descriptions) rendered as GitHub-flavoured markdown and
/// styled from the design system.
///
/// Sources often send plain text with one paragraph or "• item" per line, so
/// line breaks are kept as-is and "•" bullets become real list items. Links
/// open in the browser; images are not loaded.
class MarkdownText extends StatelessWidget {
  const MarkdownText(this.data, {this.style, this.selectable = true, super.key});

  final String data;

  /// Body text style; defaults to bodyMedium with a relaxed line height.
  final TextStyle? style;
  final bool selectable;

  /// Turns "•"/"·"/"▪" bullet lines into markdown list items.
  static String normalize(String source) => source
      .replaceAll('\r\n', '\n')
      .replaceAllMapped(RegExp(r'^([ \t]*)[•·▪◦‣][ \t]*', multiLine: true), (m) => '${m[1]}- ');

  /// [source] without markdown syntax, for previews clamped to a few lines.
  static String plainText(String source) {
    final nodes = md.Document(
      extensionSet: md.ExtensionSet.gitHubFlavored,
      encodeHtml: false,
    ).parseLines(normalize(source).split('\n'));
    final blocks = <String>[];
    void walk(List<md.Node> nodes) {
      for (final node in nodes) {
        if (node is md.Element && _blockTags.contains(node.tag) && node.children != null) {
          final children = node.children!;
          if (children.any((c) => c is md.Element && _blockTags.contains(c.tag))) {
            walk(children);
          } else {
            blocks.add(node.textContent.trim());
          }
        } else if (node is md.Element && node.children != null) {
          walk(node.children!);
        } else {
          blocks.add(node.textContent.trim());
        }
      }
    }

    walk(nodes);
    return blocks.where((b) => b.isNotEmpty).join(' ');
  }

  static const _blockTags = {'p', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6', 'li', 'ul', 'ol', 'blockquote', 'pre', 'table'};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = context.palette;
    final text = context.textStyles;
    final body = style ?? text.bodyMedium?.copyWith(height: 1.6, color: palette.textPrimary);
    final sheet = MarkdownStyleSheet.fromTheme(theme).copyWith(
      p: body,
      pPadding: EdgeInsets.zero,
      blockSpacing: AppSpacing.sm,
      h1: text.titleLarge,
      h1Padding: const EdgeInsets.only(top: AppSpacing.sm),
      h2: text.titleMedium,
      h2Padding: const EdgeInsets.only(top: AppSpacing.sm),
      h3: text.titleSmall,
      h3Padding: const EdgeInsets.only(top: AppSpacing.xs),
      h4: text.titleSmall,
      h5: text.titleSmall,
      h6: text.titleSmall,
      strong: const TextStyle(fontWeight: FontWeight.w600),
      a: TextStyle(
        color: palette.textPrimary,
        decoration: TextDecoration.underline,
        decorationColor: palette.textMuted,
      ),
      listBullet: body?.copyWith(color: palette.textMuted),
      listIndent: AppSpacing.xl,
      blockquote: body?.copyWith(color: palette.textMuted),
      blockquotePadding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.xxs, 0, AppSpacing.xxs),
      blockquoteDecoration: BoxDecoration(
        border: Border(left: BorderSide(color: palette.borderStrong, width: 3)),
      ),
      code: text.bodySmall?.copyWith(fontFamily: 'monospace', backgroundColor: palette.surfaceSunken),
      codeblockPadding: const EdgeInsets.all(AppSpacing.md),
      codeblockDecoration: BoxDecoration(
        color: palette.surfaceSunken,
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      horizontalRuleDecoration: BoxDecoration(
        border: Border(top: BorderSide(color: palette.border)),
      ),
      tableHead: text.labelLarge,
      tableBody: body,
      tableBorder: TableBorder.all(color: palette.border),
      tableCellsPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: AppSpacing.xs),
    );

    final markdown = MarkdownBody(
      data: normalize(data),
      softLineBreak: true,
      styleSheet: sheet,
      onTapLink: (_, href, _) {
        if (href != null) openExternalUrl(context, href);
      },
      // Descriptions come from third parties: show alt text instead of fetching images.
      imageBuilder: (_, _, alt) => Text(alt ?? '', style: body?.copyWith(color: palette.textMuted)),
    );

    // One selection area instead of a SelectableText per block: those are
    // focusable fields, which screen readers announce as text inputs.
    return selectable ? SelectionArea(child: markdown) : markdown;
  }
}
