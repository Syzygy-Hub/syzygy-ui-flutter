import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A labeled text field with optional error state and character counter.
class TextInput extends StatelessWidget {
  const TextInput({
    super.key,
    required this.label,
    this.controller,
    this.hintText,
    this.errorText,
    this.maxLength,
    this.keyboardType,
    this.autofillHints,
    this.obscureText = false,
    this.autocorrect = true,
    this.enabled = true,
    this.onChanged,
    this.decoration,
    this.theme,
  });

  final String label;
  final TextEditingController? controller;
  final String? hintText;
  final String? errorText;
  final int? maxLength;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;
  final bool obscureText;

  /// Whether the keyboard may correct the text. Turn it off for names, codes
  /// and addresses.
  final bool autocorrect;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final InputDecoration? decoration;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return LabeledField(
      theme: theme,
      label: label,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: TextFormField(
          controller: controller,
          enabled: enabled,
          obscureText: obscureText,
          autocorrect: autocorrect,
          keyboardType: keyboardType,
          autofillHints: enabled ? autofillHints : null,
          maxLength: maxLength,
          onChanged: onChanged,
          style: inputTextStyle(theme, enabled: enabled),
          buildCounter: maxLength == null
              ? null
              : (
                  context, {
                  required currentLength,
                  required isFocused,
                  required maxLength,
                }) {
                  return Text(
                    '$currentLength/$maxLength',
                    style: theme.typography.footnote.copyWith(
                      color: theme.colors.textSecondary,
                    ),
                  );
                },
          decoration:
              decoration ??
              inputDecoration(theme, hintText: hintText, errorText: errorText),
        ),
      ),
    );
  }
}
