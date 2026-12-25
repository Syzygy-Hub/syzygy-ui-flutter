import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:syzygy_ui_flutter/syzygy_ui_flutter.dart';

/// An app with the provider where the README puts it: above the Navigator.
Widget app(
  Widget child, {
  SyzygyTheme? theme,
  SyzygyTheme? lightTheme,
  SyzygyTheme? darkTheme,
  SyzygyStrings? strings,
  bool reduceMotion = false,
  double textScale = 1,
}) => MaterialApp(
  debugShowCheckedModeBanner: false,
  builder: (context, navigator) => MediaQuery(
    data: MediaQuery.of(context).copyWith(
      disableAnimations: reduceMotion,
      textScaler: TextScaler.linear(textScale),
    ),
    child: SyzygyThemeProvider(
      theme: theme,
      lightTheme: lightTheme ?? SyzygyTheme.defaultTheme,
      darkTheme: darkTheme ?? SyzygyTheme.dark,
      strings: strings,
      child: navigator!,
    ),
  ),
  home: Scaffold(body: child),
);

/// A button that runs [open] with a context below the provider.
Widget opener(void Function(BuildContext context) open) => Builder(
  builder: (context) =>
      TextButton(onPressed: () => open(context), child: const Text('open')),
);

/// The color of the first [Text] showing [text].
Color? textColor(WidgetTester tester, String text) =>
    tester.widget<Text>(find.text(text)).style?.color;
