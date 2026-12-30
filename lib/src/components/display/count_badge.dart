import 'package:flutter/material.dart';

import '../../theme/theme.dart';

/// A numeric or dot badge to overlay on an icon.
class CountBadge extends StatelessWidget {
  const CountBadge({
    super.key,
    this.count,
    this.maxDisplayCount = 99,
    this.theme,
  });

  final int? count;
  final int maxDisplayCount;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final strings = SyzygyThemeProvider.stringsOf(context);
    final value = count;

    if (value != null && value > 0) {
      final display = value > maxDisplayCount ? '$maxDisplayCount+' : '$value';
      return Semantics(
        container: true,
        label: strings.unreadCount(value),
        excludeSemantics: true,
        child: Container(
          // Grows with the text, so one digit stays round.
          constraints: BoxConstraints(
            minWidth: MediaQuery.textScalerOf(context).scale(18),
            minHeight: 18,
          ),
          padding: EdgeInsets.symmetric(horizontal: theme.spacing.xs),
          decoration: ShapeDecoration(
            color: theme.colors.destructive,
            shape: const StadiumBorder(),
          ),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Text(
              display,
              style: theme.typography.caption.copyWith(
                color: theme.colors.onDestructive,
              ),
            ),
          ),
        ),
      );
    }

    return Semantics(
      container: true,
      label: strings.newItem,
      child: Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          color: theme.colors.destructive,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
