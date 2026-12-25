import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';
import '../../utils/input_parsing.dart';

/// One-time code entry drawn as [length] boxes over a single text field, so
/// system autofill and paste fill every box and backspace removes the previous
/// digit.
class OTPInput extends StatefulWidget {
  const OTPInput({
    super.key,
    this.length = 6,
    required this.code,
    required this.onCodeChange,
    this.autofocus = false,
    this.theme,
  });

  final int length;

  /// Setting an empty string clears every box.
  final String code;
  final ValueChanged<String> onCodeChange;
  final bool autofocus;
  final SyzygyTheme? theme;

  @override
  State<OTPInput> createState() => _OTPInputState();
}

class _OTPInputState extends State<OTPInput> {
  late final TextEditingController _controller = TextEditingController(
    text: sanitizeOneTimeCode(widget.code, widget.length),
  );
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(_rebuild);
  }

  void _rebuild() => setState(() {});

  @override
  void didUpdateWidget(OTPInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.code != widget.code || oldWidget.length != widget.length) {
      final code = sanitizeOneTimeCode(widget.code, widget.length);
      if (code != _controller.text) {
        _controller.value = TextEditingValue(
          text: code,
          selection: TextSelection.collapsed(offset: code.length),
        );
      }
    }
  }

  @override
  void dispose() {
    _focus.dispose();
    _controller.dispose();
    super.dispose();
  }

  TextEditingValue _format(TextEditingValue oldValue, TextEditingValue next) {
    var source = next.text;
    // A full code pasted after existing digits replaces them.
    if (source.length > oldValue.text.length + 1 &&
        source.startsWith(oldValue.text)) {
      final added = source.substring(oldValue.text.length);
      if (sanitizeOneTimeCode(added, widget.length).length == widget.length) {
        source = added;
      }
    }
    final code = sanitizeOneTimeCode(source, widget.length);
    return TextEditingValue(
      text: code,
      selection: TextSelection.collapsed(offset: code.length),
    );
  }

  Widget _box(SyzygyTheme theme, int index) {
    final text = _controller.text;
    final active =
        _focus.hasFocus &&
        index == (text.length < widget.length ? text.length : index + 1);
    return Container(
      constraints: const BoxConstraints(minHeight: 52),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: theme.colors.surface,
        borderRadius: BorderRadius.circular(theme.radius.md),
        border: Border.all(
          color: active ? theme.colors.focus : theme.colors.border,
          width: active ? 2 : 1,
        ),
      ),
      child: Text(
        index < text.length ? text[index] : '',
        style: theme.typography.title.copyWith(color: theme.colors.onSurface),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme ?? SyzygyThemeProvider.of(context);
    final strings = SyzygyThemeProvider.stringsOf(context);
    final width = widget.length * 48 + (widget.length - 1) * theme.spacing.xs;

    return themed(
      theme,
      ConstrainedBox(
        constraints: BoxConstraints(maxWidth: width),
        child: Stack(
          children: [
            ExcludeSemantics(
              child: ListenableBuilder(
                listenable: _controller,
                builder: (context, _) => Row(
                  children: [
                    for (var i = 0; i < widget.length; i++) ...[
                      if (i > 0) SizedBox(width: theme.spacing.xs),
                      Expanded(child: _box(theme, i)),
                    ],
                  ],
                ),
              ),
            ),
            Positioned.fill(
              child: Semantics(
                label: strings.otpLabel(widget.length),
                child: TextField(
                  controller: _controller,
                  focusNode: _focus,
                  autofocus: widget.autofocus,
                  expands: true,
                  maxLines: null,
                  showCursor: false,
                  keyboardType: TextInputType.number,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  inputFormatters: [TextInputFormatter.withFunction(_format)],
                  style: const TextStyle(color: Colors.transparent),
                  decoration: const InputDecoration.collapsed(hintText: null),
                  onTap: () => _controller.selection = TextSelection.collapsed(
                    offset: _controller.text.length,
                  ),
                  onChanged: widget.onCodeChange,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
