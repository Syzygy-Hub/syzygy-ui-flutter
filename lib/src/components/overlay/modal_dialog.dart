import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/syzygy_theme_provider.dart' show syzygyRouteScope;
import '../../theme/theme.dart';

/// A centered dialog card over a translucent scrim.
class ModalDialog extends StatelessWidget {
  const ModalDialog({super.key, required this.child, this.theme});

  final Widget child;
  final SyzygyTheme? theme;

  static Future<T?> show<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    SyzygyTheme? theme,
    bool barrierDismissible = true,
  }) {
    final resolved = theme ?? SyzygyThemeProvider.of(context);
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: resolved.colors.barrier,
      builder: (_) => syzygyRouteScope(
        context,
        ModalDialog(
          theme: theme,
          child: Builder(builder: builder),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return themed(
      theme,
      Dialog(
        backgroundColor: theme.colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(theme.radius.lg),
        ),
        child: DefaultTextStyle.merge(
          style: theme.typography.subheadline.copyWith(
            color: theme.colors.onSurface,
          ),
          child: Padding(
            padding: EdgeInsets.all(theme.spacing.lg),
            child: child,
          ),
        ),
      ),
    );
  }
}
