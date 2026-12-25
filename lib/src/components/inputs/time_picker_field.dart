import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/syzygy_theme_provider.dart' show syzygyRouteScope;
import '../../theme/theme.dart';
import 'picker_field.dart';

/// A field showing a time that opens Material's [showTimePicker].
class TimePickerField extends StatelessWidget {
  const TimePickerField({
    super.key,
    required this.label,
    this.time,
    required this.onTimeChange,
    this.theme,
  });

  final String label;
  final TimeOfDay? time;
  final ValueChanged<TimeOfDay> onTimeChange;
  final SyzygyTheme? theme;

  Future<void> _open(BuildContext context, SyzygyTheme theme) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: time ?? TimeOfDay.now(),
      builder: (_, child) => syzygyRouteScope(context, themed(theme, child!)),
    );
    if (picked != null) onTimeChange(picked);
  }

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final value = time != null
        ? time!.format(context)
        : SyzygyThemeProvider.stringsOf(context).selectTime;

    return PickerField(
      theme: theme,
      label: label,
      value: value,
      icon: Icons.access_time_outlined,
      onTap: () => _open(context, theme),
    );
  }
}
