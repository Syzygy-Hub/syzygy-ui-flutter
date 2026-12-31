import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A section title with an optional trailing text action.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onActionPressed,
    this.theme,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onActionPressed;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    final heading = Semantics(
      header: true,
      child: Text(
        title,
        style: theme.typography.headline.copyWith(
          color: theme.colors.onSurface,
        ),
      ),
    );
    final action = actionLabel != null && onActionPressed != null
        ? TextButton(
            onPressed: onActionPressed,
            style: TextButton.styleFrom(
              foregroundColor: theme.colors.primary,
              minimumSize: const Size(48, 48),
            ),
            child: Text(actionLabel!),
          )
        : null;
    // Side by side, large text leaves no room for the title.
    final stacked =
        action != null && MediaQuery.textScalerOf(context).scale(1) >= 1.5;

    return themed(
      theme,
      Material(
        type: MaterialType.transparency,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: theme.spacing.md),
            child: stacked
                ? SizedBox(
                    width: double.infinity,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [heading, action],
                    ),
                  )
                : Row(
                    children: [
                      Expanded(child: heading),
                      ?action,
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
