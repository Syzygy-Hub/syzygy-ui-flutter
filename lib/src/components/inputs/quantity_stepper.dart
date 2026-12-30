import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A +/- quantity control, bounded to [min]/[max].
class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 99,
    this.step = 1,
    this.theme,
  });

  final int value;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;
  final int step;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final strings = SyzygyThemeProvider.stringsOf(context);

    Widget button(IconData icon, String tooltip, bool disabled, int delta) =>
        IconButton(
          tooltip: tooltip,
          onPressed: disabled
              ? null
              : () => onChanged((value + delta).clamp(min, max)),
          icon: Icon(icon),
          color: theme.colors.primary,
          disabledColor: theme.colors.textDisabled,
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
        );

    return themed(
      theme,
      Material(
        type: MaterialType.transparency,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: theme.colors.border),
            borderRadius: BorderRadius.circular(theme.radius.md),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              button(Icons.remove, strings.decrease, value <= min, -step),
              Flexible(
                child: Semantics(
                  label: strings.quantity(value),
                  liveRegion: true,
                  excludeSemantics: true,
                  // A long number at a large text size shrinks to fit.
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minWidth: 24),
                      child: Text(
                        '$value',
                        textAlign: TextAlign.center,
                        style: inputTextStyle(theme),
                      ),
                    ),
                  ),
                ),
              ),
              button(Icons.add, strings.increase, value >= max, step),
            ],
          ),
        ),
      ),
    );
  }
}
