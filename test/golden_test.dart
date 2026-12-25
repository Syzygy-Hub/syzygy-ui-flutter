// Light and dark snapshots. Font rendering differs between platforms, so the
// images are compared only on macOS, where they are generated:
//   flutter test --update-goldens test/golden_test.dart
import 'dart:io';

import 'package:flutter/material.dart' hide Badge, BottomSheet, Chip, TabBar;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:syzygy_ui_flutter/syzygy_ui_flutter.dart';

import 'gallery.dart';
import 'support.dart';

Future<void> _loadFonts() async {
  final root = Platform.environment['FLUTTER_ROOT'];
  final dir = '$root/bin/cache/artifacts/material_fonts';
  Future<void> load(String family, List<String> files) async {
    final loader = FontLoader(family);
    for (final file in files) {
      final bytes = File('$dir/$file').readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  }

  await load('Roboto', [
    'Roboto-Regular.ttf',
    'Roboto-Medium.ttf',
    'Roboto-Bold.ttf',
    'Roboto-Black.ttf',
  ]);
  await load('MaterialIcons', ['MaterialIcons-Regular.otf']);
}

const _height = <String, double>{
  'buttons': 720,
  'inputs': 940,
  'controls': 1000,
  'display': 900,
  'feedback': 1020,
  'navigation': 620,
};

final _overlays = <String, void Function(BuildContext)>{
  'dialog': (c) => ConfirmDialog.show(
    c,
    title: 'Delete item?',
    message: 'This cannot be undone.',
    isDestructive: true,
  ),
  'sheet': (c) => ActionSheet.show(
    c,
    actions: [
      ActionSheetItem(label: 'Share', onTap: () {}),
      ActionSheetItem(label: 'Delete', isDestructive: true, onTap: () {}),
    ],
  ),
  'snackbar': (c) => ScaffoldMessenger.of(c).showSnackBar(
    AppSnackbar.build(
      c,
      message: 'Item deleted',
      actionLabel: 'Undo',
      onAction: () {},
    ),
  ),
};

void main() {
  final skip = !Platform.isMacOS;

  setUpAll(() async {
    if (!skip) await _loadFonts();
  });

  void golden(
    String name,
    Size size,
    SyzygyTheme theme,
    Widget Function() body, {
    Future<void> Function(WidgetTester)? act,
  }) {
    testWidgets('golden $name', (tester) async {
      debugDisableShadows = false;
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(app(body(), theme: theme, reduceMotion: true));
      await tester.pump(const Duration(milliseconds: 500));
      if (act != null) await act(tester);
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/$name.png'),
      );
      debugDisableShadows = true;
    }, skip: skip);
  }

  for (final (mode, theme) in [
    ('light', SyzygyTheme.defaultTheme),
    ('dark', SyzygyTheme.dark),
  ]) {
    for (final page in galleryPages.entries) {
      golden(
        '${page.key}_$mode',
        Size(360, _height[page.key]!),
        theme,
        page.value,
      );
    }
    for (final overlay in _overlays.entries) {
      golden(
        '${overlay.key}_$mode',
        const Size(360, 480),
        theme,
        () => Center(child: opener(overlay.value)),
        act: (tester) async {
          await tester.tap(find.text('open'));
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));
        },
      );
    }
  }
}
