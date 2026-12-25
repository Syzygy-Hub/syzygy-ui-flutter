import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A labeled multi-line text field.
class TextArea extends StatelessWidget {
  const TextArea({
    super.key,
    required this.label,
    this.controller,
    this.hintText,
    this.errorText,
    this.minLines = 3,
    this.maxLines = 6,
    this.enabled = true,
    this.onChanged,
    this.theme,
  });

  final String label;
  final TextEditingController? controller;
  final String? hintText;
  final String? errorText;
  final int minLines;
  final int maxLines;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return LabeledField(
      theme: theme,
      label: label,
      child: TextFormField(
        controller: controller,
        enabled: enabled,
        minLines: minLines,
        maxLines: maxLines,
        onChanged: onChanged,
        style: inputTextStyle(theme, enabled: enabled),
        decoration: inputDecoration(
          theme,
          hintText: hintText,
          errorText: errorText,
        ),
      ),
    );
  }
}
