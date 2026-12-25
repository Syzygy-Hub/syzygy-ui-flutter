import 'dart:io';

import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_test/flutter_test.dart';
import 'package:syzygy_ui_flutter/syzygy_ui_flutter.dart';

import 'support.dart';

/// Reads the generated class [name] back out of the committed token file, so a
/// theme value that drifts from it fails here.
Map<String, int> generated(String name) {
  final source = File('lib/src/tokens/color_tokens.dart').readAsStringSync();
  final body = source.substring(source.indexOf('class $name {'));
  return {
    for (final m in RegExp(
      r'static const int (\w+) = 0x([0-9A-F]{8});',
    ).allMatches(body.substring(0, body.indexOf('\n}'))))
      m[1]!: int.parse(m[2]!, radix: 16),
  };
}

Map<String, Color> themeValues(SyzygyColors c) => {
  'primary': c.primary,
  'onPrimary': c.onPrimary,
  'primaryMuted': c.primaryMuted,
  'primarySubtle': c.primarySubtle,
  'error': c.error,
  'onError': c.onError,
  'errorMuted': c.errorMuted,
  'destructive': c.destructive,
  'onDestructive': c.onDestructive,
  'destructiveMuted': c.destructiveMuted,
  'success': c.success,
  'onSuccess': c.onSuccess,
  'successMuted': c.successMuted,
  'warning': c.warning,
  'onWarning': c.onWarning,
  'warningMuted': c.warningMuted,
  'background': c.background,
  'surface': c.surface,
  'surfaceSecondary': c.surfaceSecondary,
  'surfaceTertiary': c.surfaceTertiary,
  'onSurface': c.onSurface,
  'textPrimary': c.textPrimary,
  'textSecondary': c.textSecondary,
  'textTertiary': c.textTertiary,
  'textDisabled': c.textDisabled,
  'textInverse': c.textInverse,
  'border': c.border,
  'separator': c.separator,
  'overlay': c.overlay,
  'scrim': c.scrim,
  'link': c.link,
  'focus': c.focus,
  'secondary': c.secondary,
  'disabled': c.disabled,
};

double contrast(Color a, Color b) {
  final x = a.computeLuminance(), y = b.computeLuminance();
  return (x > y ? x + 0.05 : y + 0.05) / (x > y ? y + 0.05 : x + 0.05);
}

void main() {
  test('values-from-file (ui conformance)', () {
    expect(SyzygyTheme.defaultTheme.colors.primary, const Color(0xFF5B52C4));
  });

  test('dark-values (ui conformance)', () {
    expect(SyzygyTheme.dark.colors.primary, const Color(0xFFADA7F0));
  });

  for (final (name, theme) in [
    ('SyzygyColorTokensLight', SyzygyTheme.defaultTheme),
    ('SyzygyColorTokensDark', SyzygyTheme.dark),
    ('SyzygyColorTokensHighContrast', SyzygyTheme.highContrast),
  ]) {
    test('every theme value equals $name', () {
      final tokens = generated(name);
      final values = themeValues(theme.colors);
      expect(values.keys.toSet(), tokens.keys.toSet());
      for (final entry in values.entries) {
        expect(entry.value, Color(tokens[entry.key]!), reason: entry.key);
      }
    });

    test('$name: disabled labels and inverse surface are readable', () {
      final c = theme.colors;
      expect(contrast(c.onDisabled, c.disabled), greaterThan(4.4));
      expect(contrast(c.textInverse, c.textPrimary), greaterThan(4.5));
      expect(contrast(c.primaryMuted, c.textPrimary), greaterThan(4.5));
    });
  }

  test('legacy AppColors read from the same tokens', () {
    for (final (legacy, theme) in [
      (AppColors.light, SyzygyTheme.defaultTheme),
      (AppColors.dark, SyzygyTheme.dark),
      (AppColors.highContrast, SyzygyTheme.highContrast),
    ]) {
      final derived = theme.toThemeData().extension<AppColors>()!;
      expect(legacy.primary, theme.colors.primary);
      expect(legacy.background, derived.background);
      expect(legacy.scrim, derived.scrim);
      expect(legacy.onDisabled, derived.onDisabled);
    }
    expect(
      AppTheme.dark().colorScheme.primary,
      SyzygyTheme.dark.colors.primary,
    );
  });

  test('copyWith', () {
    final colors = SyzygyColors.defaultColors.copyWith(primary: Colors.red);
    expect(colors.primary, Colors.red);
    expect(colors.surface, SyzygyColors.defaultColors.surface);
    expect(colors, isNot(SyzygyColors.defaultColors));
    final theme = SyzygyTheme.defaultTheme.copyWith(colors: colors);
    expect(theme.toThemeData().colorScheme.primary, Colors.red);
    expect(const SyzygyStrings().copyWith(retry: 'Again').retry, 'Again');
  });

  testWidgets('follows the system live, and an explicit theme wins', (
    tester,
  ) async {
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    late SyzygyTheme seen;
    final probe = Builder(
      builder: (context) {
        seen = SyzygyThemeProvider.of(context);
        return PrimaryButton(label: 'Go', onPressed: () {});
      },
    );
    Color? buttonColor() => tester
        .widget<ElevatedButton>(find.byType(ElevatedButton))
        .style!
        .backgroundColor!
        .resolve({});

    await tester.pumpWidget(app(probe));
    expect(seen, SyzygyTheme.defaultTheme);
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    await tester.pumpAndSettle();
    expect(seen, SyzygyTheme.dark);
    expect(buttonColor(), SyzygyTheme.dark.colors.primary);

    await tester.pumpWidget(app(probe, theme: SyzygyTheme.defaultTheme));
    await tester.pumpAndSettle();
    expect(seen, SyzygyTheme.defaultTheme);
    expect(buttonColor(), SyzygyTheme.defaultTheme.colors.primary);
  });

  testWidgets('custom lightTheme and darkTheme switch with the system, live', (
    tester,
  ) async {
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    final light = SyzygyTheme.defaultTheme.copyWith(
      colors: SyzygyColors.defaultColors.copyWith(
        primary: const Color(0xFF00695C),
      ),
    );
    final dark = SyzygyTheme.dark.copyWith(
      colors: SyzygyColors.darkColors.copyWith(
        primary: const Color(0xFF80CBC4),
      ),
    );
    final button = PrimaryButton(label: 'Go', onPressed: () {});
    Color? buttonColor() => tester
        .widget<ElevatedButton>(find.byType(ElevatedButton))
        .style!
        .backgroundColor!
        .resolve({});

    Widget build({SyzygyTheme? theme}) =>
        app(button, lightTheme: light, darkTheme: dark, theme: theme);

    await tester.pumpWidget(build());
    expect(buttonColor(), light.colors.primary);
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    await tester.pumpAndSettle();
    expect(buttonColor(), dark.colors.primary);
    await tester.pumpWidget(build(theme: light));
    await tester.pumpAndSettle();
    expect(buttonColor(), light.colors.primary);
  });

  testWidgets('setTheme(null) goes back to the system', (tester) async {
    late void Function(SyzygyTheme?) set;
    late SyzygyTheme seen;
    await tester.pumpWidget(
      MaterialApp(
        home: SyzygyThemeProvider(
          builder: (context, setTheme) {
            set = setTheme;
            seen = SyzygyThemeProvider.of(context);
            return const SizedBox();
          },
        ),
      ),
    );
    set(SyzygyTheme.highContrast);
    await tester.pump();
    expect(seen, SyzygyTheme.highContrast);
    set(null);
    await tester.pump();
    expect(seen, SyzygyTheme.defaultTheme);
  });

  testWidgets('without a provider it follows the Material brightness', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark(),
        home: const Scaffold(body: ListRow(title: 'Row')),
      ),
    );
    expect(textColor(tester, 'Row'), SyzygyTheme.dark.colors.onSurface);
  });

  testWidgets('a per-component theme reaches its Material parts', (
    tester,
  ) async {
    await tester.pumpWidget(
      app(
        EmptyStateView(
          icon: Icons.inbox,
          title: 'Empty',
          ctaLabel: 'Add',
          onCtaPressed: () {},
          theme: SyzygyTheme.dark,
        ),
      ),
    );
    expect(textColor(tester, 'Empty'), SyzygyTheme.dark.colors.onSurface);
    expect(
      tester
          .widget<ElevatedButton>(find.byType(ElevatedButton))
          .style!
          .backgroundColor!
          .resolve({}),
      SyzygyTheme.dark.colors.primary,
    );
  });

  testWidgets('theme radius and typography reach components', (tester) async {
    await tester.pumpWidget(
      app(const TextInput(label: 'Name'), theme: SyzygyTheme.highContrast),
    );
    final field = tester.widget<TextField>(find.byType(TextField));
    expect(field.style!.fontWeight, FontWeight.w600);
    expect(
      (field.decoration!.enabledBorder! as OutlineInputBorder).borderRadius,
      BorderRadius.zero,
    );
  });

  testWidgets('replaced text styles keep the font family', (tester) async {
    await tester.pumpWidget(
      app(
        Column(
          children: [
            PrimaryButton(label: 'P', onPressed: () {}),
            SecondaryButton(label: 'S', onPressed: () {}),
            GhostButton(label: 'G', onPressed: () {}),
            SegmentedControl<String>(
              options: const ['Seg'],
              selection: 'Seg',
              onChanged: (_) {},
              optionTitle: (o) => o,
            ),
            const Accordion(
              sections: [AccordionSection(title: 'T', child: Text('Body'))],
              initiallyOpenIndexes: {0},
            ),
            opener(
              (context) => ConfirmDialog.show(
                context,
                title: 'Title',
                message: 'Message',
              ),
            ),
          ],
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    final family = SyzygyTheme.defaultTheme
        .toThemeData()
        .textTheme
        .bodyMedium!
        .fontFamily;
    for (final label in ['P', 'S', 'G', 'Seg', 'Body', 'Title', 'Cancel']) {
      final text = tester.widget<RichText>(
        find.descendant(of: find.text(label), matching: find.byType(RichText)),
      );
      expect(text.text.style!.fontFamily, family, reason: label);
    }
  });

  testWidgets('strings can be overridden from the provider', (tester) async {
    await tester.pumpWidget(
      app(
        Column(
          children: [
            ErrorStateView(title: 'x', onRetryPressed: () {}),
            DatePickerField(label: 'd', onDateChange: (_) {}),
            const PasswordStrengthIndicator(password: ''),
            const NetworkStatusBanner(isOffline: true),
            opener(
              (context) =>
                  ConfirmDialog.show(context, title: 't', message: 'm'),
            ),
          ],
        ),
        strings: const SyzygyStrings(
          retry: 'Erneut',
          selectDate: 'Datum',
          passwordWeak: 'Schwach',
          noConnection: 'Offline',
          confirm: 'Ja',
          cancel: 'Nein',
        ),
      ),
    );
    for (final text in ['Erneut', 'Datum', 'Schwach', 'Offline']) {
      expect(find.text(text), findsOneWidget);
    }
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Ja'), findsOneWidget);
    expect(find.text('Nein'), findsOneWidget);
  });

  test('version constant matches the manifests', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final manifest = File('syzygy.yml').readAsStringSync();
    expect(pubspec, contains('\nversion: $kSyzygyUIVersion\n'));
    expect(manifest, contains('\nversion: $kSyzygyUIVersion\n'));
  });
}
