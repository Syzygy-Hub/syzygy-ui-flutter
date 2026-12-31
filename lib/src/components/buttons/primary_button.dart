import 'package:flutter/material.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart'
    show AnalyticsProvider, LoggerProtocol;

import '../../theme/component_support.dart';
import '../../theme/theme.dart';
import '../../utils/tracking.dart';
import 'button_support.dart';

/// A filled button for the primary action. With [isLoading] it shows a spinner
/// and is disabled.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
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
  final bool isLoading;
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
        isLoading: isLoading,
        loadingText: SyzygyThemeProvider.stringsOf(context).loading,
        onPressed: tap,
        child: ElevatedButton(
          onPressed: isLoading ? null : tap,
          style:
              style ??
              buttonShape(theme).merge(
                ElevatedButton.styleFrom(
                  backgroundColor: c.primary,
                  foregroundColor: c.onPrimary,
                  disabledBackgroundColor: c.disabled,
                  disabledForegroundColor: c.onDisabled,
                ),
              ),
          child: buttonContent(
            theme,
            label: label,
            isLoading: isLoading,
            spinnerColor: c.onDisabled,
            icon: icon,
          ),
        ),
      ),
    );
  }
}
