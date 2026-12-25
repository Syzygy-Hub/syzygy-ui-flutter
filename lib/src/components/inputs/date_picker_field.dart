import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/syzygy_theme_provider.dart' show syzygyRouteScope;
import '../../theme/theme.dart';
import 'picker_field.dart';

/// A field showing a date that opens Material's [showDatePicker].
class DatePickerField extends StatelessWidget {
  const DatePickerField({
    super.key,
    required this.label,
    this.date,
    required this.onDateChange,
    this.theme,
  });

  final String label;
  final DateTime? date;
  final ValueChanged<DateTime> onDateChange;
  final SyzygyTheme? theme;

  String _format(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  Future<void> _open(BuildContext context, SyzygyTheme theme) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: date ?? now,
      firstDate: DateTime(now.year - 100),
      lastDate: DateTime(now.year + 100),
      builder: (_, child) => syzygyRouteScope(context, themed(theme, child!)),
    );
    if (picked != null) onDateChange(picked);
  }

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final value = date != null
        ? _format(date!)
        : SyzygyThemeProvider.stringsOf(context).selectDate;

    return PickerField(
      theme: theme,
      label: label,
      value: value,
      icon: Icons.calendar_today_outlined,
      onTap: () => _open(context, theme),
    );
  }
}
