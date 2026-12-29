import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/component_support.dart';
import '../../theme/syzygy_theme_provider.dart' show syzygyRouteScope;
import '../../theme/theme.dart';
import '../../utils/input_parsing.dart';

/// A single selectable country entry for [PhoneInput].
class PhoneCountry {
  const PhoneCountry({
    required this.flagEmoji,
    required this.dialCode,
    required this.name,
  });

  final String flagEmoji;
  final String dialCode;
  final String name;

  String get label => '$flagEmoji $dialCode';
}

/// A small starter set of countries. Pass your own to [PhoneInput.countries]
/// for full coverage or translated names.
const List<PhoneCountry> kDefaultPhoneCountries = [
  PhoneCountry(flagEmoji: '🇺🇸', dialCode: '+1', name: 'United States'),
  PhoneCountry(flagEmoji: '🇨🇦', dialCode: '+1', name: 'Canada'),
  PhoneCountry(flagEmoji: '🇬🇧', dialCode: '+44', name: 'United Kingdom'),
  PhoneCountry(flagEmoji: '🇦🇺', dialCode: '+61', name: 'Australia'),
  PhoneCountry(flagEmoji: '🇩🇪', dialCode: '+49', name: 'Germany'),
  PhoneCountry(flagEmoji: '🇫🇷', dialCode: '+33', name: 'France'),
  PhoneCountry(flagEmoji: '🇪🇸', dialCode: '+34', name: 'Spain'),
  PhoneCountry(flagEmoji: '🇮🇹', dialCode: '+39', name: 'Italy'),
  PhoneCountry(flagEmoji: '🇮🇳', dialCode: '+91', name: 'India'),
  PhoneCountry(flagEmoji: '🇯🇵', dialCode: '+81', name: 'Japan'),
  PhoneCountry(flagEmoji: '🇨🇳', dialCode: '+86', name: 'China'),
  PhoneCountry(flagEmoji: '🇧🇷', dialCode: '+55', name: 'Brazil'),
  PhoneCountry(flagEmoji: '🇲🇽', dialCode: '+52', name: 'Mexico'),
  PhoneCountry(flagEmoji: '🇿🇦', dialCode: '+27', name: 'South Africa'),
  PhoneCountry(flagEmoji: '🇳🇬', dialCode: '+234', name: 'Nigeria'),
];

/// The value reported by [PhoneInput.onChanged]. All fields are empty when the
/// field is empty.
class PhoneNumberValue {
  const PhoneNumberValue({
    required this.raw,
    required this.formatted,
    required this.e164,
  });

  /// The typed number: digits, with a leading "+" only if it was typed.
  final String raw;

  /// The number as shown, with the dial code in front.
  final String formatted;

  /// "+" and up to 15 digits, using the selected dial code when the typed
  /// number has no "+".
  final String e164;
}

/// A phone number field with a country-code selector.
class PhoneInput extends StatefulWidget {
  const PhoneInput({
    super.key,
    this.label,
    this.value,
    this.initialCountry,
    this.countries = kDefaultPhoneCountries,
    this.enabled = true,
    this.onChanged,
    this.theme,
  });

  final String? label;

  /// Drives the field from your state; empty or null (after a value) clears it.
  final String? value;
  final PhoneCountry? initialCountry;
  final List<PhoneCountry> countries;
  final bool enabled;
  final ValueChanged<PhoneNumberValue>? onChanged;
  final SyzygyTheme? theme;

  @override
  State<PhoneInput> createState() => _PhoneInputState();
}

class _PhoneInputState extends State<PhoneInput> {
  late PhoneCountry _country = widget.initialCountry ?? widget.countries.first;
  late final TextEditingController _controller = TextEditingController();
  final FocusNode _focus = FocusNode();

  // The number as typed or given. The field may show it grouped; this is what
  // is reported.
  String _typed = '';

  @override
  void initState() {
    super.initState();
    _typed = _ascii(widget.value);
    _show();
    _focus.addListener(_show);
  }

  static String _ascii(String? value) =>
      toAsciiDigits(value ?? '').replaceAll('＋', '+');

  /// Shows [_typed], grouped unless the field is being edited.
  void _show() {
    final shown = _focus.hasFocus
        ? _typed
        : formatPhoneNumber(_typed, _country.dialCode);
    if (shown == _controller.text) return;
    _controller.value = TextEditingValue(
      text: shown,
      selection: TextSelection.collapsed(offset: shown.length),
    );
  }

  @override
  void didUpdateWidget(PhoneInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value &&
        normalizePhoneNumber(widget.value ?? '') !=
            normalizePhoneNumber(_typed)) {
      _typed = _ascii(widget.value);
      _show();
    }
  }

  @override
  void dispose() {
    _focus.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _emit() {
    final raw = normalizePhoneNumber(_typed);
    if (raw.isEmpty) {
      widget.onChanged?.call(
        const PhoneNumberValue(raw: '', formatted: '', e164: ''),
      );
      return;
    }
    final international = raw.startsWith('+');
    widget.onChanged?.call(
      PhoneNumberValue(
        raw: raw,
        formatted: international
            ? _typed.trim()
            : '${_country.dialCode} ${_typed.trim()}',
        e164: international
            ? raw
            : normalizePhoneNumber('${_country.dialCode}$raw'),
      ),
    );
  }

  static TextEditingValue _limit(
    TextEditingValue oldValue,
    TextEditingValue next,
  ) {
    final buffer = StringBuffer();
    var digits = 0;
    for (final char in _ascii(next.text).split('')) {
      if (RegExp(r'[0-9]').hasMatch(char)) {
        if (digits == kMaxPhoneDigits) continue;
        digits++;
      } else if (char == '+') {
        if (buffer.toString().contains(RegExp(r'[^\s(]'))) continue;
      } else if (!RegExp(r'[\s\-()]').hasMatch(char)) {
        continue;
      }
      buffer.write(char);
    }
    final text = buffer.toString();
    if (text == next.text) return next;
    return TextEditingValue(
      text: text,
      // Digits written as ASCII keep the cursor where it was.
      selection: text.length == next.text.length
          ? next.selection
          : TextSelection.collapsed(offset: text.length),
    );
  }

  Future<void> _pickCountry(SyzygyTheme theme) async {
    final caller = context;
    final selected = await showModalBottomSheet<PhoneCountry>(
      context: caller,
      backgroundColor: theme.colors.surface,
      barrierColor: theme.colors.barrier,
      builder: (context) => syzygyRouteScope(
        caller,
        themed(
          theme,
          SafeArea(
            child: Material(
              color: theme.colors.surface,
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final c in widget.countries)
                    ListTile(
                      leading: ExcludeSemantics(
                        child: Text(c.flagEmoji, style: theme.typography.title),
                      ),
                      title: Text(c.name, style: inputTextStyle(theme)),
                      trailing: Text(c.dialCode, style: inputTextStyle(theme)),
                      selected: c == _country,
                      onTap: () => Navigator.of(context).pop(c),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    if (selected != null && mounted) {
      setState(() => _country = selected);
      _show();
      _emit();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme ?? SyzygyThemeProvider.of(context);
    final strings = SyzygyThemeProvider.stringsOf(context);
    final radius = BorderRadius.circular(theme.radius.md);

    return themed(
      theme,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.label != null) ...[
            ExcludeSemantics(
              child: Text(widget.label!, style: fieldLabelStyle(theme)),
            ),
            SizedBox(height: theme.spacing.xs),
          ],
          Row(
            children: [
              Semantics(
                button: true,
                enabled: widget.enabled,
                label: strings.selectCountry,
                value: '${_country.name} ${_country.dialCode}',
                onTap: widget.enabled ? () => _pickCountry(theme) : null,
                excludeSemantics: true,
                child: InkWell(
                  onTap: widget.enabled ? () => _pickCountry(theme) : null,
                  borderRadius: radius,
                  child: Container(
                    constraints: const BoxConstraints(
                      minHeight: 48,
                      minWidth: 48,
                    ),
                    padding: EdgeInsets.symmetric(horizontal: theme.spacing.sm),
                    decoration: BoxDecoration(
                      color: theme.colors.surface,
                      borderRadius: radius,
                      border: Border.all(color: theme.colors.border),
                    ),
                    child: Center(
                      widthFactor: 1,
                      heightFactor: 1,
                      child: Text(
                        _country.label,
                        style: inputTextStyle(theme, enabled: widget.enabled),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: theme.spacing.sm),
              Expanded(
                child: Semantics(
                  label: widget.label ?? strings.phoneNumber,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 48),
                    child: TextField(
                      controller: _controller,
                      focusNode: _focus,
                      enabled: widget.enabled,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                      autofillHints: widget.enabled
                          ? const [AutofillHints.telephoneNumber]
                          : null,
                      inputFormatters: const [
                        TextInputFormatter.withFunction(_limit),
                      ],
                      style: inputTextStyle(theme, enabled: widget.enabled),
                      onChanged: (text) {
                        _typed = text;
                        _emit();
                      },
                      decoration: inputDecoration(
                        theme,
                        hintText: strings.phoneNumber,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
