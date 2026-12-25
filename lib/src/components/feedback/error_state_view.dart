import 'package:flutter/material.dart';

import '../../theme/theme.dart';
import '../buttons/primary_button.dart';

/// An icon, title, subtitle and retry action for error states.
class ErrorStateView extends StatelessWidget {
  const ErrorStateView({
    super.key,
    required this.title,
    this.subtitle,
    this.retryLabel,
    required this.onRetryPressed,
    this.icon = Icons.error_outline,
    this.theme,
  });

  final String title;
  final String? subtitle;
  final String? retryLabel;
  final VoidCallback onRetryPressed;
  final IconData icon;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return Padding(
      padding: EdgeInsets.all(theme.spacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ExcludeSemantics(
            child: Icon(icon, size: 48, color: theme.colors.destructive),
          ),
          SizedBox(height: theme.spacing.md),
          Semantics(
            header: true,
            child: Text(
              title,
              style: theme.typography.headline.copyWith(
                color: theme.colors.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          if (subtitle != null) ...[
            SizedBox(height: theme.spacing.xs),
            Text(
              subtitle!,
              style: theme.typography.subheadline.copyWith(
                color: theme.colors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
          SizedBox(height: theme.spacing.lg),
          PrimaryButton(
            label: retryLabel ?? SyzygyThemeProvider.stringsOf(context).retry,
            onPressed: onRetryPressed,
            theme: theme,
          ),
        ],
      ),
    );
  }
}
