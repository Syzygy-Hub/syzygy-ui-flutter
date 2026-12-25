import 'package:flutter/material.dart';

import '../../theme/theme.dart';
import '../feedback/skeleton_view.dart';

/// Loads a remote image with a placeholder while loading and a fallback on
/// failure. A new [url] loads again, even after a failure.
class LazyImageView extends StatelessWidget {
  const LazyImageView({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.semanticLabel,
    this.theme,
  });

  final String? url;
  final BoxFit fit;

  /// Describes the image. Leave null for a decorative image.
  final String? semanticLabel;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final failed = SyzygyThemeProvider.stringsOf(context).imageFailed;
    final source = url;

    if (source == null || source.isEmpty) return _fallback(theme, failed);

    return Image.network(
      source,
      // A new URL gets fresh load and error state.
      key: ValueKey<String>(source),
      fit: fit,
      semanticLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
      loadingBuilder: (context, child, progress) => progress == null
          ? child
          : SkeletonView(height: double.infinity, theme: theme),
      errorBuilder: (context, error, stackTrace) => _fallback(theme, failed),
    );
  }

  Widget _fallback(SyzygyTheme theme, String failed) {
    return Semantics(
      container: true,
      image: true,
      label: semanticLabel == null ? failed : '$semanticLabel. $failed',
      child: Container(
        color: theme.colors.surfaceSecondary,
        alignment: Alignment.center,
        child: Icon(Icons.broken_image_outlined, color: theme.colors.secondary),
      ),
    );
  }
}
