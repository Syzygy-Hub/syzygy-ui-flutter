import 'package:flutter/material.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart';

import '../../theme/component_support.dart';
import '../../theme/syzygy_theme_provider.dart' show syzygyRouteScope;
import '../../theme/theme.dart';
import '../display/formatted_date_text.dart';
import 'picker_field.dart';

/// A field showing a date that opens Material's [showDatePicker].
class DatePickerField extends StatelessWidget {
  const DatePickerField({
    super.key,
    required this.label,
    this.date,
    required this.onDateChange,
    this.theme,
    this.formatter,
    this.style,
  });

  final String label;
  final DateTime? date;
  final ValueChanged<DateTime> onDateChange;
  final SyzygyTheme? theme;

  /// Writes the shown date. With only [style] set, a [SyzygyDateFormatter]
  /// for the app's locale is used; with neither, the value is "yyyy-mm-dd".
  final DateFormatting? formatter;
  final SyzygyDateStyle? style;

  String _shown(BuildContext context, DateTime d) {
    if (formatter == null && style == null) return _format(d);
    final used = style ?? SyzygyDateStyle.medium;
    // Noon keeps the same day if the formatter's time zone differs a little.
    final dateOnly =
        used == SyzygyDateStyle.short || used == SyzygyDateStyle.medium;
    final moment = dateOnly ? DateTime(d.year, d.month, d.day, 12) : d;
    return formatDate(
      context,
      SyzygyTimestamp(moment.millisecondsSinceEpoch),
      formatter: formatter,
      style: used,
    );
  }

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
        ? _shown(context, date!)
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
