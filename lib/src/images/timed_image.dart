// Internal. An image that gives up after a time limit, used on the web.
import 'dart:async';

import 'package:flutter/material.dart';

import 'image_rules.dart';

class TimedImage extends StatefulWidget {
  const TimedImage({
    super.key,
    required this.image,
    required this.fit,
    required this.semanticLabel,
    required this.loading,
    required this.failed,
    this.timeout = kImageLoadTimeout,
  });

  final ImageProvider image;
  final BoxFit fit;
  final String? semanticLabel;
  final Widget Function() loading;
  final Widget Function(String reason) failed;
  final Duration timeout;

  @override
  State<TimedImage> createState() => _TimedImageState();
}

class _TimedImageState extends State<TimedImage> {
  late final Timer _timer;
  bool _timedOut = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.timeout, () => setState(() => _timedOut = true));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_timedOut) return widget.failed(ImageLoadFailure.timeout);
    return Image(
      image: widget.image,
      fit: widget.fit,
      semanticLabel: widget.semanticLabel,
      excludeFromSemantics: widget.semanticLabel == null,
      frameBuilder: (context, child, frame, synchronous) {
        if (frame != null || synchronous) _timer.cancel();
        return child;
      },
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : widget.loading(),
      errorBuilder: (context, error, stackTrace) {
        _timer.cancel();
        return widget.failed(ImageLoadFailure.network);
      },
    );
  }
}
