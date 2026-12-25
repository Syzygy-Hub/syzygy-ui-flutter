import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A tappable icon-only button with a 48dp touch target.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.color,
    this.style,
    this.theme,
  });

  final IconData icon;
  final VoidCallback? onPressed;

  /// Required so screen readers can describe an icon-only control.
  final String semanticLabel;
  final Color? color;
  final ButtonStyle? style;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return themed(
      theme,
      Semantics(
        container: true,
        button: true,
        enabled: onPressed != null,
        label: semanticLabel,
        onTap: onPressed,
        excludeSemantics: true,
        child: IconButton(
          onPressed: onPressed,
          tooltip: semanticLabel,
          icon: Icon(icon),
          color: color ?? theme.colors.onSurface,
          disabledColor: theme.colors.textDisabled,
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          style: style,
        ),
      ),
    );
  }
}
