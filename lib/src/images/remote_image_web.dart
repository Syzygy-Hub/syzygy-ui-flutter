// Internal. The web: the browser loads the image and follows redirects, so
// only the address and the time limit apply.
import 'package:flutter/material.dart';

import 'timed_image.dart';

Widget remoteImage({
  required Key key,
  required Uri url,
  required BoxFit fit,
  required String? semanticLabel,
  required Widget Function() loading,
  required Widget Function(String reason) failed,
}) => TimedImage(
  key: key,
  image: NetworkImage(url.toString()),
  fit: fit,
  semanticLabel: semanticLabel,
  loading: loading,
  failed: failed,
);
