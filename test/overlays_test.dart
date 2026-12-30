import 'package:flutter/material.dart' hide BottomSheet, Chip, Badge, TabBar;
import 'package:flutter_test/flutter_test.dart';
import 'package:syzygy_ui_flutter/syzygy_ui_flutter.dart';

import 'support.dart';

/// The provider below the Navigator, as in older apps.
Widget below(Widget child, SyzygyTheme theme) => MaterialApp(
  home: SyzygyThemeProvider(
    theme: theme,
    builder: (_, __) => Scaffold(body: child),
  ),
);

Color? barrierColor(WidgetTester tester) =>
    tester.widgetList<ModalBarrier>(find.byType(ModalBarrier)).last.color;

void main() {
  const dark = SyzygyTheme.dark;

  for (final (name, wrap) in [
    ('above', (Widget c) => app(c, theme: dark)),
    ('below', (Widget c) => below(c, dark)),
  ]) {
    group('provider $name the Navigator', () {
      testWidgets('dialog is themed, fully visible, scrim translucent', (
        tester,
      ) async {
        bool? result;
        await tester.pumpWidget(
          wrap(
            opener((context) async {
              result = await ConfirmDialog.show(
                context,
                title: 'Delete?',
                message: 'Gone for good.',
              );
            }),
          ),
        );
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();
        final dialog = tester.widget<Dialog>(find.byType(Dialog));
        expect(dialog.backgroundColor, dark.colors.surface);
        expect(textColor(tester, 'Delete?'), dark.colors.onSurface);
        expect(barrierColor(tester), dark.colors.barrier);
        expect(dark.colors.barrier.a, closeTo(0.6, 0.01));
        for (final fade in tester.widgetList<FadeTransition>(
          find.ancestor(
            of: find.text('Delete?'),
            matching: find.byType(FadeTransition),
          ),
        )) {
          expect(fade.opacity.value, 1);
        }
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();
        expect(result, isFalse);
      });

      testWidgets('sheet is themed and does not hide the screen', (
        tester,
      ) async {
        await tester.pumpWidget(
          wrap(
            opener(
              (context) => ActionSheet.show(
                context,
                actions: [ActionSheetItem(label: 'Share', onTap: () {})],
              ),
            ),
          ),
        );
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();
        expect(textColor(tester, 'Share'), dark.colors.onSurface);
        expect(barrierColor(tester), dark.colors.barrier);
        expect(find.text('open'), findsOneWidget);
      });

      testWidgets('toast is themed', (tester) async {
        await tester.pumpWidget(
          wrap(
            opener((context) {
              ToastView.show(context, message: 'Saved');
            }),
          ),
        );
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();
        expect(
          tester.widget<SnackBar>(find.byType(SnackBar)).backgroundColor,
          dark.colors.success,
        );
        expect(textColor(tester, 'Saved'), dark.colors.onSuccess);
      });
    });
  }

  testWidgets('snackbar uses the inverse surface in dark mode', (tester) async {
    var undone = false;
    await tester.pumpWidget(
      app(
        opener(
          (context) => ScaffoldMessenger.of(context).showSnackBar(
            AppSnackbar.build(
              context,
              message: 'Deleted',
              actionLabel: 'Undo',
              onAction: () => undone = true,
            ),
          ),
        ),
        theme: dark,
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<SnackBar>(find.byType(SnackBar)).backgroundColor,
      dark.colors.textPrimary,
    );
    expect(textColor(tester, 'Deleted'), dark.colors.textInverse);
    await tester.tap(find.text('Undo'));
    expect(undone, isTrue);
  });

  testWidgets('snackbar with an action closes after its duration', (
    tester,
  ) async {
    Future<void> open({required bool screenReader}) async {
      await tester.pumpWidget(
        app(
          MediaQuery(
            data: MediaQueryData(accessibleNavigation: screenReader),
            child: opener(
              (context) => ScaffoldMessenger.of(context).showSnackBar(
                AppSnackbar.build(
                  context,
                  message: 'Deleted',
                  actionLabel: 'Undo',
                  onAction: () {},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('Deleted'), findsOneWidget);
      await tester.pump(const Duration(seconds: 4));
      await tester.pumpAndSettle();
    }

    await open(screenReader: false);
    expect(find.text('Deleted'), findsNothing);
    // Someone using a screen reader needs longer to reach the action.
    await open(screenReader: true);
    expect(find.text('Deleted'), findsOneWidget);
  });

  testWidgets('tooltip uses the inverse surface', (tester) async {
    await tester.pumpWidget(
      app(
        const AppTooltip(message: 'Hint', child: Icon(Icons.info)),
        theme: dark,
      ),
    );
    await tester.longPress(find.byIcon(Icons.info));
    await tester.pumpAndSettle();
    final tip = tester.widget<Tooltip>(find.byType(Tooltip));
    expect((tip.decoration! as BoxDecoration).color, dark.colors.textPrimary);
    expect(tip.textStyle!.color, dark.colors.textInverse);
    expect(find.text('Hint'), findsOneWidget);
  });

  testWidgets('modal dialog closes from the scrim', (tester) async {
    await tester.pumpWidget(
      app(
        opener(
          (context) => ModalDialog.show<void>(
            context,
            builder: (_) => const Text('Body'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    expect(find.text('Body'), findsNothing);
  });

  testWidgets('bottom sheet shows content and closes', (tester) async {
    await tester.pumpWidget(
      app(
        opener(
          (context) => BottomSheet.show<void>(
            context,
            builder: (_) => const Text('Sheet'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Sheet'), findsOneWidget);
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    expect(find.text('Sheet'), findsNothing);
  });

  testWidgets('popover opens, follows theme changes and closes', (
    tester,
  ) async {
    Widget build(SyzygyTheme theme) => app(
      const Center(
        child: Popover(content: Text('Info'), child: Text('Trigger')),
      ),
      theme: theme,
    );
    await tester.pumpWidget(build(SyzygyTheme.defaultTheme));
    await tester.tap(find.text('Trigger'));
    await tester.pump();
    Color surface() => tester
        .widget<Material>(
          find
              .ancestor(of: find.text('Info'), matching: find.byType(Material))
              .first,
        )
        .color!;
    expect(surface(), SyzygyTheme.defaultTheme.colors.surface);
    await tester.pumpWidget(build(dark));
    await tester.pumpAndSettle();
    expect(surface(), dark.colors.surface);
    await tester.tapAt(const Offset(5, 5));
    await tester.pump();
    expect(find.text('Info'), findsNothing);
  });

  testWidgets('searchable Dropdown opens below the field and filters', (
    tester,
  ) async {
    await tester.pumpWidget(
      app(
        Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: 300,
            child: Dropdown<String>(
              searchable: true,
              label: 'Country',
              value: null,
              options: const ['USA', 'Cuba'],
              onChanged: (_) {},
              optionTitle: (o) => o,
            ),
          ),
        ),
      ),
    );
    final field = tester.getRect(find.text('Search...'));
    await tester.tap(find.text('Search...'));
    await tester.pumpAndSettle();
    expect(
      tester.getRect(find.byType(TextField)).top,
      greaterThan(field.bottom),
    );
    await tester.enterText(find.byType(TextField), 'cu');
    await tester.pump();
    expect(find.text('USA'), findsNothing);
    await tester.tapAt(const Offset(700, 500));
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsNothing);
  });

  testWidgets('network banner is visible on the first frame when offline', (
    tester,
  ) async {
    await tester.pumpWidget(app(const NetworkStatusBanner(isOffline: true)));
    expect(
      tester.getSize(find.byType(NetworkStatusBanner)).height,
      greaterThan(20),
    );
  });
}
