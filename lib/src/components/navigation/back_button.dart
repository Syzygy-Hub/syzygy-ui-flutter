import 'package:flutter/material.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart'
    show AnalyticsProvider, LoggerProtocol;

import '../../theme/theme.dart';
import '../buttons/icon_button.dart';

/// A back button, defaulting to [Navigator.maybePop].
class AppBackButton extends StatelessWidget {
  const AppBackButton({
    super.key,
    this.onPressed,
    this.style,
    this.semanticLabel,
    this.theme,
    this.trackingName,
    this.logger,
    this.analytics,
  });

  final VoidCallback? onPressed;
  final ButtonStyle? style;
  final String? semanticLabel;
  final SyzygyTheme? theme;

  /// Recorded on a tap as `button` in the log and the `button_tap` event.
  /// Without it nothing is recorded.
  final String? trackingName;
  final LoggerProtocol? logger;
  final AnalyticsProvider? analytics;

  @override
  Widget build(BuildContext context) => AppIconButton(
    icon: Icons.arrow_back,
    semanticLabel: semanticLabel ?? SyzygyThemeProvider.stringsOf(context).back,
    onPressed: onPressed ?? () => Navigator.of(context).maybePop(),
    style: style,
    theme: theme,
    trackingName: trackingName,
    logger: logger,
    analytics: analytics,
  );
}
