import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// A single label in a [Breadcrumbs] trail.
class BreadcrumbItem {
  const BreadcrumbItem({required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;
}

/// A trail of navigation labels, wrapping onto more lines when needed.
class Breadcrumbs extends StatelessWidget {
  const Breadcrumbs({super.key, required this.items, this.theme});

  final List<BreadcrumbItem> items;
  final SyzygyTheme? theme;

  Widget _crumb(SyzygyTheme theme, BreadcrumbItem item) {
    final text = Container(
      constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
      child: Center(
        widthFactor: 1,
        heightFactor: 1,
        child: Text(
          item.label,
          style: theme.typography.footnote.copyWith(
            color: item.onTap != null
                ? theme.colors.link
                : theme.colors.textSecondary,
          ),
        ),
      ),
    );
    if (item.onTap == null) return text;
    return MergeSemantics(
      child: Semantics(
        button: true,
        child: InkWell(onTap: item.onTap, child: text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return themed(
      theme,
      Material(
        type: MaterialType.transparency,
        child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: theme.spacing.xs,
          children: [
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0)
                ExcludeSemantics(
                  child: Text(
                    '/',
                    style: theme.typography.footnote.copyWith(
                      color: theme.colors.textTertiary,
                    ),
                  ),
                ),
              _crumb(theme, items[i]),
            ],
          ],
        ),
      ),
    );
  }
}
