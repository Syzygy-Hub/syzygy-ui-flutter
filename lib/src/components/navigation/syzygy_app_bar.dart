import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A top bar with a centered title, usable as `Scaffold(appBar: ...)`.
class SyzygyAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SyzygyAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.theme,
  });

  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final SyzygyTheme? theme;

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return themed(
      theme,
      Material(
        color: theme.colors.surface,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: theme.colors.border)),
          ),
          child: SafeArea(
            bottom: false,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 56, maxHeight: 56),
              // The bar has a fixed slot in Scaffold, so large text is capped
              // the way Material's own AppBar caps it.
              child: MediaQuery.withClampedTextScaling(
                maxScaleFactor: 1.34,
                child: NavigationToolbar(
                  leading: leading,
                  middle: Semantics(
                    header: true,
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.typography.headline.copyWith(
                        color: theme.colors.onSurface,
                      ),
                    ),
                  ),
                  trailing: actions == null
                      ? null
                      : Row(mainAxisSize: MainAxisSize.min, children: actions!),
                  centerMiddle: true,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
