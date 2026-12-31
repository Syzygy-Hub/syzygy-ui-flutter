import 'package:flutter/material.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart';

import '../../theme/theme.dart';
import '../../utils/form_validation.dart';
import 'app_form_field.dart';

/// An [AppFormField] that checks [value] with [rules] and shows the first
/// message, once the value has changed or when [showErrors] is set (for
/// example on submit). A non-empty [error] wins over the rules.
class ValidatedFormField<T> extends StatefulWidget {
  const ValidatedFormField({
    super.key,
    required this.label,
    required this.value,
    required this.rules,
    required this.child,
    this.showErrors = false,
    this.error,
    this.helperText,
    this.theme,
  });

  final String label;
  final T value;
  final List<ValidationRule<T>> rules;
  final Widget child;
  final bool showErrors;
  final String? error;
  final String? helperText;
  final SyzygyTheme? theme;

  @override
  State<ValidatedFormField<T>> createState() => _ValidatedFormFieldState<T>();
}

class _ValidatedFormFieldState<T> extends State<ValidatedFormField<T>> {
  late T _initial;
  bool _changed = false;

  @override
  void initState() {
    super.initState();
    _initial = widget.value;
  }

  @override
  void didUpdateWidget(ValidatedFormField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _initial) _changed = true;
  }

  String? get _message {
    final explicit = widget.error;
    if (explicit != null && explicit.isNotEmpty) return explicit;
    if (!_changed && !widget.showErrors) return null;
    final messages = validationMessages(widget.value, widget.rules);
    return messages.isEmpty ? null : messages.first;
  }

  @override
  Widget build(BuildContext context) => AppFormField(
    label: widget.label,
    error: _message,
    helperText: widget.helperText,
    theme: widget.theme,
    child: widget.child,
  );
}
