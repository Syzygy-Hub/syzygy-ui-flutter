import 'package:flutter/material.dart';

import '../../theme/theme.dart';

/// A determinate linear progress indicator.
class ProgressBar extends StatelessWidget {
  const ProgressBar({
    super.key,
    required this.progress,
    this.semanticLabel,
    this.theme,
  });

  final double progress;
  final String? semanticLabel;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final strings = SyzygyThemeProvider.stringsOf(context);
    final clamped = progress.clamp(0.0, 1.0);

    return Semantics(
      label: semanticLabel ?? strings.progress,
      value: strings.percent((clamped * 100).round()),
      excludeSemantics: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(theme.radius.full),
        child: LinearProgressIndicator(
          value: clamped,
          backgroundColor: theme.colors.border,
          color: theme.colors.primary,
          minHeight: 8,
        ),
      ),
    );
  }
}
