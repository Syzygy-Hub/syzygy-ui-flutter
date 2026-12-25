import 'package:flutter/material.dart';

import '../../theme/syzygy_theme_provider.dart' show syzygyRouteScope;
import '../../theme/theme.dart';

/// Semantic variants for [ToastView].
enum ToastVariant { success, warning, error }

/// A success, warning or error toast, shown with [ToastView.show].
class ToastView extends StatelessWidget {
  const ToastView({
    super.key,
    required this.message,
    required this.variant,
    this.decoration,
    this.theme,
  });

  final String message;
  final ToastVariant variant;
  final BoxDecoration? decoration;
  final SyzygyTheme? theme;

  static void show(
    BuildContext context, {
    required String message,
    ToastVariant variant = ToastVariant.success,
    Duration duration = const Duration(seconds: 3),
    SyzygyTheme? theme,
  }) {
    final t = theme ?? SyzygyThemeProvider.of(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: syzygyRouteScope(
          context,
          ToastView(message: message, variant: variant, theme: t),
        ),
        backgroundColor: switch (variant) {
          ToastVariant.success => t.colors.success,
          ToastVariant.warning => t.colors.warning,
          ToastVariant.error => t.colors.error,
        },
        duration: duration,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(t.radius.md),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final (foreground, icon) = switch (variant) {
      ToastVariant.success => (
        theme.colors.onSuccess,
        Icons.check_circle_outline,
      ),
      ToastVariant.warning => (
        theme.colors.onWarning,
        Icons.warning_amber_outlined,
      ),
      ToastVariant.error => (theme.colors.onError, Icons.error_outline),
    };

    return Semantics(
      container: true,
      liveRegion: true,
      label: message,
      excludeSemantics: true,
      child: Container(
        decoration: decoration,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: foreground, size: 20),
            SizedBox(width: theme.spacing.sm),
            Flexible(
              child: Text(
                message,
                style: theme.typography.subheadline.copyWith(color: foreground),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
