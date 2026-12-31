// 3.5.7: forms, state views, offline banner, dates, paging and tracking.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter_testing.dart';
import 'package:syzygy_ui_flutter/src/utils/input_parsing.dart'
    show toAsciiDigits;
import 'package:syzygy_ui_flutter/syzygy_ui_flutter.dart';

import 'support.dart';

class _Error extends SyzygyError {
  const _Error(this.code, this.message);

  @override
  final SyzygyErrorCode code;
  @override
  final String message;
  @override
  SyzygyErrorSeverity get severity => SyzygyErrorSeverity.error;
  @override
  Object? get underlyingError => null;
}

const _retryable = _Error(SyzygyErrorCode.timeout, 'Took too long');
const _final = _Error(SyzygyErrorCode.forbidden, 'Not allowed');

class _Rule extends ValidationRule<String> {
  const _Rule(this.message, this.test);

  final String message;
  final bool Function(String) test;

  @override
  ValidationResult validate(String value) =>
      test(value) ? const Valid() : Invalid([message]);
}

final _rules = <ValidationRule<String>>[
  _Rule('Required', (v) => v.isNotEmpty),
  _Rule('Too short', (v) => v.length > 2),
];

SyzygyPage<int> _page(int number, {int total = 6}) => SyzygyPage(
  items: [for (var i = 0; i < 3; i++) (number - 1) * 3 + i],
  totalCount: total,
  pageNumber: number,
  pageSize: 3,
);

void main() {
  group('forms', () {
    test('every message is returned', () {
      expect(validationMessages('', _rules), ['Required', 'Too short']);
      expect(validationMessages('abc', _rules), isEmpty);
    });

    Widget field(String value, {bool showErrors = false, String? error}) => app(
      ValidatedFormField<String>(
        label: 'Name',
        value: value,
        rules: _rules,
        showErrors: showErrors,
        error: error,
        child: const SizedBox(),
      ),
    );

    testWidgets('the first message shows once the value changes', (t) async {
      await t.pumpWidget(field(''));
      expect(find.text('Required'), findsNothing);
      await t.pumpWidget(field('a'));
      expect(find.text('Too short'), findsOneWidget);
      // Back at the starting value it stays checked.
      await t.pumpWidget(field(''));
      expect(find.text('Required'), findsOneWidget);
      expect(find.text('Too short'), findsNothing);
    });

    testWidgets('showErrors shows at once, an explicit error wins', (t) async {
      await t.pumpWidget(field('', showErrors: true));
      expect(find.text('Required'), findsOneWidget);
      await t.pumpWidget(field('', showErrors: true, error: 'Taken'));
      expect(find.text('Taken'), findsOneWidget);
      expect(find.text('Required'), findsNothing);
      // An empty error is no error: the rule message shows.
      await t.pumpWidget(field('', showErrors: true, error: ''));
      expect(find.text('Required'), findsOneWidget);
    });
  });

  group('screen state', () {
    testWidgets('error view offers retry only when it can help', (t) async {
      var retries = 0;
      await t.pumpWidget(
        app(SyzygyErrorView(error: _retryable, retry: () => retries++)),
      );
      expect(find.text('Something went wrong'), findsOneWidget);
      expect(find.text('Took too long'), findsOneWidget);
      await t.tap(find.text('Retry'));
      expect(retries, 1);

      await t.pumpWidget(app(SyzygyErrorView(error: _final, retry: () {})));
      expect(find.text('Retry'), findsNothing);
      await t.pumpWidget(app(const SyzygyErrorView(error: _retryable)));
      expect(find.text('Retry'), findsNothing);
    });

    Widget view(LoadState<String> state) => app(
      LoadStateView<String>(
        state: state,
        retry: () {},
        content: (_, value) => Text(value),
      ),
    );

    testWidgets('LoadStateView shows each state', (t) async {
      await t.pumpWidget(view(const LoadState()));
      expect(find.byType(LoadingView), findsOneWidget);
      await t.pumpWidget(view(const LoadState.empty()));
      expect(find.text('Nothing here yet'), findsOneWidget);
      expect(find.text('There is nothing to show.'), findsOneWidget);
      await t.pumpWidget(view(const LoadState.failed(_retryable)));
      expect(find.byType(SyzygyErrorView), findsOneWidget);
      await t.pumpWidget(view(const LoadState.loading(previous: 'old')));
      expect(find.text('old'), findsOneWidget);
      expect(find.byType(LoadingView), findsNothing);
      await t.pumpWidget(
        view(const LoadState.failed(_retryable, previous: 'old')),
      );
      expect(find.text('old'), findsOneWidget);
      expect(find.byType(InlineAlert), findsOneWidget);
      expect(find.byType(SyzygyErrorView), findsNothing);
      expect(find.text('Retry'), findsOneWidget);
      await t.pumpWidget(view(const LoadState.failed(_final, previous: 'old')));
      expect(find.text('Retry'), findsNothing);
    });

    testWidgets('the banner follows a provider and leaves it open', (t) async {
      final provider = MockConnectivityProvider(ConnectivityState.unknown);
      addTearDown(provider.dispose);
      await t.pumpWidget(app(ConnectivityBanner(provider: provider)));
      final text = find.text('No internet connection');
      expect(text, findsNothing);
      for (final (state, matcher) in [
        (ConnectivityState.disconnected, findsOneWidget),
        (ConnectivityState.connected, findsNothing),
        (ConnectivityState.disconnected, findsOneWidget),
        (ConnectivityState.unknown, findsNothing),
      ]) {
        provider.setState(state);
        await t.pumpAndSettle();
        expect(text, matcher, reason: state.name);
      }
      await t.pumpWidget(app(const SizedBox()));
      // Still usable: a closed stream would throw here.
      provider.setState(ConnectivityState.connected);
    });
  });

  group('dates', () {
    const formatter = SyzygyDateFormatter(
      timeZoneOffset: Duration(hours: 5, minutes: 30),
    );
    final moment = SyzygyTimestamp(
      DateTime.utc(2026, 3, 5, 20, 45).millisecondsSinceEpoch,
    );

    String format(SyzygyDateStyle style, [Duration ago = Duration.zero]) =>
        formatter.format(
          timestamp: moment,
          style: style,
          now: SyzygyTimestamp(
            moment.millisecondsSinceEpoch + ago.inMilliseconds,
          ),
        );

    test('styles in a set time zone', () {
      expect(format(SyzygyDateStyle.short), '03/06/2026');
      expect(format(SyzygyDateStyle.medium), 'Mar 6, 2026');
      expect(format(SyzygyDateStyle.time), '2:15 AM');
    });

    test('relative wording, past and future', () {
      String at(Duration d) => format(SyzygyDateStyle.relative, d);
      expect(at(const Duration(seconds: 59)), 'just now');
      expect(at(const Duration(minutes: 5)), '5 min ago');
      expect(at(const Duration(hours: 3)), '3 h ago');
      expect(at(const Duration(days: 1)), '1 day ago');
      expect(at(const Duration(days: 4)), '4 days ago');
      expect(at(const Duration(minutes: -5)), 'in 5 min');
      expect(at(const Duration(hours: -3)), 'in 3 h');
      expect(at(const Duration(days: -4)), 'in 4 days');
    });

    test('a locale is loaded from a delegate', () async {
      final loaded = await SyzygyDateFormatter.load(
        const Locale('en'),
        delegate: DefaultMaterialLocalizations.delegate,
        timeZoneOffset: Duration.zero,
        use24Hour: true,
      );
      expect(
        loaded.format(
          timestamp: moment,
          style: SyzygyDateStyle.time,
          now: moment,
        ),
        '20:45',
      );
    });

    testWidgets('the date field and text use a formatter and style', (t) async {
      final date = DateTime(2026, 3, 5);
      Widget picker({DateFormatting? formatter, SyzygyDateStyle? style}) => app(
        DatePickerField(
          label: 'Date',
          date: date,
          onDateChange: (_) {},
          formatter: formatter,
          style: style,
        ),
      );
      await t.pumpWidget(picker());
      expect(find.text('2026-03-05'), findsOneWidget);
      await t.pumpWidget(picker(style: SyzygyDateStyle.medium));
      expect(find.text('Mar 5, 2026'), findsOneWidget);
      await t.pumpWidget(picker(formatter: const SyzygyDateFormatter()));
      expect(find.text('Mar 5, 2026'), findsOneWidget);

      await t.pumpWidget(
        app(
          const FormattedDateText(
            timestamp: SyzygyTimestamp(0),
            now: SyzygyTimestamp(120000),
            style: SyzygyDateStyle.relative,
          ),
          strings: SyzygyStrings(minutesAgo: (n) => '$n Minuten'),
        ),
      );
      expect(find.text('2 Minuten'), findsOneWidget);
    });
  });

  group('paged list', () {
    var next = 0;
    var retries = 0;
    setUp(() => next = retries = 0);

    Widget list(LoadState<SyzygyPage<int>> state) => app(
      PagedList<int>(
        state: state,
        loadNext: () => next++,
        retry: () => retries++,
        row: (_, item) => SizedBox(height: 40, child: Text('row $item')),
      ),
    );

    testWidgets('asks once for each page, only while there is more', (t) async {
      final first = LoadState.loaded(_page(1));
      await t.pumpWidget(list(first));
      await t.pump();
      await t.pumpWidget(list(first));
      await t.pump();
      expect(next, 1);

      await t.pumpWidget(list(appendPage(first, _page(2))));
      await t.pump();
      expect(find.text('row 5'), findsOneWidget);
      expect(next, 1);
    });

    testWidgets('asks again for a new page value and after a reload', (
      t,
    ) async {
      final page = _page(1);
      await t.pumpWidget(list(LoadState.loaded(page)));
      await t.pump();
      await t.pumpWidget(list(LoadState.loaded(_page(1))));
      await t.pump();
      expect(next, 2);

      await t.pumpWidget(list(LoadState.loaded(page)));
      await t.pump();
      await t.pumpWidget(list(const LoadState()));
      await t.pump();
      next = 0;
      await t.pumpWidget(list(LoadState.loaded(page)));
      await t.pump();
      expect(next, 1);
    });

    testWidgets('does not ask before the last row appears', (t) async {
      final long = SyzygyPage(
        items: List.generate(100, (i) => i),
        totalCount: 200,
        pageNumber: 1,
        pageSize: 100,
      );
      await t.pumpWidget(list(LoadState.loaded(long)));
      await t.pump();
      expect(next, 0);
      await t.scrollUntilVisible(find.text('row 99'), 500);
      expect(next, 1);
    });

    testWidgets('never asks while loading or after a failure', (t) async {
      await t.pumpWidget(list(LoadState.loading(previous: _page(1))));
      await t.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(next, 0);

      await t.pumpWidget(list(LoadState.failed(_final, previous: _page(1))));
      await t.pump();
      expect(find.text('Not allowed'), findsOneWidget);
      expect(find.byType(InlineAlert), findsOneWidget);
      expect(next, 0);
      await t.tap(find.text('Retry'));
      expect(retries, 1);
    });

    testWidgets('first load, empty and first failure fill the list', (t) async {
      await t.pumpWidget(list(const LoadState()));
      expect(find.byType(LoadingView), findsOneWidget);
      await t.pumpWidget(list(const LoadState.empty()));
      expect(find.byType(EmptyStateView), findsOneWidget);
      await t.pumpWidget(list(const LoadState.failed(_retryable)));
      await t.tap(find.text('Retry'));
      expect(retries, 1);
    });
  });

  group('tracking', () {
    List<Widget> buttons({
      String? name,
      MockLogger? logger,
      SpyAnalyticsProvider? analytics,
      required VoidCallback onPressed,
    }) => [
      PrimaryButton(
        label: 'Title',
        onPressed: onPressed,
        trackingName: name,
        logger: logger,
        analytics: analytics,
      ),
      SecondaryButton(
        label: 'Title',
        onPressed: onPressed,
        trackingName: name,
        logger: logger,
        analytics: analytics,
      ),
      DestructiveButton(
        label: 'Title',
        onPressed: onPressed,
        trackingName: name,
        logger: logger,
        analytics: analytics,
      ),
      GhostButton(
        label: 'Title',
        onPressed: onPressed,
        trackingName: name,
        logger: logger,
        analytics: analytics,
      ),
      AppIconButton(
        icon: Icons.add,
        semanticLabel: 'Title',
        onPressed: onPressed,
        trackingName: name,
        logger: logger,
        analytics: analytics,
      ),
      AppFloatingActionButton(
        icon: Icons.add,
        semanticLabel: 'Title',
        onPressed: onPressed,
        trackingName: name,
        logger: logger,
        analytics: analytics,
      ),
      AppBackButton(
        onPressed: onPressed,
        trackingName: name,
        logger: logger,
        analytics: analytics,
      ),
    ];

    testWidgets('every button records a named tap', (t) async {
      final logger = MockLogger();
      final analytics = SpyAnalyticsProvider();
      var taps = 0;
      final all = buttons(
        name: 'save',
        logger: logger,
        analytics: analytics,
        onPressed: () => taps++,
      );
      for (final button in all) {
        await t.pumpWidget(app(Center(child: button)));
        await t.tap(find.byWidget(button));
      }
      expect(taps, all.length);
      expect(logger.entries, hasLength(all.length));
      expect(logger.entries.first.level, LogLevel.info);
      expect(logger.entries.first.message, 'Button tapped');
      expect(logger.entries.first.metadata, {'button': 'save'});
      final events = analytics.eventsNamed('button_tap');
      expect(events, hasLength(all.length));
      expect(events.first.properties, {
        'button': const AnalyticsValue.string('save'),
      });
    });

    testWidgets('without a name nothing is recorded', (t) async {
      final logger = MockLogger();
      final analytics = SpyAnalyticsProvider();
      for (final button in buttons(
        logger: logger,
        analytics: analytics,
        onPressed: () {},
      )) {
        await t.pumpWidget(app(Center(child: button)));
        await t.tap(find.byWidget(button));
      }
      expect(logger.entries, isEmpty);
      expect(analytics.trackedEvents, isEmpty);
    });

    testWidgets('a blank name records nothing', (t) async {
      final logger = MockLogger();
      final analytics = SpyAnalyticsProvider();
      for (final name in ['', '  \t\n']) {
        for (final button in buttons(
          name: name,
          logger: logger,
          analytics: analytics,
          onPressed: () {},
        )) {
          await t.pumpWidget(app(Center(child: button)));
          await t.tap(find.byWidget(button));
        }
      }
      expect(logger.entries, isEmpty);
      expect(analytics.trackedEvents, isEmpty);
    });

    testWidgets('a disabled or loading button records nothing', (t) async {
      final logger = MockLogger();
      await t.pumpWidget(
        app(
          PrimaryButton(
            label: 'Title',
            onPressed: () {},
            isLoading: true,
            trackingName: 'save',
            logger: logger,
          ),
        ),
      );
      await t.tap(find.byType(PrimaryButton));
      expect(logger.entries, isEmpty);
    });
  });

  group('phone', () {
    test('the spec table', () {
      for (final (code, digits, result) in const [
        ('+1', '5551234567', '(555) 123 - 4567'),
        ('+44', '7911123456', '7911 123456'),
        ('+44', '2079460958', '20 7946 0958'),
        ('+91', '9876543210', '98765 43210'),
        ('+91', '987654', '98765 4'),
        ('+91', '12345678901', '12345678901'),
        ('+49', '123', '123'),
        ('+49', '1234567', '123 4567'),
        ('+49', '12345678', '123 456 78'),
        ('+1', '1234567890123456', '1234567890123456'),
      ]) {
        expect(
          formatPhoneNumber(digits, code),
          result,
          reason: '$code $digits',
        );
      }
    });

    test('plus, long and empty numbers', () {
      expect(formatPhoneNumber('+15551234567'), '+15551234567');
      expect(formatPhoneNumber('55512345678'), '55512345678');
      expect(formatPhoneNumber('1234567890123456', '+49'), '1234567890123456');
      expect(formatPhoneNumber('', '+91'), '');
      expect(formatPhoneNumber('5551234567'), '(555) 123 - 4567');
    });

    test('any decimal digit counts and is shown as ASCII', () {
      const arabic = '٥٥٥١٢٣٤٥٦٧';
      const fullWidth = '５５５１２３４５６７';
      const bold = '𝟓𝟓𝟓𝟏𝟐𝟑𝟒𝟓𝟔𝟕';
      for (final digits in [arabic, fullWidth, bold]) {
        expect(formatPhoneNumber(digits), '(555) 123 - 4567');
        expect(normalizePhoneNumber(digits), '5551234567');
      }
      expect(toAsciiDigits('०१२३४५६७८९ 𝟎𝟗𝟘𝟡'), '0123456789 0909');
      // Superscripts are not digits.
      expect(formatPhoneNumber('²³'), '');
      expect(normalizePhoneNumber('12²'), '12');
      expect(formatPhoneNumber('abc'), '');
    });

    test('both forms take Arabic-Indic digits and keep a lone plus', () {
      const digits = '٥٥٥١٢٣٤٥٦٧';
      expect(formatPhoneNumber(digits), '(555) 123 - 4567');
      expect(formatPhoneNumber(digits, '+91'), '55512 34567');
      expect(formatPhoneNumber('+'), '+');
      expect(formatPhoneNumber('+', '+44'), '+');
    });

    test('a number with a leading plus is returned unchanged', () {
      for (final number in [
        '+44 20 7946',
        '(+44) 2079460958',
        ' ( +1) 555',
        '＋٤٤ ٢٠',
        '(＋44)',
      ]) {
        expect(formatPhoneNumber(number, '+44'), number);
      }
      expect(normalizePhoneNumber('(+44) 20'), '+4420');
      expect(normalizePhoneNumber('＋４４ 20'), '+4420');
    });

    testWidgets('the field shows other digits as ASCII', (t) async {
      PhoneNumberValue? reported;
      await t.pumpWidget(app(PhoneInput(onChanged: (v) => reported = v)));
      String text() =>
          t.widget<TextField>(find.byType(TextField)).controller!.text;
      await t.enterText(find.byType(TextField), '(＋٤٤) ２０');
      expect(text(), '(+44) 20');
      expect(reported!.raw, '+4420');
      expect(reported!.e164, '+4420');
      await t.pumpWidget(app(const PhoneInput(value: '٥٥٥١٢٣٤٥٦٧')));
      FocusManager.instance.primaryFocus?.unfocus();
      await t.pump();
      expect(text(), '(555) 123 - 4567');
    });

    testWidgets('the field groups with the chosen country on leaving', (
      t,
    ) async {
      PhoneNumberValue? reported;
      await t.pumpWidget(
        app(
          PhoneInput(
            initialCountry: kDefaultPhoneCountries.firstWhere(
              (c) => c.dialCode == '+91',
            ),
            onChanged: (v) => reported = v,
          ),
        ),
      );
      String text() =>
          t.widget<TextField>(find.byType(TextField)).controller!.text;
      await t.enterText(find.byType(TextField), '9876543210');
      expect(text(), '9876543210');
      expect(reported!.formatted, '+91 9876543210');
      expect(reported!.raw, '9876543210');
      FocusManager.instance.primaryFocus!.unfocus();
      await t.pump();
      expect(text(), '98765 43210');
      await t.tap(find.byType(TextField));
      await t.pump();
      expect(text(), '9876543210');

      // Picking a country while unfocused regroups; reports stay as typed.
      await t.enterText(find.byType(TextField), '98765-43210');
      FocusManager.instance.primaryFocus!.unfocus();
      await t.pump();
      await t.tap(find.text('🇮🇳 +91'));
      await t.pumpAndSettle();
      await t.tap(find.text('Canada'));
      await t.pumpAndSettle();
      expect(reported!.formatted, '+1 98765-43210');
      expect(reported!.raw, '9876543210');
    });
  });
}
