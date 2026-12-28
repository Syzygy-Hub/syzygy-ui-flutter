import 'package:flutter/material.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart';

import '../../images/image_rules.dart';
import '../../images/remote_image_web.dart'
    if (dart.library.io) '../../images/remote_image_io.dart';
import '../../theme/theme.dart';
import '../feedback/skeleton_view.dart';

/// Loads a remote image with a placeholder while loading and a fallback on
/// failure. A new [url] loads again, even after a failure.
///
/// Only `http` and `https` addresses load, within 15 seconds and up to 10 MB.
/// On the web the browser loads the image, so there is no size limit and
/// redirects are not checked.
class LazyImageView extends StatelessWidget {
  const LazyImageView({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.semanticLabel,
    this.theme,
    this.logger,
    this.analytics,
  });

  final String? url;
  final BoxFit fit;

  /// Describes the image. Leave null for a decorative image.
  final String? semanticLabel;
  final SyzygyTheme? theme;

  /// Told about a failed load: the host and the reason, never the address.
  final LoggerProtocol? logger;
  final AnalyticsProvider? analytics;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final failed = SyzygyThemeProvider.stringsOf(context).imageFailed;
    final source = url;

    if (source == null || source.trim().isEmpty) {
      return _fallback(theme, failed);
    }

    // A new URL gets fresh load and error state.
    final key = ValueKey<String>(source);
    Widget failure(String reason) {
      final fallback = _fallback(theme, failed);
      if (logger == null && analytics == null) return fallback;
      return _Reported(
        key: key,
        report: () => _report(source, reason),
        child: fallback,
      );
    }

    final target = imageUri(source);
    if (target == null) return failure(ImageLoadFailure.unsupportedAddress);

    return remoteImage(
      key: key,
      url: target,
      fit: fit,
      semanticLabel: semanticLabel,
      loading: () => SkeletonView(height: double.infinity, theme: theme),
      failed: failure,
    );
  }

  void _report(String source, String reason) {
    final host = Uri.tryParse(source)?.host ?? '';
    logger?.warning(
      'Image load failed',
      metadata: {'host': host, 'reason': reason},
    );
    analytics?.track(
      AnalyticsEvent(
        name: 'image_load_failed',
        properties: {
          'host': AnalyticsValue.string(host),
          'reason': AnalyticsValue.string(reason),
        },
      ),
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

/// Calls [report] once, after the frame that first shows [child].
class _Reported extends StatefulWidget {
  const _Reported({super.key, required this.report, required this.child});

  final VoidCallback report;
  final Widget child;

  @override
  State<_Reported> createState() => _ReportedState();
}

class _ReportedState extends State<_Reported> {
  @override
  void initState() {
    super.initState();
    final report = widget.report;
    WidgetsBinding.instance.addPostFrameCallback((_) => report());
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
