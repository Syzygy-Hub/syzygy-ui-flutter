import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// Material's [Tooltip] on the inverse surface, readable in light and dark.
class AppTooltip extends StatelessWidget {
  const AppTooltip({
    super.key,
    required this.message,
    required this.child,
    this.theme,
  });

  final String message;
  final Widget child;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return Tooltip(
      message: message,
      decoration: BoxDecoration(
        color: theme.colors.textPrimary,
        borderRadius: BorderRadius.circular(theme.radius.sm),
      ),
      textStyle: withFont(
        theme,
        theme.typography.footnote.copyWith(color: theme.colors.textInverse),
      ),
      child: child,
    );
  }
}
