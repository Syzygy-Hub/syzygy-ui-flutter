import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A read-only row of dots showing the current page.
class PageControl extends StatelessWidget {
  const PageControl({
    super.key,
    required this.pageCount,
    required this.currentPage,
    this.activeColor,
    this.inactiveColor,
    this.theme,
  });

  final int pageCount;
  final int currentPage;
  final Color? activeColor;
  final Color? inactiveColor;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final active = activeColor ?? theme.colors.primary;
    final inactive = inactiveColor ?? theme.colors.disabled;

    return Semantics(
      container: true,
      label: SyzygyThemeProvider.stringsOf(
        context,
      ).pageOf(currentPage + 1, pageCount),
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(pageCount, (index) {
          final isActive = index == currentPage;
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: theme.spacing.xxs),
            child: AnimatedContainer(
              duration: motion(context, theme.animation.duration.fast),
              width: isActive ? 10 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: isActive ? active : inactive,
                borderRadius: BorderRadius.circular(theme.radius.xs),
              ),
            ),
          );
        }),
      ),
    );
  }
}
