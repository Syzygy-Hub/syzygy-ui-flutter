import 'package:flutter/material.dart';

import '../../theme/theme.dart';

/// Trend direction for [StatsCard].
enum TrendDirection { up, down, neutral }

/// A card with a label, a large value and an optional trend.
class StatsCard extends StatelessWidget {
  const StatsCard({
    super.key,
    required this.label,
    required this.value,
    this.trend,
    this.trendValue,
    this.theme,
  });

  final String label;
  final String value;
  final TrendDirection? trend;
  final String? trendValue;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final strings = SyzygyThemeProvider.stringsOf(context);
    final c = theme.colors;
    final (color, icon, direction) = switch (trend) {
      TrendDirection.up => (c.success, Icons.arrow_upward, strings.trendUp),
      TrendDirection.down => (c.error, Icons.arrow_downward, strings.trendDown),
      _ => (c.textSecondary, Icons.remove, strings.trendNeutral),
    };

    return MergeSemantics(
      child: Container(
        padding: EdgeInsets.all(theme.spacing.md),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(theme.radius.md),
          border: Border.all(color: c.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: theme.typography.footnote.copyWith(color: c.textSecondary),
            ),
            SizedBox(height: theme.spacing.xxs),
            Text(
              value,
              style: theme.typography.display.copyWith(color: c.onSurface),
            ),
            if (trend != null && trendValue != null) ...[
              SizedBox(height: theme.spacing.xxs),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 14, color: color, semanticLabel: direction),
                  SizedBox(width: theme.spacing.xxs),
                  Flexible(
                    child: Text(
                      trendValue!,
                      style: theme.typography.footnote.copyWith(color: color),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
