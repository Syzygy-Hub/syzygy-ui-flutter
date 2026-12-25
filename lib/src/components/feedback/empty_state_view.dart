import 'package:flutter/material.dart';

import '../../theme/theme.dart';
import '../buttons/primary_button.dart';

/// A placeholder for empty lists or missing content, with an optional action.
class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.ctaLabel,
    this.onCtaPressed,
    this.decoration,
    this.theme,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final String? ctaLabel;
  final VoidCallback? onCtaPressed;
  final BoxDecoration? decoration;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return Container(
      decoration: decoration,
      padding: EdgeInsets.all(theme.spacing.lg),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ExcludeSemantics(
            child: Icon(icon, size: 48, color: theme.colors.secondary),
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
          if (ctaLabel != null && onCtaPressed != null) ...[
            SizedBox(height: theme.spacing.lg),
            PrimaryButton(
              label: ctaLabel!,
              onPressed: onCtaPressed,
              theme: theme,
            ),
          ],
        ],
      ),
    );
  }
}
