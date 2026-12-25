import 'dart:async';

import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A search field with a clear button and debounce.
///
/// [onSearchTextChanged] fires after [debounce] with the latest text only, and
/// never twice in a row with the same text.
class SearchInput extends StatefulWidget {
  const SearchInput({
    super.key,
    this.controller,
    this.hintText,
    this.onChanged,
    this.onSearchTextChanged,
    this.debounce = const Duration(milliseconds: 300),
    this.theme,
  });

  final TextEditingController? controller;
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSearchTextChanged;
  final Duration debounce;
  final SyzygyTheme? theme;

  @override
  State<SearchInput> createState() => _SearchInputState();
}

class _SearchInputState extends State<SearchInput> {
  TextEditingController? _own;
  Timer? _timer;
  String _lastSearched = '';

  TextEditingController get _controller =>
      widget.controller ?? (_own ??= TextEditingController());

  @override
  void initState() {
    super.initState();
    _lastSearched = _controller.text;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _own?.dispose();
    super.dispose();
  }

  void _handleChanged(String value) {
    widget.onChanged?.call(value);
    _timer?.cancel();
    _timer = Timer(widget.debounce, () {
      final callback = widget.onSearchTextChanged;
      if (callback == null || value == _lastSearched) return;
      _lastSearched = value;
      callback(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme ?? SyzygyThemeProvider.of(context);
    final strings = SyzygyThemeProvider.stringsOf(context);
    final hint = widget.hintText ?? strings.search;

    return themed(
      theme,
      ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: ValueListenableBuilder<TextEditingValue>(
          valueListenable: _controller,
          builder: (context, value, _) => TextField(
            controller: _controller,
            onChanged: _handleChanged,
            textInputAction: TextInputAction.search,
            style: inputTextStyle(theme),
            decoration: inputDecoration(
              theme,
              hintText: hint,
              prefixIcon: Icon(Icons.search, color: theme.colors.textSecondary),
              suffixIcon: value.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: strings.clearSearch,
                      color: theme.colors.textSecondary,
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _controller.clear();
                        _handleChanged('');
                      },
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
