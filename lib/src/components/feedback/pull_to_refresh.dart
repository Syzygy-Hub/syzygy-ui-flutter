import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// Pull-to-refresh around a scrollable [child].
class PullToRefresh extends StatelessWidget {
  const PullToRefresh({
    super.key,
    required this.onRefresh,
    required this.child,
    this.theme,
  });

  final Future<void> Function() onRefresh;
  final Widget child;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return themed(
      theme,
      RefreshIndicator(
        onRefresh: onRefresh,
        color: theme.colors.primary,
        backgroundColor: theme.colors.surface,
        child: child,
      ),
    );
  }
}
