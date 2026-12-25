import 'package:flutter/material.dart' as material;
import 'package:flutter/material.dart' hide SnackBar;

import '../../theme/theme.dart';

/// Builds a themed `SnackBar` to pass to
/// `ScaffoldMessenger.of(context).showSnackBar(...)`. It uses the inverse
/// surface, so it stands out in both light and dark.
class AppSnackbar {
  AppSnackbar._();

  static material.SnackBar build(
    BuildContext context, {
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
    SyzygyTheme? theme,
  }) {
    final t = theme ?? SyzygyThemeProvider.of(context);
    final colors = t.colors;

    return material.SnackBar(
      content: Text(
        message,
        style: t.typography.subheadline.copyWith(color: colors.textInverse),
      ),
      backgroundColor: colors.textPrimary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(t.radius.md),
      ),
      behavior: SnackBarBehavior.floating,
      action: (actionLabel != null && onAction != null)
          ? SnackBarAction(
              label: actionLabel,
              textColor: colors.primaryMuted,
              onPressed: onAction,
            )
          : null,
    );
  }
}
