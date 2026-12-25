import 'package:flutter/material.dart';

import '../../theme/theme.dart';

enum _Strength { weak, fair, strong, veryStrong }

/// Rates a password from its length and character variety and shows a
/// four-segment bar with a label.
class PasswordStrengthIndicator extends StatelessWidget {
  const PasswordStrengthIndicator({
    super.key,
    required this.password,
    this.theme,
  });

  final String password;
  final SyzygyTheme? theme;

  _Strength get _strength {
    if (password.isEmpty) return _Strength.weak;

    var classes = 0;
    if (password.contains(RegExp(r'[a-z]'))) classes++;
    if (password.contains(RegExp(r'[A-Z]'))) classes++;
    if (password.contains(RegExp(r'[0-9]'))) classes++;
    if (password.contains(RegExp(r'[^a-zA-Z0-9]'))) classes++;

    var score = 0;
    if (password.length >= 8) score++;
    if (password.length >= 12) score++;
    if (classes >= 2) score++;
    if (classes >= 3) score++;
    if (classes >= 4) score++;

    if (score <= 1) return _Strength.weak;
    if (score <= 2) return _Strength.fair;
    if (score <= 3) return _Strength.strong;
    return _Strength.veryStrong;
  }

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final strings = SyzygyThemeProvider.stringsOf(context);
    final (filled, color, label) = switch (_strength) {
      _Strength.weak => (1, theme.colors.error, strings.passwordWeak),
      _Strength.fair => (2, theme.colors.warning, strings.passwordFair),
      _Strength.strong => (3, theme.colors.success, strings.passwordStrong),
      _Strength.veryStrong => (
        4,
        theme.colors.primary,
        strings.passwordVeryStrong,
      ),
    };

    return Semantics(
      label: strings.passwordStrength(label),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: List.generate(4, (index) {
              return Expanded(
                child: Container(
                  height: 4,
                  margin: EdgeInsets.only(
                    right: index == 3 ? 0 : theme.spacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: index < filled ? color : theme.colors.border,
                    borderRadius: BorderRadius.circular(theme.radius.xs),
                  ),
                ),
              );
            }),
          ),
          SizedBox(height: theme.spacing.xxs),
          Text(label, style: theme.typography.footnote.copyWith(color: color)),
        ],
      ),
    );
  }
}
