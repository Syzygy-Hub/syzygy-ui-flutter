// Internal. Button tracking.
import 'package:flutter/foundation.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart';

/// [action], also recorded under [name]. Without a name, a logger or an
/// analytics provider it is returned as it is.
VoidCallback? trackedTap(
  VoidCallback? action, {
  required String? name,
  required LoggerProtocol? logger,
  required AnalyticsProvider? analytics,
}) {
  if (action == null || name == null || name.trim().isEmpty) return action;
  if (logger == null && analytics == null) return action;
  return () {
    logger?.info('Button tapped', metadata: {'button': name});
    analytics?.track(
      AnalyticsEvent(
        name: 'button_tap',
        properties: {'button': AnalyticsValue.string(name)},
      ),
    );
    action();
  };
}
