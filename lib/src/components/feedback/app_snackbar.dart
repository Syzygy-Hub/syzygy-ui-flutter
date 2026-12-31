import 'package:flutter/material.dart' as material;
import 'package:flutter/material.dart' hide SnackBar;

import '../../theme/theme.dart';

/// Builds a themed `SnackBar` to pass to
/// `ScaffoldMessenger.of(context).showSnackBar(...)`. It uses the inverse
/// surface, so it stands out in both light and dark.
///
/// It closes after its duration, also with an action. With a screen reader on,
/// one with an action stays until it is used or dismissed.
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

    return _TimedSnackBar(
      persist:
          actionLabel != null &&
          onAction != null &&
          (MediaQuery.maybeAccessibleNavigationOf(context) ?? false),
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

/// From Flutter 3.38 a `SnackBar` with an action stays open unless `persist` is
/// false. Older versions have no such parameter, so the getter is overridden.
class _TimedSnackBar extends material.SnackBar {
  const _TimedSnackBar({
    required this.persist,
    required super.content,
    super.backgroundColor,
    super.shape,
    super.behavior,
    super.action,
  });

  // ignore: annotate_overrides, overridden_fields
  final bool persist;
}
