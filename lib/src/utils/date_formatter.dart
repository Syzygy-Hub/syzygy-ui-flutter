import 'package:flutter/material.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart';

import '../theme/syzygy_strings.dart';

/// A [DateFormatting] built on Flutter's [MaterialLocalizations], which decide
/// the locale.
///
/// Flutter has English localizations built in. For other languages add
/// `flutter_localizations` to your app and pass
/// `MaterialLocalizations.of(context)`, or use [SyzygyDateFormatter.load].
/// Relative times use [strings], as Flutter has no formatter for them.
class SyzygyDateFormatter implements DateFormatting {
  const SyzygyDateFormatter({
    this.localizations = const DefaultMaterialLocalizations(),
    this.timeZoneOffset,
    this.use24Hour = false,
    this.strings = const SyzygyStrings(),
  });

  /// A formatter for [locale], loaded from [delegate], for example
  /// `GlobalMaterialLocalizations.delegate` from `flutter_localizations`.
  static Future<SyzygyDateFormatter> load(
    Locale locale, {
    required LocalizationsDelegate<MaterialLocalizations> delegate,
    Duration? timeZoneOffset,
    bool use24Hour = false,
    SyzygyStrings strings = const SyzygyStrings(),
  }) async => SyzygyDateFormatter(
    localizations: await delegate.load(locale),
    timeZoneOffset: timeZoneOffset,
    use24Hour: use24Hour,
    strings: strings,
  );

  final MaterialLocalizations localizations;

  /// The time zone as a fixed offset from UTC; null is the device's zone.
  final Duration? timeZoneOffset;

  final bool use24Hour;
  final SyzygyStrings strings;

  @override
  String format({
    required SyzygyTimestamp timestamp,
    required SyzygyDateStyle style,
    required SyzygyTimestamp now,
  }) {
    final offset = timeZoneOffset;
    final date = offset == null
        ? timestamp.toDateTime()
        : DateTime.fromMillisecondsSinceEpoch(
            timestamp.millisecondsSinceEpoch,
            isUtc: true,
          ).add(offset);
    return switch (style) {
      SyzygyDateStyle.short => localizations.formatCompactDate(date),
      SyzygyDateStyle.medium => localizations.formatShortDate(date),
      SyzygyDateStyle.time => localizations.formatTimeOfDay(
        TimeOfDay.fromDateTime(date),
        alwaysUse24HourFormat: use24Hour,
      ),
      SyzygyDateStyle.relative => _relative(timestamp, now),
    };
  }

  String _relative(SyzygyTimestamp timestamp, SyzygyTimestamp now) {
    final difference = Duration(
      milliseconds:
          now.millisecondsSinceEpoch - timestamp.millisecondsSinceEpoch,
    );
    final future = difference.isNegative;
    final size = difference.abs();
    if (size.inMinutes < 1) return strings.justNow;
    if (size.inHours < 1) {
      final n = size.inMinutes;
      return future ? strings.inMinutes(n) : strings.minutesAgo(n);
    }
    if (size.inDays < 1) {
      final n = size.inHours;
      return future ? strings.inHours(n) : strings.hoursAgo(n);
    }
    final n = size.inDays;
    return future ? strings.inDays(n) : strings.daysAgo(n);
  }
}
