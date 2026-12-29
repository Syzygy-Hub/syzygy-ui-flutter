// 3.5.7 image limits, with a fake client.
import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter_testing.dart';
import 'package:syzygy_ui_flutter/src/images/image_rules.dart';
import 'package:syzygy_ui_flutter/src/images/remote_image_io.dart';
import 'package:syzygy_ui_flutter/src/images/timed_image.dart';
import 'package:syzygy_ui_flutter/syzygy_ui_flutter.dart';

import 'support.dart';

class _Response extends Stream<List<int>> implements HttpClientResponse {
  _Response({
    this.status = 200,
    this.declared = -1,
    this.location,
    Stream<List<int>>? body,
  }) : body = body ?? Stream.value([1, 2, 3]);

  final int status;
  final int declared;
  final String? location;
  final Stream<List<int>> body;
  bool read = false;

  @override
  int get statusCode => status;
  @override
  int get contentLength => declared;
  @override
  HttpHeaders get headers => _Headers(location);

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int>)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    read = true;
    return body.listen(
      onData,
      onError: onError,
      onDone: onDone,
      cancelOnError: cancelOnError,
    );
  }

  @override
  Future<E> drain<E>([E? futureValue]) async => futureValue as E;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Headers implements HttpHeaders {
  _Headers(this.location);
  final String? location;

  @override
  String? value(String name) => location;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Request implements HttpClientRequest {
  _Request(this.response);
  final _Response response;

  @override
  bool followRedirects = true;

  @override
  Future<HttpClientResponse> close() async => response;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Client implements HttpClient {
  _Client(this.answer);
  final _Response Function(Uri url) answer;
  final asked = <Uri>[];
  final requests = <_Request>[];
  bool closed = false;

  @override
  Future<HttpClientRequest> getUrl(Uri url) async {
    asked.add(url);
    final request = _Request(answer(url));
    requests.add(request);
    return request;
  }

  @override
  void close({bool force = false}) => closed = true;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Never produces an image.
class _Stuck extends ImageProvider<_Stuck> {
  @override
  Future<_Stuck> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture(this);

  @override
  ImageStreamCompleter loadImage(_Stuck key, ImageDecoderCallback decode) =>
      OneFrameImageStreamCompleter(Completer<ImageInfo>().future);
}

final _url = Uri.parse('https://img.test/a.png?token=secret');

Matcher _fails(String reason) =>
    throwsA(isA<ImageLoadFailure>().having((e) => e.reason, 'reason', reason));

void main() {
  test('only http and https addresses are accepted', () {
    expect(imageUri('https://img.test/a.png'), isNotNull);
    expect(imageUri('HTTP://img.test/a.png'), isNotNull);
    for (final address in [
      'file:///etc/passwd',
      'data:image/png;base64,AAAA',
      'ftp://img.test/a.png',
      'https:///nohost',
      'a.png',
      'https://[bad',
    ]) {
      expect(
        imageUri(address, base: Uri.parse('file:///app/')),
        isNull,
        reason: address,
      );
    }
    // An address without a host does not load, on the web either.
    final page = Uri.parse('https://app.test/x/');
    for (final address in ['a.png', '/a.png', ' https://img.test/a.png']) {
      expect(imageUri(address, base: page), isNull, reason: address);
    }
    expect(
      imageUri('//img.test/a.png', base: page)?.toString(),
      'https://img.test/a.png',
    );
    expect(imageUri('http://[::1]/a.png')?.host, '::1');
  });

  test('any 2xx is success', () async {
    for (final status in [200, 201, 203, 206, 299]) {
      final client = _Client((_) => _Response(status: status));
      expect(await fetchImageBytes(_url, client: client), [1, 2, 3]);
    }
    for (final status in [199, 300, 304, 500]) {
      final client = _Client((_) => _Response(status: status));
      await expectLater(
        fetchImageBytes(_url, client: client),
        _fails('http_status'),
      );
      expect(client.asked, hasLength(1), reason: 'no retry after $status');
    }
  });

  test('five redirects are followed, a sixth is refused', () async {
    _Client hops(int count) {
      var left = count;
      return _Client(
        (_) => left-- > 0
            ? _Response(status: 302, location: '/next')
            : _Response(),
      );
    }

    expect(await fetchImageBytes(_url, client: hops(5)), [1, 2, 3]);
    await expectLater(
      fetchImageBytes(_url, client: hops(6)),
      _fails('redirect'),
    );
  });

  test('a redirect to an address that cannot be read is redirect', () async {
    for (final location in ['https://[bad', 'https:///nohost']) {
      await expectLater(
        fetchImageBytes(
          _url,
          client: _Client((_) => _Response(status: 302, location: location)),
        ),
        _fails('redirect'),
      );
    }
  });

  test('a download is returned and the client closed', () async {
    final client = _Client((_) => _Response());
    expect(await fetchImageBytes(_url, client: client), [1, 2, 3]);
    expect(client.closed, isTrue);
    expect(client.requests.single.followRedirects, isFalse);
  });

  test('redirects are followed to web addresses only', () async {
    final ok = _Client(
      (url) => url.path == '/b.png'
          ? _Response()
          : _Response(status: 302, location: '/b.png'),
    );
    expect(await fetchImageBytes(_url, client: ok), [1, 2, 3]);
    expect(ok.asked.last.toString(), 'https://img.test/b.png');

    final bad = _Client(
      (_) => _Response(status: 301, location: 'ftp://img.test/a'),
    );
    await expectLater(fetchImageBytes(_url, client: bad), _fails('redirect'));
    expect(bad.asked, hasLength(1));

    final loop = _Client((_) => _Response(status: 307, location: '/again'));
    await expectLater(fetchImageBytes(_url, client: loop), _fails('redirect'));
  });

  test('a declared length over the limit is refused unread', () async {
    final response = _Response(declared: 11);
    await expectLater(
      fetchImageBytes(_url, client: _Client((_) => response), maxBytes: 10),
      _fails('too_large'),
    );
    expect(response.read, isFalse);
  });

  test('the limit also applies while reading', () async {
    Stream<List<int>> chunks(int n) =>
        Stream.fromIterable(List.generate(n, (_) => List.filled(5, 0)));
    expect(
      await fetchImageBytes(
        _url,
        client: _Client((_) => _Response(body: chunks(2))),
        maxBytes: 10,
      ),
      hasLength(10),
    );
    await expectLater(
      fetchImageBytes(
        _url,
        client: _Client((_) => _Response(body: chunks(3))),
        maxBytes: 10,
      ),
      _fails('too_large'),
    );
    expect(kMaxImageBytes, 10 * 1024 * 1024);
  });

  test('a slow load times out and the connection is closed', () async {
    final body = StreamController<List<int>>();
    addTearDown(body.close);
    final client = _Client((_) => _Response(body: body.stream));
    await expectLater(
      fetchImageBytes(
        _url,
        client: client,
        timeout: const Duration(milliseconds: 20),
      ),
      _fails('timeout'),
    );
    expect(client.closed, isTrue);
    expect(kImageLoadTimeout, const Duration(seconds: 15));
  });

  test('status, empty body and transport errors', () async {
    await expectLater(
      fetchImageBytes(_url, client: _Client((_) => _Response(status: 404))),
      _fails('http_status'),
    );
    await expectLater(
      fetchImageBytes(
        _url,
        client: _Client((_) => _Response(body: const Stream.empty())),
      ),
      _fails('invalid_image'),
    );
    await expectLater(
      fetchImageBytes(
        _url,
        client: _Client((_) => throw SocketException('no route to $_url')),
      ),
      _fails('network'),
    );
  });

  for (final (url, host, reason) in [
    ('https://img.test/a.png?token=secret', 'img.test', 'http_status'),
    ('ftp://files.test/secret.png', 'files.test', 'unsupported_address'),
    ('ftp://[::1]/secret.png', '::1', 'unsupported_address'),
  ]) {
    testWidgets('a $reason failure shows the fallback, records host only', (
      t,
    ) async {
      final logger = MockLogger();
      final analytics = SpyAnalyticsProvider();
      final view = LazyImageView(
        url: url,
        logger: logger,
        analytics: analytics,
      );
      // flutter_test answers every request with 400.
      await t.pumpWidget(app(view));
      await t.pumpAndSettle();
      await t.pumpWidget(app(view));
      await t.pumpAndSettle();

      expect(find.byIcon(Icons.broken_image_outlined), findsOneWidget);
      expect(logger.entries.single.level, LogLevel.warning);
      expect(logger.entries.single.metadata, {'host': host, 'reason': reason});
      final event = analytics.eventsNamed('image_load_failed').single;
      expect(event.properties, {
        'host': AnalyticsValue.string(host),
        'reason': AnalyticsValue.string(reason),
      });
    });
  }

  testWidgets('no address records nothing', (t) async {
    final logger = MockLogger();
    for (final url in [null, '', '  ']) {
      await t.pumpWidget(app(LazyImageView(url: url, logger: logger)));
      await t.pumpAndSettle();
    }
    expect(logger.entries, isEmpty);
  });

  testWidgets('the web image gives up after its time limit', (t) async {
    final reasons = <String>[];
    await t.pumpWidget(
      app(
        TimedImage(
          image: _Stuck(),
          fit: BoxFit.cover,
          semanticLabel: null,
          loading: () => const Text('loading'),
          failed: (reason) {
            reasons.add(reason);
            return const Text('failed');
          },
        ),
      ),
    );
    await t.pump(const Duration(seconds: 14));
    expect(find.text('failed'), findsNothing);
    await t.pump(const Duration(seconds: 2));
    expect(find.text('failed'), findsOneWidget);
    expect(reasons, ['timeout']);
  });
}
