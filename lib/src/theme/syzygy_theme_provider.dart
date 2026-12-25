import 'package:flutter/material.dart';

import 'syzygy_strings.dart';
import 'syzygy_theme.dart';

/// Supplies a [SyzygyTheme] and [SyzygyStrings] to the widget tree, and applies
/// the matching Material [ThemeData] to its subtree.
///
/// Place it above the [Navigator] so dialogs, sheets and snackbars are themed:
///
/// ```dart
/// MaterialApp(
///   builder: (context, child) => SyzygyThemeProvider(child: child!),
///   home: const MyHomePage(),
/// )
/// ```
///
/// With no [theme], it follows the system light/dark (and high contrast)
/// setting and updates live. An explicit [theme] always wins.
class SyzygyThemeProvider extends StatefulWidget {
  const SyzygyThemeProvider({
    super.key,
    this.theme,
    this.lightTheme = SyzygyTheme.defaultTheme,
    this.darkTheme = SyzygyTheme.dark,
    this.highContrastTheme = SyzygyTheme.highContrast,
    this.strings,
    this.child,
    this.builder,
  }) : assert(
         (child == null) != (builder == null),
         'Provide exactly one of child or builder.',
       );

  /// A fixed theme. Null means follow the system.
  final SyzygyTheme? theme;

  /// Used when following the system in light mode.
  final SyzygyTheme lightTheme;

  /// Used when following the system in dark mode.
  final SyzygyTheme darkTheme;

  /// Used when following the system in light mode with high contrast on.
  final SyzygyTheme highContrastTheme;

  /// Text overrides. Null inherits from an outer provider, or the defaults.
  final SyzygyStrings? strings;

  final Widget? child;

  /// Like [child], with a `setTheme` callback for runtime switching.
  /// `setTheme(null)` goes back to following the system.
  final Widget Function(
    BuildContext context,
    void Function(SyzygyTheme?) setTheme,
  )?
  builder;

  /// The theme in scope. Without a provider this follows the brightness of the
  /// surrounding Material [Theme].
  static SyzygyTheme of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<_SyzygyThemeInherited>();
    if (scope != null) return scope.theme;
    return Theme.of(context).brightness == Brightness.dark
        ? SyzygyTheme.dark
        : SyzygyTheme.defaultTheme;
  }

  /// The strings in scope, or the English defaults.
  static SyzygyStrings stringsOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<_SyzygyThemeInherited>()
          ?.strings ??
      const SyzygyStrings();

  @override
  State<SyzygyThemeProvider> createState() => _SyzygyThemeProviderState();
}

class _SyzygyThemeProviderState extends State<SyzygyThemeProvider> {
  SyzygyTheme? _override;

  @override
  void didUpdateWidget(SyzygyThemeProvider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.theme != oldWidget.theme) _override = null;
  }

  void _setTheme(SyzygyTheme? theme) => setState(() => _override = theme);

  SyzygyTheme _systemTheme(BuildContext context) {
    if (MediaQuery.maybePlatformBrightnessOf(context) == Brightness.dark) {
      return widget.darkTheme;
    }
    return (MediaQuery.maybeHighContrastOf(context) ?? false)
        ? widget.highContrastTheme
        : widget.lightTheme;
  }

  @override
  Widget build(BuildContext context) {
    final theme = _override ?? widget.theme ?? _systemTheme(context);
    final strings = widget.strings ?? SyzygyThemeProvider.stringsOf(context);
    return _SyzygyThemeInherited(
      theme: theme,
      strings: strings,
      child: Theme(
        data: theme.toThemeData(),
        child:
            widget.child ??
            Builder(builder: (c) => widget.builder!(c, _setTheme)),
      ),
    );
  }
}

class _SyzygyThemeInherited extends InheritedWidget {
  const _SyzygyThemeInherited({
    required this.theme,
    required this.strings,
    required super.child,
  });

  final SyzygyTheme theme;
  final SyzygyStrings strings;

  @override
  bool updateShouldNotify(_SyzygyThemeInherited old) =>
      theme != old.theme || strings != old.strings;
}

/// Internal. Carries the caller's theme and strings into a pushed route or
/// overlay, when that route does not already see the same provider.
Widget syzygyRouteScope(BuildContext caller, Widget child) {
  final source = caller
      .getElementForInheritedWidgetOfExactType<_SyzygyThemeInherited>();
  if (source == null) return child;
  final captured = source.widget as _SyzygyThemeInherited;
  return Builder(
    builder: (context) {
      final here = context
          .getElementForInheritedWidgetOfExactType<_SyzygyThemeInherited>();
      if (identical(here, source)) return child;
      return SyzygyThemeProvider(
        theme: captured.theme,
        strings: captured.strings,
        child: child,
      );
    },
  );
}
