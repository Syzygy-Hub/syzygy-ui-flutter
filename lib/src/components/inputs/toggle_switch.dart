import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A labeled on/off toggle, wrapping Material's own [Switch].
class ToggleSwitch extends StatelessWidget {
  const ToggleSwitch({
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

    return themed(
      theme,
      Material(
        type: MaterialType.transparency,
        child: MergeSemantics(
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    label,
                    style: inputTextStyle(theme, enabled: onChanged != null),
                  ),
                ),
                SizedBox(width: theme.spacing.sm),
                Switch(value: value, onChanged: onChanged),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
