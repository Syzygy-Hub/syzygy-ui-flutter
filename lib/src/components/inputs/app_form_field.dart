import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// Wraps any input with a [label] and an [error] or [helperText]. Named
/// `AppFormField` to avoid colliding with Flutter's own `FormField<T>`.
class AppFormField extends StatelessWidget {
  const AppFormField({
    super.key,
    required this.label,
    required this.child,
    this.error,
    this.helperText,
    this.theme,
  });

  final String label;
  final Widget child;
  final String? error;
  final String? helperText;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final hasError = error != null && error!.isNotEmpty;
    final note = hasError ? error! : helperText ?? '';

    return themed(
      theme,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: fieldLabelStyle(theme)),
          SizedBox(height: theme.spacing.xs),
          child,
          if (note.isNotEmpty) ...[
            SizedBox(height: theme.spacing.xxs),
            Semantics(
              liveRegion: hasError,
              child: Text(
                note,
                style: theme.typography.footnote.copyWith(
                  color: hasError
                      ? theme.colors.error
                      : theme.colors.textSecondary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
