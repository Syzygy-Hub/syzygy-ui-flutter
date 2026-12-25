import 'package:flutter/material.dart';

import '../../theme/theme.dart';

/// Variant styling for [InlineAlert].
enum AlertVariant { info, success, warning, error }

/// An inline status banner.
class InlineAlert extends StatelessWidget {
  const InlineAlert({
    super.key,
    required this.message,
    required this.variant,
    this.theme,
  });

  final String message;
  final AlertVariant variant;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final c = theme.colors;
    final (background, foreground, icon) = switch (variant) {
      AlertVariant.info => (c.primaryMuted, c.primary, Icons.info_outline),
      AlertVariant.success => (
        c.successMuted,
        c.success,
        Icons.check_circle_outline,
      ),
      AlertVariant.warning => (
        c.warningMuted,
        c.warning,
        Icons.warning_amber_outlined,
      ),
      AlertVariant.error => (c.destructiveMuted, c.error, Icons.error_outline),
    };

    return Semantics(
      container: true,
      liveRegion: true,
      label: message,
      excludeSemantics: true,
      child: Container(
        padding: EdgeInsets.all(theme.spacing.sm),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(theme.radius.md),
        ),
        child: Row(
          children: [
            Icon(icon, color: foreground, size: 20),
            SizedBox(width: theme.spacing.sm),
            Expanded(
              // Body text uses the text color: it stays readable on every
              // muted background, and the icon carries the variant.
              child: Text(
                message,
                style: theme.typography.subheadline.copyWith(
                  color: c.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
