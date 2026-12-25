import 'dart:ui' show Locale;

/// The result of [parseCurrencyInput].
class CurrencyInputValue {
  const CurrencyInputValue({required this.text, required this.value});

  /// The input with other characters removed and the fraction limited.
  final String text;

  /// Null when there are no digits.
  final double? value;
}

const _commaLanguages = {
  'af', 'az', 'be', 'bg', 'bs', 'ca', 'cs', 'da', 'de', 'el', 'es', 'et', 'eu',
  'fi', 'fr', 'gl', 'hr', 'hu', 'hy', 'id', 'is', 'it', 'ka', 'kk', 'lt', 'lv',
  'mk', 'nb', 'nl', 'nn', 'no', 'pl', 'pt', 'ro', 'ru', 'sk', 'sl', 'sq', 'sr',
  'sv', 'tr', 'uk', 'vi', //
};

const _dotExceptions = {
  'de_CH', 'de_LI', 'it_CH', 'es_DO', 'es_GT', 'es_HN', 'es_MX', 'es_NI', //
  'es_PA', 'es_PE', 'es_PR', 'es_SV', 'es_US',
};

/// The decimal separator ("." or ",") used in [locale].
String decimalSeparatorForLocale(Locale? locale) {
  if (locale == null) return '.';
  final tag = '${locale.languageCode}_${locale.countryCode}';
  if (tag == 'en_ZA') return ',';
  if (_dotExceptions.contains(tag)) return '.';
  return _commaLanguages.contains(locale.languageCode) ? ',' : '.';
}

/// Fraction digits of an ISO 4217 currency code; 2 when unknown or null.
int currencyFractionDigits(String? currencyCode) {
  switch (currencyCode?.toUpperCase()) {
    case 'BIF' || 'CLP' || 'DJF' || 'GNF' || 'ISK' || 'JPY' || 'KMF':
    case 'KRW' || 'PYG' || 'RWF' || 'UGX' || 'VND' || 'VUV' || 'XAF':
    case 'XOF' || 'XPF':
      return 0;
    case 'BHD' || 'IQD' || 'JOD' || 'KWD' || 'LYD' || 'OMR' || 'TND':
      return 3;
    default:
      return 2;
  }
}

String _digits(String s) => s.replaceAll(RegExp(r'[^0-9]'), '');

/// Parses typed or pasted money text.
///
/// [decimalSeparator] is "." or ",". The other one groups thousands, except
/// that a single such separator followed by one or two digits at the end is
/// read as the decimal separator. Digits are never reordered.
CurrencyInputValue parseCurrencyInput(
  String input, {
  String decimalSeparator = '.',
  int fractionDigits = 2,
}) {
  final other = decimalSeparator == '.' ? ',' : '.';
  var text = input.replaceAll(RegExp(r'[^0-9.,]'), '');
  var integer = _digits(text);
  var fraction = '';

  final at = text.indexOf(decimalSeparator);
  if (at >= 0) {
    integer = _digits(text.substring(0, at));
    fraction = _digits(text.substring(at + 1));
    if (fraction.length > fractionDigits) {
      fraction = fraction.substring(0, fractionDigits);
      text = text.substring(0, at + 1) + fraction;
    }
  } else {
    final last = text.lastIndexOf(other);
    if (last >= 0 && last == text.indexOf(other)) {
      final tail = text.substring(last + 1);
      if (tail.length == 1 || tail.length == 2) {
        integer = _digits(text.substring(0, last));
        fraction = tail.length > fractionDigits
            ? tail.substring(0, fractionDigits)
            : tail;
      }
    }
  }

  final empty = integer.isEmpty && fraction.isEmpty;
  return CurrencyInputValue(
    text: text,
    value: empty
        ? null
        : double.parse(
            '${integer.isEmpty ? '0' : integer}.'
            '${fraction.isEmpty ? '0' : fraction}',
          ),
  );
}

/// Formats [value] with grouped thousands for display in a currency field.
String formatCurrencyValue(
  double value, {
  String decimalSeparator = '.',
  int fractionDigits = 2,
}) {
  final group = decimalSeparator == '.' ? ',' : '.';
  final parts = value.abs().toStringAsFixed(fractionDigits).split('.');
  final buffer = StringBuffer();
  for (var i = 0; i < parts[0].length; i++) {
    if (i > 0 && (parts[0].length - i) % 3 == 0) buffer.write(group);
    buffer.write(parts[0][i]);
  }
  if (parts.length > 1) buffer.write('$decimalSeparator${parts[1]}');
  return buffer.toString();
}

/// The longest phone number allowed by E.164, in digits.
const int kMaxPhoneDigits = 15;

/// Keeps digits and one leading "+", up to [kMaxPhoneDigits] digits.
/// Returns an empty string when there are no digits.
String normalizePhoneNumber(String input) {
  var digits = _digits(input);
  if (digits.isEmpty) return '';
  if (digits.length > kMaxPhoneDigits) {
    digits = digits.substring(0, kMaxPhoneDigits);
  }
  return input.trimLeft().startsWith('+') ? '+$digits' : digits;
}

/// Removes non-digits from a one-time code and drops digits past [length].
String sanitizeOneTimeCode(String input, int length) {
  final digits = _digits(input);
  return digits.length > length ? digits.substring(0, length) : digits;
}
