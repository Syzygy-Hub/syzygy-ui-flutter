// Internal. Native platforms: redirects, time and size are all checked.
import 'dart:async';
import 'dart:io';
import 'dart:typed_data' show BytesBuilder;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'image_rules.dart';

const _maxRedirects = 5;

/// Downloads [url] and closes [client].
Future<Uint8List> fetchImageBytes(
  Uri url, {
  required HttpClient client,
  int maxBytes = kMaxImageBytes,
  Duration timeout = kImageLoadTimeout,
  void Function(int received, int? total)? onProgress,
}) async {
  Future<Uint8List> load() async {
    var target = url;
    for (var redirects = 0; ; redirects++) {
      if (!isWebAddress(target)) {
        throw ImageLoadFailure(
          redirects == 0
              ? ImageLoadFailure.unsupportedAddress
              : ImageLoadFailure.redirect,
        );
      }
      final request = await client.getUrl(target);
      request.followRedirects = false;
      final response = await request.close();
      final status = response.statusCode;
      if (const {301, 302, 303, 307, 308}.contains(status)) {
        final location = response.headers.value(HttpHeaders.locationHeader);
        await response.drain<void>();
        if (location == null || redirects == _maxRedirects) {
          throw const ImageLoadFailure(ImageLoadFailure.redirect);
        }
        try {
          target = target.resolve(location);
        } on FormatException {
          throw const ImageLoadFailure(ImageLoadFailure.redirect);
        }
        continue;
      }
      if (status < 200 || status >= 300) {
        throw const ImageLoadFailure(ImageLoadFailure.httpStatus);
      }
      final declared = response.contentLength;
      if (declared > maxBytes) {
        throw const ImageLoadFailure(ImageLoadFailure.tooLarge);
      }
      final bytes = BytesBuilder(copy: false);
      await for (final chunk in response) {
        if (bytes.length + chunk.length > maxBytes) {
          throw const ImageLoadFailure(ImageLoadFailure.tooLarge);
        }
        bytes.add(chunk);
        onProgress?.call(bytes.length, declared < 0 ? null : declared);
      }
      if (bytes.isEmpty) {
        throw const ImageLoadFailure(ImageLoadFailure.invalidImage);
      }
      return bytes.takeBytes();
    }
  }

  try {
    return await load().timeout(
      timeout,
      onTimeout: () => throw const ImageLoadFailure(ImageLoadFailure.timeout),
    );
  } on ImageLoadFailure {
    rethrow;
  } catch (_) {
    // The cause can hold the full address, so it is not passed on.
    throw const ImageLoadFailure(ImageLoadFailure.network);
  } finally {
    client.close(force: true);
  }
}

/// A network image held to the limits above.
@immutable
class LimitedNetworkImage extends ImageProvider<LimitedNetworkImage> {
  const LimitedNetworkImage(this.url);

  final Uri url;

  @override
  Future<LimitedNetworkImage> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture<LimitedNetworkImage>(this);

  @override
  ImageStreamCompleter loadImage(
    LimitedNetworkImage key,
    ImageDecoderCallback decode,
  ) {
    final chunks = StreamController<ImageChunkEvent>();
    return MultiFrameImageStreamCompleter(
      codec: _load(key, decode, chunks),
      chunkEvents: chunks.stream,
      scale: 1,
    );
  }

  Future<ui.Codec> _load(
    LimitedNetworkImage key,
    ImageDecoderCallback decode,
    StreamController<ImageChunkEvent> chunks,
  ) async {
    try {
      final bytes = await fetchImageBytes(
        key.url,
        client: HttpClient(),
        onProgress: (received, total) {
          if (chunks.isClosed) return;
          chunks.add(
            ImageChunkEvent(
              cumulativeBytesLoaded: received,
              expectedTotalBytes: total,
            ),
          );
        },
      );
      return await decode(await ui.ImmutableBuffer.fromUint8List(bytes));
    } catch (_) {
      // Not cached, so a later load tries again.
      scheduleMicrotask(() => PaintingBinding.instance.imageCache.evict(key));
      rethrow;
    } finally {
      unawaited(chunks.close());
    }
  }

  @override
  bool operator ==(Object other) =>
      other is LimitedNetworkImage && other.url == url;

  @override
  int get hashCode => url.hashCode;
}

Widget remoteImage({
  required Key key,
  required Uri url,
  required BoxFit fit,
  required String? semanticLabel,
  required Widget Function() loading,
  required Widget Function(String reason) failed,
}) => Image(
  key: key,
  image: LimitedNetworkImage(url),
  fit: fit,
  semanticLabel: semanticLabel,
  excludeFromSemantics: semanticLabel == null,
  loadingBuilder: (context, child, progress) =>
      progress == null ? child : loading(),
  errorBuilder: (context, error, stackTrace) => failed(
    error is ImageLoadFailure ? error.reason : ImageLoadFailure.invalidImage,
  ),
);
