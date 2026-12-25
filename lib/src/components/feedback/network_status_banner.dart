import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

/// Where [NetworkStatusBanner] anchors within its parent.
enum NetworkBannerPosition { top, bottom }

/// A banner shown while offline.
///
/// Flutter has no built-in connectivity API, so this widget does not detect the
/// network: pass [isOffline] from your own source. It shows correctly on the
/// first frame, so an app launched offline sees it at once.
class NetworkStatusBanner extends StatelessWidget {
  const NetworkStatusBanner({
    super.key,
    required this.isOffline,
    this.manualOverride,
    this.position = NetworkBannerPosition.top,
    this.message,
    this.theme,
  });

  final bool isOffline;

  /// When non-null, overrides [isOffline].
  final bool? manualOverride;
  final NetworkBannerPosition position;
  final String? message;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final text = message ?? SyzygyThemeProvider.stringsOf(context).noConnection;
    final visible = manualOverride ?? isOffline;

    final banner = Semantics(
      container: true,
      liveRegion: true,
      label: text,
      excludeSemantics: true,
      child: Material(
        color: theme.colors.destructive,
        child: SafeArea(
          top: position == NetworkBannerPosition.top,
          bottom: position == NetworkBannerPosition.bottom,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: theme.spacing.md,
              vertical: theme.spacing.sm,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.wifi_off,
                  color: theme.colors.onDestructive,
                  size: 16,
                ),
                SizedBox(width: theme.spacing.xs),
                Flexible(
                  child: Text(
                    text,
                    style: theme.typography.footnote.copyWith(
                      color: theme.colors.onDestructive,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    final child = visible
        ? banner
        : const SizedBox(width: double.infinity, height: 0);

    if (reduceMotion(context)) return child;
    return AnimatedSize(
      duration: theme.animation.duration.fast,
      alignment: position == NetworkBannerPosition.top
          ? Alignment.topCenter
          : Alignment.bottomCenter,
      child: child,
    );
  }
}
