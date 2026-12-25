import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';
import '../../utils/input_parsing.dart';

/// Where the currency symbol renders relative to the numeric value.
enum CurrencySymbolPosition { prefix, suffix }

/// A money field. The decimal separator follows the locale and typing is never
/// reformatted. See [parseCurrencyInput] for the parsing rules.
///
/// Use [value] to drive the field from your state (null clears it), and
/// [onChanged] to receive the amount, or null when the field is empty.
class CurrencyInput extends StatefulWidget {
  const CurrencyInput({
    super.key,
    this.label,
    this.controller,
    this.value,
    this.currencySymbol = '\$',
    this.symbolPosition = CurrencySymbolPosition.prefix,
    this.currencyCode,
    this.decimalDigits,
    this.decimalSeparator,
    this.locale,
    this.enabled = true,
    this.onChanged,
    this.theme,
  });

  final String? label;
  final TextEditingController? controller;
  final double? value;
  final String currencySymbol;
  final CurrencySymbolPosition symbolPosition;

  /// ISO 4217 code; sets the number of fraction digits (2, JPY 0).
  final String? currencyCode;

  /// Overrides the fraction digits from [currencyCode].
  final int? decimalDigits;

  /// "." or ",". Defaults to the separator of [locale].
  final String? decimalSeparator;

  /// Defaults to the app's locale.
  final Locale? locale;
  final bool enabled;
  final ValueChanged<double?>? onChanged;
  final SyzygyTheme? theme;

  /// Inserts `,` thousands separators into the integer part of a
  /// fixed-decimal numeric string, e.g. "1234.5" -> "1,234.5".
  static String groupThousands(String numericString) {
    final parts = numericString.split('.');
    final buffer = StringBuffer();
    for (var i = 0; i < parts[0].length; i++) {
      if (i > 0 && (parts[0].length - i) % 3 == 0) buffer.write(',');
      buffer.write(parts[0][i]);
    }
    if (parts.length > 1) buffer.write('.${parts[1]}');
    return buffer.toString();
  }

  @override
  State<CurrencyInput> createState() => _CurrencyInputState();
}

class _CurrencyInputState extends State<CurrencyInput> {
  TextEditingController? _own;
  double? _reported;
  bool _syncing = false;
  bool _initialised = false;
  String _shownSeparator = '.';

  TextEditingController get _controller =>
      widget.controller ?? (_own ??= TextEditingController());

  int get _fractionDigits =>
      widget.decimalDigits ?? currencyFractionDigits(widget.currencyCode);

  String get _separator =>
      widget.decimalSeparator ??
      decimalSeparatorForLocale(
        widget.locale ??
            Localizations.maybeLocaleOf(context) ??
            WidgetsBinding.instance.platformDispatcher.locale,
      );

  CurrencyInputValue _parse(String text) => parseCurrencyInput(
    text,
    decimalSeparator: _separator,
    fractionDigits: _fractionDigits,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialised) {
      _initialised = true;
      if (widget.value != null) _show(widget.value);
      _reported = _parse(_controller.text).value;
      _controller.addListener(_handleText);
      _shownSeparator = _separator;
    } else {
      _reformatOnSeparatorChange();
    }
  }

  /// Rewrites the amount when the locale changes, so it is not misread.
  void _reformatOnSeparatorChange() {
    if (_separator == _shownSeparator) return;
    _shownSeparator = _separator;
    if (_controller.text.isNotEmpty) _show(_reported);
  }

  @override
  void didUpdateWidget(CurrencyInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      (oldWidget.controller ?? _own)?.removeListener(_handleText);
      _controller.addListener(_handleText);
    }
    _reformatOnSeparatorChange();
    if (oldWidget.value != widget.value &&
        _parse(_controller.text).value != widget.value) {
      _show(widget.value);
    }
  }

  void _show(double? value) {
    _syncing = true;
    final text = value == null
        ? ''
        : formatCurrencyValue(
            value,
            decimalSeparator: _separator,
            fractionDigits: _fractionDigits,
          );
    _controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    _reported = value;
    _syncing = false;
  }

  void _handleText() {
    if (_syncing) return;
    final value = _parse(_controller.text).value;
    if (value == _reported) return;
    _reported = value;
    widget.onChanged?.call(value);
  }

  TextEditingValue _format(TextEditingValue oldValue, TextEditingValue next) {
    final separator = _separator;
    final other = separator == '.' ? ',' : '.';
    final first = next.text.indexOf(separator);
    if (first >= 0) {
      final rest = next.text.substring(first + 1);
      // A second decimal separator, or grouping after the decimal, would
      // change what the digits mean.
      if (rest.contains(separator) || rest.contains(other)) return oldValue;
    }
    final parsed = _parse(next.text);
    if (parsed.text == next.text) return next;
    // One typed character over the limit is refused rather than pushing
    // another digit out; pasted text is cut down.
    if (next.text.length == oldValue.text.length + 1) return oldValue;
    return TextEditingValue(
      text: parsed.text,
      selection: TextSelection.collapsed(offset: parsed.text.length),
    );
  }

  @override
  void dispose() {
    _controller.removeListener(_handleText);
    _own?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme ?? SyzygyThemeProvider.of(context);

    Widget symbol(EdgeInsets padding) => Padding(
      padding: padding,
      child: Text(
        widget.currencySymbol,
        style: theme.typography.subheadline.copyWith(
          color: theme.colors.textSecondary,
        ),
      ),
    );

    return LabeledField(
      theme: theme,
      label: widget.label,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: TextField(
          controller: _controller,
          enabled: widget.enabled,
          style: inputTextStyle(theme, enabled: widget.enabled),
          keyboardType: TextInputType.numberWithOptions(
            decimal: _fractionDigits > 0,
          ),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
            TextInputFormatter.withFunction(_format),
          ],
          decoration:
              inputDecoration(
                theme,
                prefixIcon:
                    widget.symbolPosition == CurrencySymbolPosition.prefix
                    ? symbol(
                        EdgeInsets.only(
                          left: theme.spacing.md,
                          right: theme.spacing.xs,
                        ),
                      )
                    : null,
                suffixIcon:
                    widget.symbolPosition == CurrencySymbolPosition.suffix
                    ? symbol(
                        EdgeInsets.only(
                          left: theme.spacing.xs,
                          right: theme.spacing.md,
                        ),
                      )
                    : null,
              ).copyWith(
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 0,
                  minHeight: 0,
                ),
                suffixIconConstraints: const BoxConstraints(
                  minWidth: 0,
                  minHeight: 0,
                ),
              ),
        ),
      ),
    );
  }
}
