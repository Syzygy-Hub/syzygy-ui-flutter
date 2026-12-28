import 'dart:async';

import 'package:flutter/material.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart';

import '../../theme/theme.dart';
import 'network_status_banner.dart';

/// A [NetworkStatusBanner] that follows a [ConnectivityProvider]. It shows only
/// while the state is disconnected, never for unknown. The provider stays
/// yours: this does not dispose it.
class ConnectivityBanner extends StatefulWidget {
  const ConnectivityBanner({
    super.key,
    required this.provider,
    this.position = NetworkBannerPosition.top,
    this.message,
    this.theme,
  });

  final ConnectivityProvider provider;
  final NetworkBannerPosition position;
  final String? message;
  final SyzygyTheme? theme;

  @override
  State<ConnectivityBanner> createState() => _ConnectivityBannerState();
}

class _ConnectivityBannerState extends State<ConnectivityBanner> {
  late ConnectivityState _state;
  StreamSubscription<ConnectivityState>? _subscription;

  @override
  void initState() {
    super.initState();
    _listen();
  }

  void _listen() {
    _state = widget.provider.state;
    _subscription = widget.provider.stateStream.listen((state) {
      if (state != _state) setState(() => _state = state);
    });
  }

  @override
  void didUpdateWidget(ConnectivityBanner oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.provider, widget.provider)) {
      _subscription?.cancel();
      _listen();
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => NetworkStatusBanner(
    isOffline: _state == ConnectivityState.disconnected,
    position: widget.position,
    message: widget.message,
    theme: widget.theme,
  );
}
