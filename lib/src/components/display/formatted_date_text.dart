import 'package:flutter/material.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart';

import '../../theme/theme.dart';
import '../../utils/date_formatter.dart';

/// [timestamp] written by [formatter], or by a [SyzygyDateFormatter] for the
/// app's locale and strings.
String formatDate(
  BuildContext context,
  SyzygyTimestamp timestamp, {
  DateFormatting? formatter,
  SyzygyDateStyle style = SyzygyDateStyle.medium,
  SyzygyTimestamp? now,
}) {
  final used =
      formatter ??
      SyzygyDateFormatter(
        localizations:
            Localizations.of<MaterialLocalizations>(
              context,
              MaterialLocalizations,
            ) ??
            const DefaultMaterialLocalizations(),
        use24Hour: MediaQuery.maybeAlwaysUse24HourFormatOf(context) ?? false,
        strings: SyzygyThemeProvider.stringsOf(context),
      );
  return used.format(
    timestamp: timestamp,
    style: style,
    now: now ?? SyzygyTimestamp.now(),
  );
}

/// A date or time as text. A relative time is worked out when this builds and
/// does not tick by itself.
class FormattedDateText extends StatelessWidget {
  const FormattedDateText({
    super.key,
    required this.timestamp,
    this.formatter,
    this.style = SyzygyDateStyle.medium,
    this.now,
    this.textStyle,
    this.theme,
  });

  final SyzygyTimestamp timestamp;
  final DateFormatting? formatter;
  final SyzygyDateStyle style;

  /// What a relative time counts from; null is the current time.
  final SyzygyTimestamp? now;
  final TextStyle? textStyle;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    return Text(
      formatDate(
        context,
        timestamp,
        formatter: formatter,
        style: style,
        now: now,
      ),
      style:
          textStyle ??
          theme.typography.subheadline.copyWith(color: theme.colors.onSurface),
    );
  }
}
