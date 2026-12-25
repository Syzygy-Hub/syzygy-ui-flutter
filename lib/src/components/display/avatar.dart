import 'package:flutter/material.dart';

import '../../theme/theme.dart';

/// Size options for [Avatar].
enum AvatarSize {
  small(32),
  medium(44),
  large(64);

  const AvatarSize(this.dimension);

  final double dimension;
}

/// A circular avatar showing initials.
class Avatar extends StatelessWidget {
  const Avatar({
    super.key,
    required this.initials,
    this.size = AvatarSize.medium,
    this.semanticLabel,
    this.theme,
  });

  final String initials;
  final AvatarSize size;

  /// What a screen reader says, such as the person's name.
  final String? semanticLabel;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return Semantics(
      container: true,
      image: true,
      label: semanticLabel ?? initials,
      excludeSemantics: true,
      child: Container(
        width: size.dimension,
        height: size.dimension,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: theme.colors.primary,
          shape: BoxShape.circle,
        ),
        // Initials stay inside the circle at any text size.
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              initials,
              style: theme.typography.footnote.copyWith(
                color: theme.colors.onPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
