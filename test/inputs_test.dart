import 'package:flutter/material.dart' hide Chip;
import 'package:flutter_test/flutter_test.dart';
import 'package:syzygy_ui_flutter/syzygy_ui_flutter.dart';

import 'support.dart';

TextEditingController _controller(WidgetTester tester) =>
    tester.widget<TextField>(find.byType(TextField)).controller!;

/// Types one character at a time, as a keyboard would.
Future<void> type(WidgetTester tester, String text) async {
  await tester.showKeyboard(find.byType(TextField));
  for (final char in text.split('')) {
    final current = _controller(tester).text;
    tester.testTextInput.updateEditingValue(
      TextEditingValue(
        text: '$current$char',
        selection: TextSelection.collapsed(offset: current.length + 1),
      ),
    );
    await tester.pump();
  }
}

void main() {
  group('ui conformance: currency', () {
    const cases = <(String, Locale, String, double?)>[
      ('dot-locale-grouping', Locale('en', 'US'), '1,250', 1250),
      ('dot-locale-comma-decimal', Locale('en', 'US'), '12,50', 12.5),
      ('comma-locale', Locale('de', 'DE'), '1.250,75', 1250.75),
      ('trailing-separator', Locale('en', 'US'), '12.', 12),
      ('order-kept', Locale('en', 'US'), '1234567', 1234567),
      ('fraction-limit', Locale('en', 'US'), '1.999', 1.99),
      ('empty-is-none', Locale('en', 'US'), '', null),
    ];

    for (final (id, locale, typed, value) in cases) {
      test('$id (parser)', () {
        final result = parseCurrencyInput(
          typed,
          decimalSeparator: decimalSeparatorForLocale(locale),
        );
        expect(result.value, value);
      });

      testWidgets('$id (typed)', (tester) async {
        double? reported;
        await tester.pumpWidget(
          app(CurrencyInput(locale: locale, onChanged: (v) => reported = v)),
        );
        // Start from a value, so that "empty" must actively report none.
        await type(tester, '5');
        await tester.enterText(find.byType(TextField), '');
        expect(reported, isNull);
        await type(tester, typed);
        expect(reported, value);
        if (id == 'trailing-separator') {
          expect(_controller(tester).text, '12.');
        }
        if (id == 'order-kept') expect(_controller(tester).text, typed);
      });
    }
  });

  group('currency', () {
    testWidgets('typing never reorders or reformats', (tester) async {
      await tester.pumpWidget(app(const CurrencyInput()));
      await type(tester, '1234.50');
      expect(_controller(tester).text, '1234.50');
    });

    testWidgets('a third fraction digit is refused', (tester) async {
      await tester.pumpWidget(app(const CurrencyInput()));
      await type(tester, '1.999');
      expect(_controller(tester).text, '1.99');
    });

    testWidgets('JPY has no fraction digits', (tester) async {
      double? reported;
      await tester.pumpWidget(
        app(CurrencyInput(currencyCode: 'JPY', onChanged: (v) => reported = v)),
      );
      await type(tester, '12.5');
      expect(_controller(tester).text, '12.');
      expect(reported, 12);
      await tester.enterText(find.byType(TextField), '1,250');
      expect(reported, 1250);
    });

    testWidgets('external value changes update and clear the field', (
      tester,
    ) async {
      final reported = <double?>[];
      Widget build(double? value) =>
          app(CurrencyInput(value: value, onChanged: reported.add));
      await tester.pumpWidget(build(1250.5));
      expect(_controller(tester).text, '1,250.50');
      await tester.pumpWidget(build(7));
      expect(_controller(tester).text, '7.00');
      await tester.pumpWidget(build(null));
      expect(_controller(tester).text, '');
      expect(reported, isEmpty, reason: 'the parent already knows');
    });

    testWidgets('value is formatted for a comma locale', (tester) async {
      await tester.pumpWidget(
        app(const CurrencyInput(value: 1250.75, locale: Locale('de', 'DE'))),
      );
      expect(_controller(tester).text, '1.250,75');
    });

    testWidgets('a locale change reformats the amount', (tester) async {
      Widget build(String language) =>
          app(CurrencyInput(value: 1250.75, locale: Locale(language)));
      await tester.pumpWidget(build('en'));
      expect(_controller(tester).text, '1,250.75');
      await tester.pumpWidget(build('de'));
      expect(_controller(tester).text, '1.250,75');
    });

    testWidgets('clearing the controller reports null', (tester) async {
      final controller = TextEditingController(text: '12');
      final reported = <double?>[];
      await tester.pumpWidget(
        app(CurrencyInput(controller: controller, onChanged: reported.add)),
      );
      controller.clear();
      expect(reported, [null]);
    });

    test('locale separators and fraction digits', () {
      expect(decimalSeparatorForLocale(const Locale('fr', 'FR')), ',');
      expect(decimalSeparatorForLocale(const Locale('de', 'CH')), '.');
      expect(decimalSeparatorForLocale(const Locale('es', 'MX')), '.');
      expect(currencyFractionDigits('jpy'), 0);
      expect(currencyFractionDigits('USD'), 2);
      expect(currencyFractionDigits('KWD'), 3);
    });
  });

  group('phone', () {
    test('international-kept (ui conformance)', () {
      expect(normalizePhoneNumber('+91 98765 43210'), '+919876543210');
    });

    test('max-fifteen (ui conformance)', () {
      expect(normalizePhoneNumber('12345678901234567'), '123456789012345');
    });

    testWidgets('international-kept and max-fifteen typed into the field', (
      tester,
    ) async {
      PhoneNumberValue? reported;
      await tester.pumpWidget(app(PhoneInput(onChanged: (v) => reported = v)));
      await tester.enterText(find.byType(TextField), '+91 98765 43210');
      expect(reported!.raw, '+919876543210');
      expect(reported!.e164, '+919876543210');
      expect(reported!.formatted, '+91 98765 43210');
      await tester.enterText(find.byType(TextField), '12345678901234567');
      expect(reported!.raw, '123456789012345');
      expect(_controller(tester).text, '123456789012345');
    });

    testWidgets('dial code is applied to national numbers, clearing is empty', (
      tester,
    ) async {
      PhoneNumberValue? reported;
      await tester.pumpWidget(app(PhoneInput(onChanged: (v) => reported = v)));
      await tester.enterText(find.byType(TextField), '(555) 123-4567');
      expect(reported!.raw, '5551234567');
      expect(reported!.formatted, '+1 (555) 123-4567');
      expect(reported!.e164, '+15551234567');
      await tester.enterText(find.byType(TextField), '');
      expect(reported!.raw, '');
      expect(reported!.formatted, '');
      expect(reported!.e164, '');
    });

    testWidgets('picking a country updates the reported number', (
      tester,
    ) async {
      PhoneNumberValue? reported;
      await tester.pumpWidget(app(PhoneInput(onChanged: (v) => reported = v)));
      await tester.enterText(find.byType(TextField), '98765');
      await tester.tap(find.text('🇺🇸 +1'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('India'),
        100,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(find.text('India'));
      await tester.pumpAndSettle();
      expect(reported!.e164, '+9198765');
    });

    testWidgets('external value updates the field', (tester) async {
      await tester.pumpWidget(app(const PhoneInput(value: '123')));
      expect(_controller(tester).text, '(123');
      await tester.pumpWidget(app(const PhoneInput(value: '')));
      expect(_controller(tester).text, '');
    });
  });

  group('one-time code', () {
    Future<List<String>> pump(WidgetTester tester, {int length = 6}) async {
      final codes = <String>[];
      var code = '';
      await tester.pumpWidget(
        app(
          StatefulBuilder(
            builder: (context, setState) => OTPInput(
              length: length,
              code: code,
              onCodeChange: (v) {
                codes.add(v);
                setState(() => code = v);
              },
            ),
          ),
        ),
      );
      return codes;
    }

    testWidgets('paste-strips (ui conformance)', (tester) async {
      final codes = await pump(tester);
      await tester.enterText(find.byType(TextField), '12-34 567');
      await tester.pump();
      expect(codes.last, '123456');
      for (final digit in ['1', '2', '3', '4', '5', '6']) {
        expect(find.text(digit), findsOneWidget);
      }
    });

    testWidgets('pasting over typed digits fills all boxes', (tester) async {
      final codes = await pump(tester);
      await type(tester, '99');
      tester.testTextInput.updateEditingValue(
        const TextEditingValue(
          text: '99123456',
          selection: TextSelection.collapsed(offset: 8),
        ),
      );
      await tester.pump();
      expect(codes.last, '123456');
    });

    testWidgets('backspace removes the previous digit', (tester) async {
      final codes = await pump(tester, length: 4);
      await type(tester, '123');
      tester.testTextInput.updateEditingValue(
        const TextEditingValue(
          text: '12',
          selection: TextSelection.collapsed(offset: 2),
        ),
      );
      await tester.pump();
      expect(codes.last, '12');
      expect(find.text('3'), findsNothing);
    });

    testWidgets('letters are ignored and it asks for autofill', (tester) async {
      await pump(tester, length: 4);
      await tester.enterText(find.byType(TextField), 'ab');
      final field = tester.widget<TextField>(find.byType(TextField));
      expect(field.controller!.text, isEmpty);
      expect(field.autofillHints, [AutofillHints.oneTimeCode]);
    });

    testWidgets('setting an empty code clears every box', (tester) async {
      await tester.pumpWidget(
        app(OTPInput(code: '123456', onCodeChange: (_) {})),
      );
      expect(find.text('6'), findsOneWidget);
      await tester.pumpWidget(app(OTPInput(code: '', onCodeChange: (_) {})));
      expect(_controller(tester).text, isEmpty);
      expect(find.text('6'), findsNothing);
    });
  });

  group('search', () {
    testWidgets('only the latest text is searched, and never twice', (
      tester,
    ) async {
      final searches = <String>[];
      await tester.pumpWidget(
        app(SearchInput(onSearchTextChanged: searches.add)),
      );
      final field = find.byType(TextField);
      await tester.enterText(field, 'c');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.enterText(field, 'ca');
      await tester.pump(const Duration(milliseconds: 400));
      expect(searches, ['ca']);
      await tester.enterText(field, 'cat');
      await tester.enterText(field, 'ca');
      await tester.pump(const Duration(milliseconds: 400));
      expect(searches, ['ca']);
      await tester.tap(find.byTooltip('Clear search'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(searches, ['ca', '']);
    });
  });

  group('other inputs', () {
    testWidgets('secure input shows and hides', (tester) async {
      await tester.pumpWidget(app(const SecureInput(label: 'Password')));
      await tester.tap(find.byTooltip('Show password'));
      await tester.pump();
      expect(find.byTooltip('Hide password'), findsOneWidget);
    });

    testWidgets('secure input never gets keyboard help', (tester) async {
      await tester.pumpWidget(app(const SecureInput(label: 'Password')));
      void expectNoHelp() {
        final field = tester.widget<EditableText>(find.byType(EditableText));
        expect(field.autocorrect, isFalse);
        expect(field.enableSuggestions, isFalse);
        expect(field.textCapitalization, TextCapitalization.none);
      }

      expectNoHelp();
      await tester.tap(find.byTooltip('Show password'));
      await tester.pump();
      expectNoHelp();
    });

    testWidgets('text input can turn autocorrection off', (tester) async {
      bool autocorrect() =>
          tester.widget<EditableText>(find.byType(EditableText)).autocorrect;

      await tester.pumpWidget(app(const TextInput(label: 'Model')));
      expect(autocorrect(), isTrue);
      await tester.pumpWidget(
        app(const TextInput(label: 'Model', autocorrect: false)),
      );
      expect(autocorrect(), isFalse);
    });

    testWidgets('tag input adds and removes', (tester) async {
      var tags = <String>['a'];
      await tester.pumpWidget(
        app(
          StatefulBuilder(
            builder: (context, setState) => TagInput(
              tags: tags,
              onTagsChange: (v) => setState(() => tags = v),
            ),
          ),
        ),
      );
      await tester.enterText(find.byType(TextField), ' b ');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      expect(tags, ['a', 'b']);
      await tester.tap(find.byTooltip('Remove a'));
      await tester.pump();
      expect(tags, ['b']);
    });

    testWidgets('slider moves and reports', (tester) async {
      var value = 0.0;
      await tester.pumpWidget(
        app(
          StatefulBuilder(
            builder: (context, setState) => SliderInput(
              label: 'Volume',
              value: value,
              onChanged: (v) => setState(() => value = v),
            ),
          ),
        ),
      );
      await tester.tap(find.byType(Slider));
      await tester.pump();
      expect(value, closeTo(0.5, 0.01));
      expect(find.text('0.50'), findsOneWidget);
    });

    testWidgets('dropdown selects and follows external value', (tester) async {
      String? chosen;
      Widget build(String value) => app(
        Dropdown<String>(
          label: 'Country',
          value: value,
          options: const ['USA', 'Canada'],
          onChanged: (v) => chosen = v,
          optionTitle: (o) => o,
        ),
      );
      await tester.pumpWidget(build('USA'));
      await tester.tap(find.text('USA'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Canada').last);
      await tester.pumpAndSettle();
      expect(chosen, 'Canada');
      await tester.pumpWidget(build('Canada'));
      expect(find.text('Canada'), findsOneWidget);
    });

    testWidgets('date and time pickers open themed', (tester) async {
      DateTime? picked;
      await tester.pumpWidget(
        app(
          Column(
            children: [
              DatePickerField(
                label: 'Day',
                date: DateTime(2026, 1, 15),
                onDateChange: (d) => picked = d,
              ),
              TimePickerField(label: 'Time', onTimeChange: (_) {}),
            ],
          ),
          theme: SyzygyTheme.dark,
        ),
      );
      await tester.tap(find.text('Day'));
      await tester.pumpAndSettle();
      expect(
        Theme.of(
          tester.element(find.byType(DatePickerDialog)),
        ).colorScheme.primary,
        SyzygyTheme.dark.colors.primary,
      );
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      expect(picked, DateTime(2026, 1, 15));
      await tester.tap(find.text('Time'));
      await tester.pumpAndSettle();
      expect(
        Theme.of(
          tester.element(find.byType(TimePickerDialog)),
        ).colorScheme.primary,
        SyzygyTheme.dark.colors.primary,
      );
    });
  });
}
