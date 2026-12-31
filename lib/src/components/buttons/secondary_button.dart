import 'package:flutter/material.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart'
    show AnalyticsProvider, LoggerProtocol;

import '../../theme/component_support.dart';
import '../../theme/theme.dart';
import '../../utils/tracking.dart';
import 'button_support.dart';

/// A medium-emphasis outlined button.
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.style,
    this.semanticLabel,
    this.theme,
    this.trackingName,
    this.logger,
    this.analytics,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final ButtonStyle? style;
  final String? semanticLabel;
  final SyzygyTheme? theme;

  /// Recorded on a tap as `button` in the log and the `button_tap` event.
  /// Without it nothing is recorded.
  final String? trackingName;
  final LoggerProtocol? logger;
  final AnalyticsProvider? analytics;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final c = theme.colors;

    final tap = trackedTap(
      onPressed,
      name: trackingName,
      logger: logger,
      analytics: analytics,
    );

    return themed(
      theme,
      buttonSemantics(
        label: label,
        semanticLabel: semanticLabel,
        isLoading: false,
        loadingText: SyzygyThemeProvider.stringsOf(context).loading,
        onPressed: tap,
        child: OutlinedButton(
          onPressed: tap,
          style:
              style ??
              buttonShape(theme)
                  .merge(
                    OutlinedButton.styleFrom(
                      foregroundColor: c.primary,
                      disabledForegroundColor: c.textSecondary,
                    ),
                  )
                  .copyWith(
                    side: WidgetStatePropertyAll(
                      BorderSide(
                        color: onPressed == null ? c.disabled : c.primary,
                      ),
                    ),
                  ),
          child: buttonContent(theme, label: label, icon: icon),
        ),
      ),
    );
  }
}
