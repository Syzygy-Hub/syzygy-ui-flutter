import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A password input field with a show/hide visibility toggle. The keyboard's
/// autocorrection, suggestions and automatic capitals are always off.
class SecureInput extends StatefulWidget {
  const SecureInput({
    super.key,
    required this.label,
    this.controller,
    this.hintText,
    this.errorText,
    this.enabled = true,
    this.onChanged,
    this.autofillHints = const [AutofillHints.password],
    this.decoration,
    this.theme,
  });

  final String label;
  final TextEditingController? controller;
  final String? hintText;
  final String? errorText;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final Iterable<String>? autofillHints;
  final InputDecoration? decoration;
  final SyzygyTheme? theme;

  @override
  State<SecureInput> createState() => _SecureInputState();
}

class _SecureInputState extends State<SecureInput> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme ?? SyzygyThemeProvider.of(context);
    final strings = SyzygyThemeProvider.stringsOf(context);

    return LabeledField(
      theme: theme,
      label: widget.label,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: TextFormField(
          controller: widget.controller,
          enabled: widget.enabled,
          obscureText: _obscure,
          // Also when shown: the keyboard must not change, suggest or learn it.
          autocorrect: false,
          enableSuggestions: false,
          textCapitalization: TextCapitalization.none,
          autofillHints: widget.enabled ? widget.autofillHints : null,
          onChanged: widget.onChanged,
          style: inputTextStyle(theme, enabled: widget.enabled),
          decoration:
              widget.decoration ??
              inputDecoration(
                theme,
                hintText: widget.hintText,
                errorText: widget.errorText,
                suffixIcon: IconButton(
                  tooltip: _obscure
                      ? strings.showPassword
                      : strings.hidePassword,
                  color: theme.colors.textSecondary,
                  onPressed: widget.enabled
                      ? () => setState(() => _obscure = !_obscure)
                      : null,
                  icon: Icon(
                    _obscure
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
        ),
      ),
    );
  }
}
