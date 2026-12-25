import 'package:flutter/material.dart';

import '../../theme/theme.dart';
import '../buttons/icon_button.dart';

/// A back button, defaulting to [Navigator.maybePop].
class AppBackButton extends StatelessWidget {
  const AppBackButton({
    super.key,
    this.onPressed,
    this.style,
    this.semanticLabel,
    this.theme,
  });

  final VoidCallback? onPressed;
  final ButtonStyle? style;
  final String? semanticLabel;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) => AppIconButton(
    icon: Icons.arrow_back,
    semanticLabel: semanticLabel ?? SyzygyThemeProvider.stringsOf(context).back,
    onPressed: onPressed ?? () => Navigator.of(context).maybePop(),
    style: style,
    theme: theme,
  );
}
