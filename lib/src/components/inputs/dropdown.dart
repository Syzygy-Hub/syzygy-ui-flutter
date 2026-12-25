import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A labeled dropdown selecting from a fixed list of options. With
/// [searchable], it opens a list with a search field that filters the options.
class Dropdown<T> extends StatelessWidget {
  const Dropdown({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
    required this.optionTitle,
    this.searchable = false,
    this.hintText,
    this.theme,
  });

  final String label;

  /// Null shows [hintText].
  final T? value;
  final List<T> options;
  final ValueChanged<T> onChanged;
  final String Function(T) optionTitle;
  final bool searchable;

  /// Shown when nothing is selected. A searchable dropdown also uses it for the
  /// search field, and defaults it to `SyzygyStrings.searchHint`.
  final String? hintText;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    if (searchable) {
      return _SearchableField<T>(
        label: label,
        value: value,
        options: options,
        onChanged: onChanged,
        optionTitle: optionTitle,
        hintText: hintText,
        theme: theme,
      );
    }

    return LabeledField(
      theme: theme,
      label: label,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: DropdownButtonFormField<T>(
          // Re-created when the value changes, so external updates show.
          key: ValueKey<T?>(value),
          initialValue: value,
          isExpanded: true,
          dropdownColor: theme.colors.surface,
          style: inputTextStyle(theme),
          hint: hintText == null
              ? null
              : Text(hintText!, style: inputTextStyle(theme, enabled: false)),
          items: [
            for (final option in options)
              DropdownMenuItem<T>(
                value: option,
                child: Text(optionTitle(option)),
              ),
          ],
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
          decoration: inputDecoration(theme),
        ),
      ),
    );
  }
}

class _SearchableField<T> extends StatefulWidget {
  const _SearchableField({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
    required this.optionTitle,
    required this.hintText,
    required this.theme,
  });

  final String label;
  final T? value;
  final List<T> options;
  final ValueChanged<T> onChanged;
  final String Function(T) optionTitle;
  final String? hintText;
  final SyzygyTheme theme;

  @override
  State<_SearchableField<T>> createState() => _SearchableFieldState<T>();
}

class _SearchableFieldState<T> extends State<_SearchableField<T>> {
  final LayerLink _link = LayerLink();
  final OverlayPortalController _portal = OverlayPortalController();
  final TextEditingController _search = TextEditingController();
  double _width = 200;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _open() {
    _width = (context.findRenderObject() as RenderBox?)?.size.width ?? _width;
    setState(_portal.show);
  }

  void _dismiss() {
    _search.clear();
    setState(_portal.hide);
  }

  Widget _overlay(BuildContext context, SyzygyTheme theme, String hint) {
    final query = _search.text.toLowerCase();
    final filtered = widget.options
        .where((o) => widget.optionTitle(o).toLowerCase().contains(query))
        .toList();
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            excludeFromSemantics: true,
            onTap: _dismiss,
          ),
        ),
        Positioned(
          left: 0,
          top: 0,
          width: _width,
          child: CompositedTransformFollower(
            link: _link,
            showWhenUnlinked: false,
            offset: Offset(0, theme.spacing.xs),
            targetAnchor: Alignment.bottomLeft,
            child: themed(
              theme,
              Material(
                color: theme.colors.surface,
                elevation: theme.elevation.md,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(theme.radius.md),
                  side: BorderSide(color: theme.colors.border),
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 280),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(theme.spacing.sm),
                        child: Semantics(
                          label: hint,
                          child: TextField(
                            controller: _search,
                            autofocus: true,
                            style: inputTextStyle(theme),
                            onChanged: (_) => setState(() {}),
                            decoration: inputDecoration(
                              theme,
                              hintText: hint,
                              prefixIcon: Icon(
                                Icons.search,
                                color: theme.colors.textSecondary,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Flexible(
                        child: ListView(
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          children: [
                            for (final option in filtered)
                              ListTile(
                                title: Text(
                                  widget.optionTitle(option),
                                  style: inputTextStyle(theme).copyWith(
                                    color: option == widget.value
                                        ? theme.colors.primary
                                        : null,
                                  ),
                                ),
                                selected: option == widget.value,
                                onTap: () {
                                  widget.onChanged(option);
                                  _dismiss();
                                },
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme;
    final hint =
        widget.hintText ?? SyzygyThemeProvider.stringsOf(context).searchHint;
    final selected = widget.value;
    final shown = selected == null ? hint : widget.optionTitle(selected);
    final radius = BorderRadius.circular(theme.radius.md);

    return themed(
      theme,
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ExcludeSemantics(
            child: Text(widget.label, style: fieldLabelStyle(theme)),
          ),
          SizedBox(height: theme.spacing.xs),
          CompositedTransformTarget(
            link: _link,
            child: OverlayPortal(
              controller: _portal,
              overlayChildBuilder: (context) => _overlay(context, theme, hint),
              child: Semantics(
                button: true,
                label: widget.label,
                value: shown,
                onTap: _open,
                excludeSemantics: true,
                child: InkWell(
                  onTap: _open,
                  borderRadius: radius,
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 48),
                    padding: EdgeInsets.symmetric(
                      horizontal: theme.spacing.md,
                      vertical: theme.spacing.sm,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colors.surface,
                      borderRadius: radius,
                      border: Border.all(color: theme.colors.border),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(shown, style: inputTextStyle(theme)),
                        ),
                        Icon(
                          Icons.arrow_drop_down,
                          color: theme.colors.secondary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
