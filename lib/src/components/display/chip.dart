import 'package:flutter/material.dart' hide Chip;

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A compact tag with an optional remove button.
class Chip extends StatelessWidget {
  const Chip({super.key, required this.text, this.onRemove, this.theme});

  final String text;
  final VoidCallback? onRemove;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final removable = onRemove != null;

    return themed(
      theme,
      Material(
        color: theme.colors.surface,
        shape: StadiumBorder(side: BorderSide(color: theme.colors.border)),
        child: Padding(
          padding: EdgeInsets.only(
            left: theme.spacing.sm,
            right: removable ? 0 : theme.spacing.sm,
            top: removable ? 0 : theme.spacing.xs,
            bottom: removable ? 0 : theme.spacing.xs,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  text,
                  style: theme.typography.footnote.copyWith(
                    color: theme.colors.onSurface,
                  ),
                ),
              ),
              if (removable)
                IconButton(
                  tooltip: SyzygyThemeProvider.stringsOf(
                    context,
                  ).removeTag(text),
                  onPressed: onRemove,
                  constraints: const BoxConstraints(
                    minWidth: 48,
                    minHeight: 48,
                  ),
                  icon: Icon(
                    Icons.close,
                    size: 14,
                    color: theme.colors.secondary,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
