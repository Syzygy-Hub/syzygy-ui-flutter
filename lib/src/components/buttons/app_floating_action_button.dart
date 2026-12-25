import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A themed floating action button.
class AppFloatingActionButton extends StatelessWidget {
  const AppFloatingActionButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.theme,
  });

  final IconData icon;
  final VoidCallback onPressed;

  /// Required so screen readers can describe the button.
  final String semanticLabel;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return themed(
      theme,
      Semantics(
        container: true,
        button: true,
        label: semanticLabel,
        onTap: onPressed,
        excludeSemantics: true,
        child: FloatingActionButton(
          onPressed: onPressed,
          backgroundColor: theme.colors.primary,
          foregroundColor: theme.colors.onPrimary,
          tooltip: semanticLabel,
          child: Icon(icon),
        ),
      ),
    );
  }
}
