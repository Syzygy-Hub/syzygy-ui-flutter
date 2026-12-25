import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A single labeled radio option. Compose several with shared parent state to
/// build a group.
class RadioButtonInput<T> extends StatelessWidget {
  const RadioButtonInput({
    super.key,
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    this.theme,
  });

  final String label;
  final T value;
  final T groupValue;
  final ValueChanged<T> onChanged;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return themed(
      theme,
      Material(
        type: MaterialType.transparency,
        child: MergeSemantics(
          child: InkWell(
            onTap: () => onChanged(value),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioGroup<T>(
                    groupValue: groupValue,
                    onChanged: (v) => onChanged(v as T),
                    child: Radio<T>(value: value),
                  ),
                  Flexible(child: Text(label, style: inputTextStyle(theme))),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
