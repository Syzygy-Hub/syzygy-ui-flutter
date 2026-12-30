import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../display/divider_line.dart';
import '../../theme/theme.dart';

/// Where the label sits along a [LabeledDivider].
enum LabeledDividerAlignment { leading, center, trailing }

/// A horizontal divider with a centered (or leading/trailing) text label
/// breaking the line, e.g. "or" between two sign-in options.
///
/// Reuses this library's existing [DividerLine] for the line segments
/// flanking the label rather than reaching for Material's own `Divider`
/// directly, keeping the hairline styling consistent with the rest of the
/// library.
///
/// A label too long for one line wraps, with a short line left on each side.
class LabeledDivider extends StatelessWidget {
  const LabeledDivider({
    super.key,
    required this.label,
    this.alignment = LabeledDividerAlignment.center,

    this.theme,
  });

  final String label;
  final LabeledDividerAlignment alignment;

  final SyzygyTheme? theme;
  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    final (leadingFlex, trailingFlex) = switch (alignment) {
      LabeledDividerAlignment.leading => (1, 4),
      LabeledDividerAlignment.center => (1, 1),
      LabeledDividerAlignment.trailing => (4, 1),
    };

    return _LabelBetweenLines(
      leadingFlex: leadingFlex,
      trailingFlex: trailingFlex,
      textDirection: Directionality.of(context),
      children: [
        DividerLine(theme: theme),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: theme.spacing.sm),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: theme.typography.footnote.copyWith(
              color: theme.colors.textSecondary,
            ),
          ),
        ),
        DividerLine(theme: theme),
      ],
    );
  }
}

/// Lays out a line, a label and a line. A `Row` would let a long label
/// overflow, and a `LayoutBuilder` cannot be measured inside a dialog.
class _LabelBetweenLines extends MultiChildRenderObjectWidget {
  const _LabelBetweenLines({
    required this.leadingFlex,
    required this.trailingFlex,
    required this.textDirection,
    required super.children,
  });

  final int leadingFlex;
  final int trailingFlex;
  final TextDirection textDirection;

  @override
  _RenderLabelBetweenLines createRenderObject(BuildContext context) =>
      _RenderLabelBetweenLines(leadingFlex, trailingFlex, textDirection);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderLabelBetweenLines renderObject,
  ) => renderObject.update(leadingFlex, trailingFlex, textDirection);
}

class _LineOrLabel extends ContainerBoxParentData<RenderBox> {}

class _RenderLabelBetweenLines extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _LineOrLabel>,
        RenderBoxContainerDefaultsMixin<RenderBox, _LineOrLabel> {
  _RenderLabelBetweenLines(
    this._leadingFlex,
    this._trailingFlex,
    this._textDirection,
  );

  /// What a long label leaves for both lines together.
  static const _minLines = 32.0;

  int _leadingFlex;
  int _trailingFlex;
  TextDirection _textDirection;

  void update(int leadingFlex, int trailingFlex, TextDirection direction) {
    if (leadingFlex == _leadingFlex &&
        trailingFlex == _trailingFlex &&
        direction == _textDirection) {
      return;
    }
    _leadingFlex = leadingFlex;
    _trailingFlex = trailingFlex;
    _textDirection = direction;
    markNeedsLayout();
  }

  RenderBox get _label => childAfter(firstChild!)!;

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _LineOrLabel) child.parentData = _LineOrLabel();
  }

  double _labelWidth(double width) => math.max(0, width - _minLines);

  @override
  double computeMinIntrinsicWidth(double height) =>
      _label.getMinIntrinsicWidth(double.infinity) + _minLines;

  @override
  double computeMaxIntrinsicWidth(double height) =>
      _label.getMaxIntrinsicWidth(double.infinity) + _minLines;

  @override
  double computeMinIntrinsicHeight(double width) =>
      computeMaxIntrinsicHeight(width);

  @override
  double computeMaxIntrinsicHeight(double width) => math.max(
    _label.getMaxIntrinsicHeight(_labelWidth(width)),
    firstChild!.getMaxIntrinsicHeight(width),
  );

  @override
  double? computeDistanceToActualBaseline(TextBaseline baseline) =>
      defaultComputeDistanceToHighestActualBaseline(baseline);

  @override
  Size computeDryLayout(BoxConstraints constraints) =>
      _layout(constraints, ChildLayoutHelper.dryLayoutChild);

  @override
  void performLayout() {
    size = _layout(constraints, ChildLayoutHelper.layoutChild);
    final children = getChildrenAsList();
    var x = 0.0;
    for (final child
        in _textDirection == TextDirection.ltr ? children : children.reversed) {
      (child.parentData! as _LineOrLabel).offset = Offset(
        x,
        (size.height - child.size.height) / 2,
      );
      x += child.size.width;
    }
  }

  Size _layout(BoxConstraints constraints, ChildLayouter layoutChild) {
    final label = layoutChild(
      _label,
      BoxConstraints(maxWidth: _labelWidth(constraints.maxWidth)),
    );
    final width = constraints.hasBoundedWidth
        ? constraints.maxWidth
        : math.max(constraints.minWidth, label.width + _minLines);
    final lines = math.max(0.0, width - label.width);
    final leading = lines * _leadingFlex / (_leadingFlex + _trailingFlex);
    final leadingSize = layoutChild(
      firstChild!,
      BoxConstraints.tightFor(width: leading),
    );
    final trailingSize = layoutChild(
      lastChild!,
      BoxConstraints.tightFor(width: lines - leading),
    );
    return constraints.constrain(
      Size(
        width,
        math.max(
          label.height,
          math.max(leadingSize.height, trailingSize.height),
        ),
      ),
    );
  }

  @override
  void paint(PaintingContext context, Offset offset) =>
      defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}
