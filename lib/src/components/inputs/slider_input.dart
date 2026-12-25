import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A labeled slider with a value readout, wrapping Material's own [Slider].
class SliderInput extends StatelessWidget {
  const SliderInput({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 1,
    this.divisions,
    this.valueLabel,
    this.theme,
  });

  final String label;
  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final int? divisions;

  /// Formats the value shown and announced. Defaults to two decimals.
  final String Function(double value)? valueLabel;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final format = valueLabel ?? (double v) => v.toStringAsFixed(2);
    final clamped = value.clamp(min, max);

    return themed(
      theme,
      Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ExcludeSemantics(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(child: Text(label, style: inputTextStyle(theme))),
                  Text(
                    format(clamped),
                    style: theme.typography.footnote.copyWith(
                      color: theme.colors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: theme.spacing.xs),
            Semantics(
              label: label,
              child: Slider(
                value: clamped,
                onChanged: onChanged,
                min: min,
                max: max,
                divisions: divisions,
                semanticFormatterCallback: format,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
