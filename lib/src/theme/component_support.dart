// Internal helpers shared by the components. Not exported.
import 'package:flutter/material.dart';

import 'syzygy_theme.dart';

/// Applies [theme]'s Material equivalent to [child], so wrapped Material
/// widgets use Syzygy colors with or without a provider.
Widget themed(SyzygyTheme theme, Widget child) =>
    Theme(data: theme.toThemeData(), child: child);

/// [style] with the theme's font family. Needed wherever a style replaces the
/// ambient text style instead of merging with it.
TextStyle withFont(SyzygyTheme theme, TextStyle style) {
  final base = theme.toThemeData().textTheme.bodyMedium;
  return TextStyle(
    fontFamily: base?.fontFamily,
    fontFamilyFallback: base?.fontFamilyFallback,
  ).merge(style);
}

/// [duration], or zero when the user asked for reduced motion.
Duration motion(BuildContext context, Duration duration) =>
    reduceMotion(context) ? Duration.zero : duration;

bool reduceMotion(BuildContext context) =>
    MediaQuery.maybeDisableAnimationsOf(context) ?? false;

/// The standard outlined decoration for text-like inputs.
InputDecoration inputDecoration(
  SyzygyTheme theme, {
  String? hintText,
  String? errorText,
  Widget? prefixIcon,
  Widget? suffixIcon,
}) {
  final c = theme.colors;
  final hasError = errorText != null && errorText.isNotEmpty;
  OutlineInputBorder border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(theme.radius.md),
        borderSide: BorderSide(color: color, width: width),
      );
  return InputDecoration(
    hintText: hintText,
    hintStyle: theme.typography.subheadline.copyWith(color: c.textSecondary),
    errorText: errorText,
    errorStyle: theme.typography.footnote.copyWith(color: c.error),
    errorMaxLines: 3,
    filled: true,
    fillColor: c.surface,
    prefixIcon: prefixIcon,
    suffixIcon: suffixIcon,
    contentPadding: EdgeInsets.symmetric(
      horizontal: theme.spacing.md,
      vertical: theme.spacing.sm,
    ),
    border: border(c.border),
    enabledBorder: border(hasError ? c.error : c.border),
    disabledBorder: border(c.disabled),
    focusedBorder: border(hasError ? c.error : c.focus, 2),
    errorBorder: border(c.error),
    focusedErrorBorder: border(c.error, 2),
  );
}

/// Text style for the content of an input; stays readable when disabled.
TextStyle inputTextStyle(SyzygyTheme theme, {bool enabled = true}) => withFont(
  theme,
  theme.typography.subheadline.copyWith(
    color: enabled ? theme.colors.onSurface : theme.colors.textSecondary,
  ),
);

/// A visible label above an input, announced as part of the input.
class LabeledField extends StatelessWidget {
  const LabeledField({
    super.key,
    required this.theme,
    required this.label,
    required this.child,
  });

  final SyzygyTheme theme;
  final String? label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final text = label;
    if (text == null) return themed(theme, child);
    return themed(
      theme,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ExcludeSemantics(child: Text(text, style: fieldLabelStyle(theme))),
          SizedBox(height: theme.spacing.xs),
          Semantics(label: text, child: child),
        ],
      ),
    );
  }
}

TextStyle fieldLabelStyle(SyzygyTheme theme) => theme.typography.subheadline
    .copyWith(fontWeight: FontWeight.w600, color: theme.colors.onSurface);
