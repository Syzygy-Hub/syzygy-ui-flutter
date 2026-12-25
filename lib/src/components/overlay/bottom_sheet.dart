import 'package:flutter/material.dart' hide BottomSheet;

import '../../theme/component_support.dart';
import '../../theme/syzygy_theme_provider.dart' show syzygyRouteScope;
import '../../theme/theme.dart';

/// A bottom sheet with a grab handle over a translucent scrim.
class BottomSheet extends StatelessWidget {
  const BottomSheet({super.key, required this.child, this.theme});

  final Widget child;
  final SyzygyTheme? theme;

  static Future<T?> show<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    SyzygyTheme? theme,
    bool isScrollControlled = false,
  }) {
    final resolved = theme ?? SyzygyThemeProvider.of(context);
    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      useSafeArea: true,
      backgroundColor: resolved.colors.surface,
      barrierColor: resolved.colors.barrier,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(resolved.radius.lg),
        ),
      ),
      builder: (_) => syzygyRouteScope(
        context,
        BottomSheet(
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
      Material(
        color: theme.colors.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(theme.radius.lg),
        ),
        child: DefaultTextStyle.merge(
          style: theme.typography.subheadline.copyWith(
            color: theme.colors.onSurface,
          ),
          child: Padding(
            padding: EdgeInsets.all(theme.spacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ExcludeSemantics(
                  child: Container(
                    width: 36,
                    height: 4,
                    margin: EdgeInsets.only(bottom: theme.spacing.md),
                    decoration: BoxDecoration(
                      color: theme.colors.border,
                      borderRadius: BorderRadius.circular(theme.radius.full),
                    ),
                  ),
                ),
                Flexible(child: child),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
