import 'package:flutter/material.dart' hide Chip;

import '../../theme/component_support.dart';
import '../../theme/theme.dart';
import '../display/chip.dart';

/// Shows entered items as removable [Chip]s; submitting adds one.
class TagInput extends StatefulWidget {
  const TagInput({
    super.key,
    required this.tags,
    required this.onTagsChange,
    this.hintText,
    this.theme,
  });

  final List<String> tags;
  final ValueChanged<List<String>> onTagsChange;
  final String? hintText;
  final SyzygyTheme? theme;

  @override
  State<TagInput> createState() => _TagInputState();
}

class _TagInputState extends State<TagInput> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addTag(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return;
    widget.onTagsChange([...widget.tags, trimmed]);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme ?? SyzygyThemeProvider.of(context);
    final hint =
        widget.hintText ?? SyzygyThemeProvider.stringsOf(context).addTag;

    return themed(
      theme,
      Material(
        color: theme.colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(theme.radius.md),
          side: BorderSide(color: theme.colors.border),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: theme.spacing.sm,
            vertical: theme.spacing.xs,
          ),
          child: Wrap(
            spacing: theme.spacing.xs,
            runSpacing: theme.spacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (var i = 0; i < widget.tags.length; i++)
                Chip(
                  text: widget.tags[i],
                  theme: theme,
                  onRemove: () => widget.onTagsChange(
                    List<String>.from(widget.tags)..removeAt(i),
                  ),
                ),
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48, maxWidth: 160),
                child: Semantics(
                  label: hint,
                  child: TextField(
                    controller: _controller,
                    style: inputTextStyle(theme),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: hint,
                      hintStyle: inputTextStyle(theme, enabled: false),
                    ),
                    onSubmitted: _addTag,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
