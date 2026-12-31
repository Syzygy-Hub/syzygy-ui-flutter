import 'package:flutter/material.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart'
    show AnalyticsProvider, LoggerProtocol;

import '../../theme/component_support.dart';
import '../../theme/theme.dart';
import '../../utils/tracking.dart';

/// A tappable icon-only button with a 48dp touch target.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.color,
    this.style,
    this.theme,
    this.trackingName,
    this.logger,
    this.analytics,
  });

  final IconData icon;
  final VoidCallback? onPressed;

  /// Required so screen readers can describe an icon-only control.
  final String semanticLabel;
  final Color? color;
  final ButtonStyle? style;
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
        enabled: onPressed != null,
        label: semanticLabel,
        onTap: tap,
        excludeSemantics: true,
        child: IconButton(
          onPressed: tap,
          tooltip: semanticLabel,
          icon: Icon(icon),
          color: color ?? theme.colors.onSurface,
          disabledColor: theme.colors.textDisabled,
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          style: style,
        ),
      ),
    );
  }
}
