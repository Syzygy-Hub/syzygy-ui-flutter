import 'package:flutter/material.dart';

import '../../theme/theme.dart';

/// A circular indicator: determinate with [progress] (0.0 to 1.0),
/// indeterminate without.
class CircularProgress extends StatelessWidget {
  const CircularProgress({
    super.key,
    this.progress,
    this.semanticLabel,
    this.theme,
  });

  final double? progress;
  final String? semanticLabel;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final strings = SyzygyThemeProvider.stringsOf(context);
    final value = progress?.clamp(0.0, 1.0);

    return Semantics(
      label:
          semanticLabel ?? (value == null ? strings.loading : strings.progress),
      value: value == null ? null : strings.percent((value * 100).round()),
      excludeSemantics: true,
      child: CircularProgressIndicator(
        value: value,
        color: theme.colors.primary,
        backgroundColor: theme.colors.border,
      ),
    );
  }
}
