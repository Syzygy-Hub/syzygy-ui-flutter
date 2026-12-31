import 'package:flutter/material.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart'
    show AnalyticsProvider, LoggerProtocol;

import '../../theme/component_support.dart';
import '../../theme/theme.dart';
import '../../utils/tracking.dart';

/// A themed floating action button.
class AppFloatingActionButton extends StatelessWidget {
  const AppFloatingActionButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.theme,
    this.trackingName,
    this.logger,
    this.analytics,
  });

  final IconData icon;
  final VoidCallback onPressed;

  /// Required so screen readers can describe the button.
  final String semanticLabel;
  final SyzygyTheme? theme;

  /// Recorded on a tap as `button` in the log and the `button_tap` event.
  /// Without it nothing is recorded.
  final String? trackingName;
  final LoggerProtocol? logger;
  final AnalyticsProvider? analytics;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    final tap = trackedTap(
      onPressed,
      name: trackingName,
      logger: logger,
      analytics: analytics,
    );

    return themed(
      theme,
      Semantics(
        container: true,
        button: true,
        label: semanticLabel,
        onTap: tap,
        excludeSemantics: true,
        child: FloatingActionButton(
          onPressed: tap,
          backgroundColor: theme.colors.primary,
          foregroundColor: theme.colors.onPrimary,
          tooltip: semanticLabel,
          child: Icon(icon),
        ),
      ),
    );
  }
}
