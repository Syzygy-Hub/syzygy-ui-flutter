import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A single-row segmented picker. Use [SegmentedControl.new] to pick one option
/// or [SegmentedControl.multiSelect] to toggle any number of them.
class SegmentedControl<T> extends StatelessWidget {
  const SegmentedControl({
    super.key,
    required this.options,
    required T this.selection,
    required ValueChanged<T> this.onChanged,
    required this.optionTitle,
    this.theme,
  }) : selections = null,
       onSelectionsChanged = null;

  /// Any number of options, including none, can be selected.
  const SegmentedControl.multiSelect({
    super.key,
    required this.options,
    required Set<T> this.selections,
    required ValueChanged<Set<T>> this.onSelectionsChanged,
    required this.optionTitle,
    this.theme,
  }) : selection = null,
       onChanged = null;

  final List<T> options;

  /// The chosen option of a single-select control.
  final T? selection;
  final ValueChanged<T>? onChanged;

  /// The chosen options of a multi-select control.
  final Set<T>? selections;
  final ValueChanged<Set<T>>? onSelectionsChanged;
  final String Function(T) optionTitle;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    final multiple = selections != null;

    return themed(
      theme,
      SegmentedButton<T>(
        segments: [
          for (final option in options)
            ButtonSegment<T>(value: option, label: Text(optionTitle(option))),
        ],
        selected: selections ?? {selection as T},
        multiSelectionEnabled: multiple,
        emptySelectionAllowed: multiple,
        onSelectionChanged: (values) =>
            multiple ? onSelectionsChanged!(values) : onChanged!(values.first),
        style: SegmentedButton.styleFrom(
          selectedBackgroundColor: theme.colors.primary,
          selectedForegroundColor: theme.colors.onPrimary,
          foregroundColor: theme.colors.onSurface,
          side: BorderSide(color: theme.colors.border),
          minimumSize: const Size(48, 48),
          textStyle: withFont(theme, theme.typography.subheadline),
        ),
      ),
    );
  }
}
