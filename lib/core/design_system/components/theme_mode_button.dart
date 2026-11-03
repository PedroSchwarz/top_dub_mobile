import 'package:flutter/material.dart';
import 'package:top_dub/core/design_system/theme/theme_context.dart';
import 'package:top_dub/core/design_system/theme/theme_controller.dart';
import 'package:top_dub/core/design_system/tokens/dimension_tokens.dart';
import 'package:top_dub/l10n/app_localizations.dart';

/// App bar action to pick light, dark or system appearance.
/// Renders nothing when no [ThemeScope] is installed.
class ThemeModeButton extends StatelessWidget {
  const ThemeModeButton({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ThemeScope.maybeOf(context);
    if (controller == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final current = controller.value;

    final options = [
      (mode: ThemeMode.system, icon: Icons.brightness_auto_outlined, label: l10n.themeSystem),
      (mode: ThemeMode.light, icon: Icons.light_mode_outlined, label: l10n.themeLight),
      (mode: ThemeMode.dark, icon: Icons.dark_mode_outlined, label: l10n.themeDark),
    ];

    return PopupMenuButton<ThemeMode>(
      tooltip: l10n.themeTooltip,
      icon: Icon(options.firstWhere((o) => o.mode == current).icon),
      initialValue: current,
      position: PopupMenuPosition.under,
      onSelected: (mode) => controller.value = mode,
      itemBuilder: (context) => [
        for (final o in options)
          PopupMenuItem(
            value: o.mode,
            child: Row(
              children: [
                Icon(o.icon, size: AppSizes.iconMd, color: context.palette.textMuted),
                const SizedBox(width: AppSpacing.md),
                Expanded(child: Text(o.label)),
                if (o.mode == current) ...[
                  const SizedBox(width: AppSpacing.md),
                  Icon(Icons.check, size: AppSizes.iconMd, color: context.palette.textPrimary),
                ],
              ],
            ),
          ),
      ],
    );
  }
}
