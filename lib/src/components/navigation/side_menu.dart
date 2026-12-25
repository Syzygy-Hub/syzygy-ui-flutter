import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// Material's [Drawer] in Syzygy colors, for `Scaffold(drawer: ...)`.
class SideMenu extends StatelessWidget {
  const SideMenu({super.key, required this.child, this.theme});

  final Widget child;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return themed(
      theme,
      Drawer(
        backgroundColor: theme.colors.surface,
        child: DefaultTextStyle.merge(
          style: inputTextStyle(theme),
          child: child,
        ),
      ),
    );
  }
}
