import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';
import 'nav_item.dart';
import 'tab_bar_item.dart';

/// A floating, pill-shaped bottom bar. With [showLabels] false it shows icons
/// only, each still announced by its label.
class FloatingTabBar<T> extends StatelessWidget {
  const FloatingTabBar({
    super.key,
    required this.items,
    required this.selection,
    required this.onSelectionChange,
    this.showLabels = true,
    this.theme,
  });

  final List<TabBarItem<T>> items;
  final T selection;
  final ValueChanged<T> onSelectionChange;
  final bool showLabels;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final c = theme.colors;

    return themed(
      theme,
      DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(theme.radius.full),
          boxShadow: [
            BoxShadow(
              color: c.overlay.withValues(alpha: 0.15),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Material(
          color: c.surface,
          borderRadius: BorderRadius.circular(theme.radius.full),
          child: Padding(
            padding: EdgeInsets.all(theme.spacing.xs),
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.6,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final item in items)
                    Flexible(
                      child: NavItem(
                        theme: theme,
                        icon: item.icon,
                        label: item.label,
                        selected: item.tag == selection,
                        showLabel: showLabels,
                        fill: !showLabels && item.tag == selection
                            ? c.primary
                            : null,
                        color: item.tag != selection
                            ? c.textSecondary
                            : showLabels
                            ? c.primary
                            : c.onPrimary,
                        onTap: () => onSelectionChange(item.tag),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
