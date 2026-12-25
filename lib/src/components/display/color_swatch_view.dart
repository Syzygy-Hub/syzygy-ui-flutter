import 'package:flutter/material.dart' hide ColorSwatch;

import '../../theme/theme.dart';

/// Shape variant for [ColorSwatchView].
enum ColorSwatchShape { circle, square }

/// A swatch of a single [Color] with an optional label and selected border.
class ColorSwatchView extends StatelessWidget {
  const ColorSwatchView({
    super.key,
    required this.color,
    this.shape = ColorSwatchShape.circle,
    this.label,
    this.isSelected = false,
    this.size = 32,
    this.theme,
  });

  final Color color;
  final ColorSwatchShape shape;
  final String? label;
  final bool isSelected;
  final double size;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return Semantics(
      container: true,
      label: label ?? SyzygyThemeProvider.stringsOf(context).colorSwatch,
      selected: isSelected,
      excludeSemantics: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: color,
              shape: shape == ColorSwatchShape.circle
                  ? BoxShape.circle
                  : BoxShape.rectangle,
              borderRadius: shape == ColorSwatchShape.square
                  ? BorderRadius.circular(theme.radius.sm)
                  : null,
              border: isSelected
                  ? Border.all(color: theme.colors.focus, width: 2)
                  : null,
            ),
          ),
          if (label != null) ...[
            SizedBox(height: theme.spacing.xxs),
            Text(
              label!,
              style: theme.typography.footnote.copyWith(
                color: theme.colors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
