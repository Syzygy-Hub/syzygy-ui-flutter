import 'package:flutter/material.dart' hide Badge, BottomSheet, Chip, TabBar;
import 'package:flutter/rendering.dart' show SemanticsNode;
import 'package:flutter_test/flutter_test.dart';
import 'package:syzygy_ui_flutter/syzygy_ui_flutter.dart';

import 'gallery.dart';
import 'support.dart';

void main() {
  testWidgets('interactive components meet tap target and label guidelines', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    tester.view.physicalSize = const Size(1200, 8000);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    for (final page in galleryPages.entries) {
      await tester.pumpWidget(app(SingleChildScrollView(child: page.value())));
      await tester.pump(const Duration(milliseconds: 400));
      await expectLater(
        tester,
        meetsGuideline(androidTapTargetGuideline),
        reason: page.key,
      );
      await expectLater(
        tester,
        meetsGuideline(labeledTapTargetGuideline),
        reason: page.key,
      );
    }
    handle.dispose();
  });

  for (final (name, theme) in [
    ('light', SyzygyTheme.defaultTheme),
    ('dark', SyzygyTheme.dark),
  ]) {
    testWidgets('$name text meets the contrast guideline', (tester) async {
      final handle = tester.ensureSemantics();
      tester.view.physicalSize = const Size(1200, 8000);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      for (final page in galleryPages.entries) {
        await tester.pumpWidget(
          app(
            SingleChildScrollView(child: page.value()),
            theme: theme,
            reduceMotion: true,
          ),
        );
        await tester.pumpAndSettle(
          const Duration(milliseconds: 100),
          EnginePhase.sendSemanticsUpdate,
          const Duration(seconds: 2),
        );
        await expectLater(
          tester,
          meetsGuideline(textContrastGuideline),
          reason: page.key,
        );
      }
      handle.dispose();
    });
  }

  testWidgets('large text does not overflow or clip', (tester) async {
    tester.view.physicalSize = const Size(720, 1400);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    for (final page in galleryPages.entries) {
      await tester.pumpWidget(
        app(SingleChildScrollView(child: page.value()), textScale: 2.0),
      );
      await tester.pump(const Duration(milliseconds: 400));
      expect(tester.takeException(), isNull, reason: page.key);
    }
  });

  testWidgets('buttons grow with large text instead of clipping', (
    tester,
  ) async {
    await tester.pumpWidget(
      app(
        Center(
          child: PrimaryButton(label: 'Continue', onPressed: () {}),
        ),
        textScale: 3,
      ),
    );
    final button = tester.getSize(find.byType(ElevatedButton));
    final label = tester.getSize(find.text('Continue'));
    expect(button.height, greaterThan(label.height));
  });

  testWidgets('labels, values, states and actions', (tester) async {
    final handle = tester.ensureSemantics();
    var rating = 0;
    await tester.pumpWidget(
      app(
        SingleChildScrollView(
          child: Column(
            children: [
              const TextInput(label: 'Email'),
              const ProgressBar(progress: 0.5),
              const CircularProgress(progress: 0.25),
              DatePickerField(
                label: 'Birthday',
                date: DateTime(2026, 1, 2),
                onDateChange: (_) {},
              ),
              StarRatingView(rating: 2, onRatingChanged: (v) => rating = v),
              const CountBadge(count: 3),
              const LazyImageView(url: null),
              PrimaryButton(label: 'Save', isLoading: true, onPressed: () {}),
              CheckboxInput(label: 'Terms', value: true, onChanged: (_) {}),
              const Accordion(
                sections: [AccordionSection(title: 'More', child: Text('x'))],
              ),
            ],
          ),
        ),
      ),
    );

    SemanticsNode node(Pattern label) =>
        tester.getSemantics(find.bySemanticsLabel(label).first);

    expect(find.bySemanticsLabel(RegExp('^Email')), findsOneWidget);
    expect(node('Progress').value, '50 percent');
    expect(find.bySemanticsLabel('Progress'), findsNWidgets(2));
    expect(node('Birthday').value, '2026-01-02');
    expect(find.bySemanticsLabel('3 unread'), findsOneWidget);
    expect(find.bySemanticsLabel('Image failed to load'), findsOneWidget);
    expect(node('Save').value, 'Loading');
    expect(node('Terms').getSemanticsData().label, 'Terms');
    tester.semantics.tap(find.semantics.byLabel('4 stars'));
    expect(rating, 4);
    tester.semantics.tap(find.semantics.byLabel('More'));
    // The loading spinner never settles.
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('x'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('decorative images are hidden', (tester) async {
    await tester.pumpWidget(
      app(const LazyImageView(url: 'https://example.invalid/a.png')),
    );
    expect(
      tester.widget<Image>(find.byType(Image)).excludeFromSemantics,
      isTrue,
    );
    await tester.pumpAndSettle();
  });

  testWidgets('reduced motion stops the placeholder and skips animations', (
    tester,
  ) async {
    await tester.pumpWidget(
      app(
        const Column(
          children: [
            SkeletonView(),
            NetworkStatusBanner(isOffline: true),
            Accordion(
              sections: [AccordionSection(title: 'T', child: Text('body'))],
              initiallyOpenIndexes: {0},
            ),
          ],
        ),
        reduceMotion: true,
      ),
    );
    expect(tester.hasRunningAnimations, isFalse);
    expect(find.byType(AnimatedSize), findsNothing);
    expect(find.byType(AnimatedCrossFade), findsNothing);
    expect(find.text('body'), findsOneWidget);
  });

  testWidgets('a new image url is loaded after a failure', (tester) async {
    Widget build(String url) => app(LazyImageView(url: url));
    await tester.pumpWidget(build('https://example.invalid/a.png'));
    await tester.pumpAndSettle();
    final first = tester.state(find.byType(Image));
    expect(find.byIcon(Icons.broken_image_outlined), findsOneWidget);
    await tester.pumpWidget(build('https://example.invalid/b.png'));
    expect(tester.state(find.byType(Image)), isNot(same(first)));
    await tester.pumpAndSettle();
  });

  testWidgets('pager honours the start page', (tester) async {
    await tester.pumpWidget(
      app(
        const PagerView(initialPage: 1, children: [Text('one'), Text('two')]),
      ),
    );
    expect(find.text('two'), findsOneWidget);
    expect(find.text('one'), findsNothing);
  });
}
