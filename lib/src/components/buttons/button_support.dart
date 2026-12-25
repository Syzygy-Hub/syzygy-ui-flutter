// Internal. Shared by the text buttons.
import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

Widget buttonContent(
  SyzygyTheme theme, {
  required String label,
  IconData? icon,
  bool isLoading = false,
  Color? spinnerColor,
}) {
  if (isLoading) {
    return SizedBox(
      height: theme.spacing.md,
      width: theme.spacing.md,
      child: CircularProgressIndicator(strokeWidth: 2, color: spinnerColor),
    );
  }
  return Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      if (icon != null) ...[
        Icon(icon, size: 18),
        SizedBox(width: theme.spacing.sm),
      ],
      Flexible(child: Text(label, textAlign: TextAlign.center)),
    ],
  );
}

/// Replaces the button's own semantics when the announced text differs from
/// the visible one.
Widget buttonSemantics({
  required String label,
  required String? semanticLabel,
  required bool isLoading,
  required String loadingText,
  required VoidCallback? onPressed,
  required Widget child,
}) {
  if (semanticLabel == null && !isLoading) return child;
  return Semantics(
    container: true,
    button: true,
    enabled: onPressed != null && !isLoading,
    label: semanticLabel ?? label,
    value: isLoading ? loadingText : null,
    onTap: isLoading ? null : onPressed,
    excludeSemantics: true,
    child: child,
  );
}

/// Layout and label style. Merge the colors into this, not the reverse:
/// `styleFrom` sets a text style property even when none is given.
ButtonStyle buttonShape(SyzygyTheme theme) => ButtonStyle(
  minimumSize: WidgetStatePropertyAll(Size(48, theme.spacing.xxl)),
  padding: WidgetStatePropertyAll(
    EdgeInsets.symmetric(
      horizontal: theme.spacing.md,
      vertical: theme.spacing.sm,
    ),
  ),
  shape: WidgetStatePropertyAll(
    RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(theme.radius.md),
    ),
  ),
  textStyle: WidgetStatePropertyAll(
    withFont(
      theme,
      theme.typography.subheadline.copyWith(fontWeight: FontWeight.w600),
    ),
  ),
);
