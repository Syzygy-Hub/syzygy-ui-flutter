import 'package:flutter/material.dart' hide TabBar;

import '../../theme/component_support.dart';
import '../../theme/theme.dart';
import 'nav_item.dart';
import 'tab_bar_item.dart';

/// An edge-to-edge tab bar with icons and labels.
class TabBar<T> extends StatelessWidget {
  const TabBar({
    super.key,
    required this.items,
    required this.selection,
    required this.onSelectionChanged,
    this.theme,
  });

  final List<TabBarItem<T>> items;
  final T selection;
  final ValueChanged<T> onSelectionChanged;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return themed(
      theme,
      Material(
        color: theme.colors.surface,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: theme.colors.border)),
          ),
          child: SafeArea(
            top: false,
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.6,
              child: Row(
                children: [
                  for (final item in items)
                    Expanded(
                      child: NavItem(
                        theme: theme,
                        icon: item.icon,
                        label: item.label,
                        selected: item.tag == selection,
                        showLabel: true,
                        color: item.tag == selection
                            ? theme.colors.primary
                            : theme.colors.textSecondary,
                        onTap: () => onSelectionChanged(item.tag),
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
