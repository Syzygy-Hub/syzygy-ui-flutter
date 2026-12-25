import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A single section within an [Accordion].
class AccordionSection {
  const AccordionSection({required this.title, required this.child});

  final String title;
  final Widget child;
}

/// A vertically stacked list of expandable/collapsible sections with a
/// tappable header per section, coordinating which section(s) are open.
///
/// One section is open at a time unless [allowMultipleOpen]. It also serves as
/// a single collapsible section: pass one [AccordionSection].
class Accordion extends StatefulWidget {
  const Accordion({
    super.key,
    required this.sections,
    this.allowMultipleOpen = false,
    this.initiallyOpenIndexes = const {},

    this.theme,
  });

  final List<AccordionSection> sections;
  final bool allowMultipleOpen;
  final Set<int> initiallyOpenIndexes;

  final SyzygyTheme? theme;
  @override
  State<Accordion> createState() => _AccordionState();
}

class _AccordionState extends State<Accordion> {
  late final Set<int> _openIndexes = Set<int>.from(widget.initiallyOpenIndexes);

  void _toggle(int index) {
    setState(() {
      final isOpen = _openIndexes.contains(index);
      if (widget.allowMultipleOpen) {
        if (isOpen) {
          _openIndexes.remove(index);
        } else {
          _openIndexes.add(index);
        }
      } else {
        _openIndexes
          ..clear()
          ..addAll(isOpen ? <int>{} : {index});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme ?? SyzygyThemeProvider.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < widget.sections.length; i++) ...[
          if (i > 0)
            Divider(height: 1, thickness: 1, color: theme.colors.border),
          _Section(
            theme: theme,
            title: widget.sections[i].title,
            expanded: _openIndexes.contains(i),
            onTap: () => _toggle(i),
            child: widget.sections[i].child,
          ),
        ],
      ],
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.theme,
    required this.title,
    required this.expanded,
    required this.onTap,
    required this.child,
  });

  final SyzygyTheme theme;
  final String title;
  final bool expanded;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final duration = motion(context, theme.animation.duration.fast);
    final body = Padding(
      padding: EdgeInsets.symmetric(
        horizontal: theme.spacing.md,
        vertical: theme.spacing.sm,
      ),
      child: DefaultTextStyle.merge(style: inputTextStyle(theme), child: child),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(
          container: true,
          button: true,
          expanded: expanded,
          label: title,
          onTap: onTap,
          excludeSemantics: true,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onTap,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: theme.spacing.md),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: theme.typography.headline.copyWith(
                            color: theme.colors.onSurface,
                          ),
                        ),
                      ),
                      AnimatedRotation(
                        turns: expanded ? 0.5 : 0,
                        duration: duration,
                        child: Icon(
                          Icons.expand_more,
                          color: theme.colors.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        if (duration == Duration.zero)
          if (expanded) body else const SizedBox(width: double.infinity)
        else
          AnimatedCrossFade(
            firstChild: const SizedBox(width: double.infinity),
            secondChild: body,
            crossFadeState: expanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: duration,
          ),
      ],
    );
  }
}
