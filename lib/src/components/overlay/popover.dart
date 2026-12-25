import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A floating bubble anchored under [child], toggled by tapping it.
class Popover extends StatefulWidget {
  const Popover({
    super.key,
    required this.child,
    required this.content,
    this.theme,
  });

  final Widget child;
  final Widget content;
  final SyzygyTheme? theme;

  @override
  State<Popover> createState() => _PopoverState();
}

class _PopoverState extends State<Popover> {
  final LayerLink _link = LayerLink();
  final OverlayPortalController _portal = OverlayPortalController();

  void _toggle() => setState(_portal.toggle);

  void _dismiss() => setState(_portal.hide);

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme ?? SyzygyThemeProvider.of(context);
    final label = SyzygyThemeProvider.stringsOf(context).popover;

    return CompositedTransformTarget(
      link: _link,
      child: OverlayPortal(
        controller: _portal,
        overlayChildBuilder: (context) => Stack(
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
              child: CompositedTransformFollower(
                link: _link,
                showWhenUnlinked: false,
                offset: Offset(0, theme.spacing.sm),
                targetAnchor: Alignment.bottomLeft,
                child: themed(
                  theme,
                  Semantics(
                    container: true,
                    label: label,
                    onDismiss: _dismiss,
                    child: Material(
                      color: theme.colors.surface,
                      elevation: theme.elevation.md,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(theme.radius.md),
                        side: BorderSide(color: theme.colors.border),
                      ),
                      child: DefaultTextStyle.merge(
                        style: inputTextStyle(theme),
                        child: Padding(
                          padding: EdgeInsets.all(theme.spacing.sm),
                          child: widget.content,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        child: Semantics(
          button: true,
          onTap: _toggle,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            excludeFromSemantics: true,
            onTap: _toggle,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
