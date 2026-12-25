import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';
import 'button_support.dart';

/// A medium-emphasis outlined button.
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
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
        child: OutlinedButton(
          onPressed: onPressed,
          style:
              style ??
              buttonShape(theme)
                  .merge(
                    OutlinedButton.styleFrom(
                      foregroundColor: c.primary,
                      disabledForegroundColor: c.textSecondary,
                    ),
                  )
                  .copyWith(
                    side: WidgetStatePropertyAll(
                      BorderSide(
                        color: onPressed == null ? c.disabled : c.primary,
                      ),
                    ),
                  ),
          child: buttonContent(theme, label: label, icon: icon),
        ),
      ),
    );
  }
}
