import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A labeled checkbox. Named `CheckboxInput` to avoid colliding with
/// Material's own [Checkbox].
class CheckboxInput extends StatelessWidget {
  const CheckboxInput({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.theme,
  });

  final String label;
  final bool value;

  /// Null disables the control.
  final ValueChanged<bool>? onChanged;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final change = onChanged;

    return themed(
      theme,
      Material(
        type: MaterialType.transparency,
        child: MergeSemantics(
          child: InkWell(
            onTap: change == null ? null : () => change(!value),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Checkbox(
                    value: value,
                    onChanged: change == null
                        ? null
                        : (v) => change(v ?? false),
                  ),
                  Flexible(
                    child: Text(
                      label,
                      style: inputTextStyle(theme, enabled: change != null),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
