import 'package:flutter/material.dart';

import '../tokens/color_tokens.dart';

/// Semantic colors carried by a [SyzygyTheme].
///
/// The three built-in sets read every value from the generated token file
/// (`lib/src/tokens/color_tokens.dart`). `onDisabled` has no token of its own
/// and uses `textSecondary`, so that disabled labels stay readable.
@immutable
class SyzygyColors {
  const SyzygyColors({
    required this.primary,
    required this.onPrimary,
    required this.primaryMuted,
    required this.primarySubtle,
    required this.error,
    required this.onError,
    required this.errorMuted,
    required this.destructive,
    required this.onDestructive,
    required this.destructiveMuted,
    required this.success,
    required this.onSuccess,
    required this.successMuted,
    required this.warning,
    required this.onWarning,
    required this.warningMuted,
    required this.background,
    required this.surface,
    required this.surfaceSecondary,
    required this.surfaceTertiary,
    required this.onSurface,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textDisabled,
    required this.textInverse,
    required this.border,
    required this.separator,
    required this.overlay,
    required this.scrim,
    required this.link,
    required this.focus,
    required this.secondary,
    required this.disabled,
    required this.onDisabled,
    required this.overlayAlpha,
  });

  final Color primary;
  final Color onPrimary;
  final Color primaryMuted;
  final Color primarySubtle;
  final Color error;
  final Color onError;
  final Color errorMuted;
  final Color destructive;
  final Color onDestructive;
  final Color destructiveMuted;
  final Color success;
  final Color onSuccess;
  final Color successMuted;
  final Color warning;
  final Color onWarning;
  final Color warningMuted;
  final Color background;
  final Color surface;
  final Color surfaceSecondary;
  final Color surfaceTertiary;
  final Color onSurface;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textDisabled;
  final Color textInverse;
  final Color border;
  final Color separator;
  final Color overlay;
  final Color scrim;
  final Color link;
  final Color focus;
  final Color secondary;
  final Color disabled;
  final Color onDisabled;

  /// Opacity of the scrim behind dialogs and sheets.
  final double overlayAlpha;

  /// The scrim color with [overlayAlpha] applied.
  Color get barrier => scrim.withValues(alpha: overlayAlpha);

  /// Returns a copy with the given values replaced.
  SyzygyColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryMuted,
    Color? primarySubtle,
    Color? error,
    Color? onError,
    Color? errorMuted,
    Color? destructive,
    Color? onDestructive,
    Color? destructiveMuted,
    Color? success,
    Color? onSuccess,
    Color? successMuted,
    Color? warning,
    Color? onWarning,
    Color? warningMuted,
    Color? background,
    Color? surface,
    Color? surfaceSecondary,
    Color? surfaceTertiary,
    Color? onSurface,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textDisabled,
    Color? textInverse,
    Color? border,
    Color? separator,
    Color? overlay,
    Color? scrim,
    Color? link,
    Color? focus,
    Color? secondary,
    Color? disabled,
    Color? onDisabled,
    double? overlayAlpha,
  }) => SyzygyColors(
    primary: primary ?? this.primary,
    onPrimary: onPrimary ?? this.onPrimary,
    primaryMuted: primaryMuted ?? this.primaryMuted,
    primarySubtle: primarySubtle ?? this.primarySubtle,
    error: error ?? this.error,
    onError: onError ?? this.onError,
    errorMuted: errorMuted ?? this.errorMuted,
    destructive: destructive ?? this.destructive,
    onDestructive: onDestructive ?? this.onDestructive,
    destructiveMuted: destructiveMuted ?? this.destructiveMuted,
    success: success ?? this.success,
    onSuccess: onSuccess ?? this.onSuccess,
    successMuted: successMuted ?? this.successMuted,
    warning: warning ?? this.warning,
    onWarning: onWarning ?? this.onWarning,
    warningMuted: warningMuted ?? this.warningMuted,
    background: background ?? this.background,
    surface: surface ?? this.surface,
    surfaceSecondary: surfaceSecondary ?? this.surfaceSecondary,
    surfaceTertiary: surfaceTertiary ?? this.surfaceTertiary,
    onSurface: onSurface ?? this.onSurface,
    textPrimary: textPrimary ?? this.textPrimary,
    textSecondary: textSecondary ?? this.textSecondary,
    textTertiary: textTertiary ?? this.textTertiary,
    textDisabled: textDisabled ?? this.textDisabled,
    textInverse: textInverse ?? this.textInverse,
    border: border ?? this.border,
    separator: separator ?? this.separator,
    overlay: overlay ?? this.overlay,
    scrim: scrim ?? this.scrim,
    link: link ?? this.link,
    focus: focus ?? this.focus,
    secondary: secondary ?? this.secondary,
    disabled: disabled ?? this.disabled,
    onDisabled: onDisabled ?? this.onDisabled,
    overlayAlpha: overlayAlpha ?? this.overlayAlpha,
  );

  List<Object> get _values => [
    primary,
    onPrimary,
    primaryMuted,
    primarySubtle,
    error,
    onError,
    errorMuted,
    destructive,
    onDestructive,
    destructiveMuted,
    success,
    onSuccess,
    successMuted,
    warning,
    onWarning,
    warningMuted,
    background,
    surface,
    surfaceSecondary,
    surfaceTertiary,
    onSurface,
    textPrimary,
    textSecondary,
    textTertiary,
    textDisabled,
    textInverse,
    border,
    separator,
    overlay,
    scrim,
    link,
    focus,
    secondary,
    disabled,
    onDisabled,
    overlayAlpha,
  ];

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! SyzygyColors) return false;
    final a = _values;
    final b = other._values;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hashAll(_values);

  static const defaultColors = SyzygyColors(
    primary: Color(SyzygyColorTokensLight.primary),
    onPrimary: Color(SyzygyColorTokensLight.onPrimary),
    primaryMuted: Color(SyzygyColorTokensLight.primaryMuted),
    primarySubtle: Color(SyzygyColorTokensLight.primarySubtle),
    error: Color(SyzygyColorTokensLight.error),
    onError: Color(SyzygyColorTokensLight.onError),
    errorMuted: Color(SyzygyColorTokensLight.errorMuted),
    destructive: Color(SyzygyColorTokensLight.destructive),
    onDestructive: Color(SyzygyColorTokensLight.onDestructive),
    destructiveMuted: Color(SyzygyColorTokensLight.destructiveMuted),
    success: Color(SyzygyColorTokensLight.success),
    onSuccess: Color(SyzygyColorTokensLight.onSuccess),
    successMuted: Color(SyzygyColorTokensLight.successMuted),
    warning: Color(SyzygyColorTokensLight.warning),
    onWarning: Color(SyzygyColorTokensLight.onWarning),
    warningMuted: Color(SyzygyColorTokensLight.warningMuted),
    background: Color(SyzygyColorTokensLight.background),
    surface: Color(SyzygyColorTokensLight.surface),
    surfaceSecondary: Color(SyzygyColorTokensLight.surfaceSecondary),
    surfaceTertiary: Color(SyzygyColorTokensLight.surfaceTertiary),
    onSurface: Color(SyzygyColorTokensLight.onSurface),
    textPrimary: Color(SyzygyColorTokensLight.textPrimary),
    textSecondary: Color(SyzygyColorTokensLight.textSecondary),
    textTertiary: Color(SyzygyColorTokensLight.textTertiary),
    textDisabled: Color(SyzygyColorTokensLight.textDisabled),
    textInverse: Color(SyzygyColorTokensLight.textInverse),
    border: Color(SyzygyColorTokensLight.border),
    separator: Color(SyzygyColorTokensLight.separator),
    overlay: Color(SyzygyColorTokensLight.overlay),
    scrim: Color(SyzygyColorTokensLight.scrim),
    link: Color(SyzygyColorTokensLight.link),
    focus: Color(SyzygyColorTokensLight.focus),
    secondary: Color(SyzygyColorTokensLight.secondary),
    disabled: Color(SyzygyColorTokensLight.disabled),
    onDisabled: Color(SyzygyColorTokensLight.textSecondary),
    overlayAlpha: SyzygyColorTokensLight.overlayAlpha,
  );

  static const darkColors = SyzygyColors(
    primary: Color(SyzygyColorTokensDark.primary),
    onPrimary: Color(SyzygyColorTokensDark.onPrimary),
    primaryMuted: Color(SyzygyColorTokensDark.primaryMuted),
    primarySubtle: Color(SyzygyColorTokensDark.primarySubtle),
    error: Color(SyzygyColorTokensDark.error),
    onError: Color(SyzygyColorTokensDark.onError),
    errorMuted: Color(SyzygyColorTokensDark.errorMuted),
    destructive: Color(SyzygyColorTokensDark.destructive),
    onDestructive: Color(SyzygyColorTokensDark.onDestructive),
    destructiveMuted: Color(SyzygyColorTokensDark.destructiveMuted),
    success: Color(SyzygyColorTokensDark.success),
    onSuccess: Color(SyzygyColorTokensDark.onSuccess),
    successMuted: Color(SyzygyColorTokensDark.successMuted),
    warning: Color(SyzygyColorTokensDark.warning),
    onWarning: Color(SyzygyColorTokensDark.onWarning),
    warningMuted: Color(SyzygyColorTokensDark.warningMuted),
    background: Color(SyzygyColorTokensDark.background),
    surface: Color(SyzygyColorTokensDark.surface),
    surfaceSecondary: Color(SyzygyColorTokensDark.surfaceSecondary),
    surfaceTertiary: Color(SyzygyColorTokensDark.surfaceTertiary),
    onSurface: Color(SyzygyColorTokensDark.onSurface),
    textPrimary: Color(SyzygyColorTokensDark.textPrimary),
    textSecondary: Color(SyzygyColorTokensDark.textSecondary),
    textTertiary: Color(SyzygyColorTokensDark.textTertiary),
    textDisabled: Color(SyzygyColorTokensDark.textDisabled),
    textInverse: Color(SyzygyColorTokensDark.textInverse),
    border: Color(SyzygyColorTokensDark.border),
    separator: Color(SyzygyColorTokensDark.separator),
    overlay: Color(SyzygyColorTokensDark.overlay),
    scrim: Color(SyzygyColorTokensDark.scrim),
    link: Color(SyzygyColorTokensDark.link),
    focus: Color(SyzygyColorTokensDark.focus),
    secondary: Color(SyzygyColorTokensDark.secondary),
    disabled: Color(SyzygyColorTokensDark.disabled),
    onDisabled: Color(SyzygyColorTokensDark.textSecondary),
    overlayAlpha: SyzygyColorTokensDark.overlayAlpha,
  );

  static const highContrastColors = SyzygyColors(
    primary: Color(SyzygyColorTokensHighContrast.primary),
    onPrimary: Color(SyzygyColorTokensHighContrast.onPrimary),
    primaryMuted: Color(SyzygyColorTokensHighContrast.primaryMuted),
    primarySubtle: Color(SyzygyColorTokensHighContrast.primarySubtle),
    error: Color(SyzygyColorTokensHighContrast.error),
    onError: Color(SyzygyColorTokensHighContrast.onError),
    errorMuted: Color(SyzygyColorTokensHighContrast.errorMuted),
    destructive: Color(SyzygyColorTokensHighContrast.destructive),
    onDestructive: Color(SyzygyColorTokensHighContrast.onDestructive),
    destructiveMuted: Color(SyzygyColorTokensHighContrast.destructiveMuted),
    success: Color(SyzygyColorTokensHighContrast.success),
    onSuccess: Color(SyzygyColorTokensHighContrast.onSuccess),
    successMuted: Color(SyzygyColorTokensHighContrast.successMuted),
    warning: Color(SyzygyColorTokensHighContrast.warning),
    onWarning: Color(SyzygyColorTokensHighContrast.onWarning),
    warningMuted: Color(SyzygyColorTokensHighContrast.warningMuted),
    background: Color(SyzygyColorTokensHighContrast.background),
    surface: Color(SyzygyColorTokensHighContrast.surface),
    surfaceSecondary: Color(SyzygyColorTokensHighContrast.surfaceSecondary),
    surfaceTertiary: Color(SyzygyColorTokensHighContrast.surfaceTertiary),
    onSurface: Color(SyzygyColorTokensHighContrast.onSurface),
    textPrimary: Color(SyzygyColorTokensHighContrast.textPrimary),
    textSecondary: Color(SyzygyColorTokensHighContrast.textSecondary),
    textTertiary: Color(SyzygyColorTokensHighContrast.textTertiary),
    textDisabled: Color(SyzygyColorTokensHighContrast.textDisabled),
    textInverse: Color(SyzygyColorTokensHighContrast.textInverse),
    border: Color(SyzygyColorTokensHighContrast.border),
    separator: Color(SyzygyColorTokensHighContrast.separator),
    overlay: Color(SyzygyColorTokensHighContrast.overlay),
    scrim: Color(SyzygyColorTokensHighContrast.scrim),
    link: Color(SyzygyColorTokensHighContrast.link),
    focus: Color(SyzygyColorTokensHighContrast.focus),
    secondary: Color(SyzygyColorTokensHighContrast.secondary),
    disabled: Color(SyzygyColorTokensHighContrast.disabled),
    onDisabled: Color(SyzygyColorTokensHighContrast.textSecondary),
    overlayAlpha: SyzygyColorTokensHighContrast.overlayAlpha,
  );
}
