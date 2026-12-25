// Internal. A destination in TabBar and FloatingTabBar.
import 'package:flutter/material.dart';

import '../../theme/theme.dart';

class NavItem extends StatelessWidget {
  const NavItem({
    super.key,
    required this.theme,
    required this.icon,
    required this.label,
    required this.selected,
    required this.showLabel,
    required this.onTap,
    required this.color,
    this.fill,
  });

  final SyzygyTheme theme;
  final IconData icon;
  final String label;
  final bool selected;
  final bool showLabel;
  final VoidCallback onTap;
  final Color color;
  final Color? fill;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(theme.radius.full);
    return Semantics(
      container: true,
      button: true,
      selected: selected,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: Ink(
        decoration: BoxDecoration(color: fill, borderRadius: radius),
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Container(
            constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            padding: EdgeInsets.symmetric(
              horizontal: theme.spacing.sm,
              vertical: theme.spacing.xs,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: showLabel ? 22 : 24),
                if (showLabel) ...[
                  SizedBox(height: theme.spacing.xxs),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: theme.typography.caption.copyWith(color: color),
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
