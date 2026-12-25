import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// Star rating. Pass [onRatingChanged] to make it an input; omit it for a
/// read-only display.
class StarRatingView extends StatelessWidget {
  const StarRatingView({
    super.key,
    required this.rating,
    this.maxRating = 5,
    this.onRatingChanged,
    this.theme,
  });

  final int rating;
  final int maxRating;
  final ValueChanged<int>? onRatingChanged;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final strings = SyzygyThemeProvider.stringsOf(context);
    final change = onRatingChanged;

    final row = Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(maxRating, (index) {
        final star = index + 1;
        final filled = star <= rating;
        final icon = Icon(
          filled ? Icons.star : Icons.star_border,
          color: filled ? theme.colors.warning : theme.colors.secondary,
        );
        if (change == null) return icon;

        return Semantics(
          container: true,
          button: true,
          selected: filled,
          label: strings.stars(star),
          onTap: () => change(star),
          excludeSemantics: true,
          child: InkWell(
            onTap: () => change(star),
            child: SizedBox(width: 48, height: 48, child: Center(child: icon)),
          ),
        );
      }),
    );

    return themed(
      theme,
      Semantics(
        container: true,
        explicitChildNodes: change != null,
        label: strings.rating(rating, maxRating),
        excludeSemantics: change == null,
        child: Material(type: MaterialType.transparency, child: row),
      ),
    );
  }
}
