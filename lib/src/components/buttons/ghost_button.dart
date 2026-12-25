import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';
import 'button_support.dart';

/// A low-emphasis, text-only button.
class GhostButton extends StatelessWidget {
  const GhostButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.style,
    this.semanticLabel,
    this.theme,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final ButtonStyle? style;
  final String? semanticLabel;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final c = theme.colors;

    return themed(
      theme,
      buttonSemantics(
        label: label,
        semanticLabel: semanticLabel,
        isLoading: false,
        loadingText: SyzygyThemeProvider.stringsOf(context).loading,
        onPressed: onPressed,
        child: TextButton(
          onPressed: onPressed,
          style:
              style ??
              buttonShape(theme).merge(
                TextButton.styleFrom(
                  foregroundColor: c.primary,
                  disabledForegroundColor: c.textSecondary,
                ),
              ),
          child: buttonContent(theme, label: label, icon: icon),
        ),
      ),
    );
  }
}
