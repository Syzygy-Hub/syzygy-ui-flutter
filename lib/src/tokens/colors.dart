import 'package:flutter/material.dart';

import '../theme/syzygy_theme.dart';
import 'color_tokens.dart';

/// [ThemeExtension] exposing semantic color tokens through [Theme.of].
///
/// Register light/dark instances via [ThemeData.extensions] so components
/// can read tokens without depending on [Brightness] branching directly.
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.onSecondary,
    required this.destructive,
    required this.onDestructive,
    required this.success,
    required this.onSuccess,
    required this.warning,
    required this.onWarning,
    required this.error,
    required this.onError,
    required this.surface,
    required this.onSurface,
    required this.background,
    required this.onBackground,
    required this.border,
    required this.disabled,
    required this.onDisabled,
    required this.primaryMuted,
    required this.primarySubtle,
    required this.destructiveMuted,
    required this.errorMuted,
    required this.successMuted,
    required this.warningMuted,
    required this.surfaceSecondary,
    required this.surfaceTertiary,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textDisabled,
    required this.textInverse,
    required this.overlay,
    required this.scrim,
    required this.link,
    required this.focus,
    required this.separator,
  });

  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color onSecondary;
  final Color destructive;
  final Color onDestructive;
  final Color success;
  final Color onSuccess;
  final Color warning;
  final Color onWarning;
  final Color error;
  final Color onError;
  final Color surface;
  final Color onSurface;
  final Color background;
  final Color onBackground;
  final Color border;
  final Color disabled;
  final Color onDisabled;
  final Color primaryMuted;
  final Color primarySubtle;
  final Color destructiveMuted;
  final Color errorMuted;
  final Color successMuted;
  final Color warningMuted;
  final Color surfaceSecondary;
  final Color surfaceTertiary;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textDisabled;
  final Color textInverse;
  final Color overlay;
  final Color scrim;
  final Color link;
  final Color focus;
  final Color separator;

  static const AppColors light = AppColors(
    primary: Color(SyzygyColorTokensLight.primary),
    onPrimary: Color(SyzygyColorTokensLight.onPrimary),
    secondary: Color(SyzygyColorTokensLight.secondary),
    onSecondary: Color(SyzygyColorTokensLight.textInverse),
    destructive: Color(SyzygyColorTokensLight.destructive),
    onDestructive: Color(SyzygyColorTokensLight.onDestructive),
    success: Color(SyzygyColorTokensLight.success),
    onSuccess: Color(SyzygyColorTokensLight.onSuccess),
    warning: Color(SyzygyColorTokensLight.warning),
    onWarning: Color(SyzygyColorTokensLight.onWarning),
    error: Color(SyzygyColorTokensLight.error),
    onError: Color(SyzygyColorTokensLight.onError),
    surface: Color(SyzygyColorTokensLight.surface),
    onSurface: Color(SyzygyColorTokensLight.onSurface),
    background: Color(SyzygyColorTokensLight.background),
    onBackground: Color(SyzygyColorTokensLight.textPrimary),
    border: Color(SyzygyColorTokensLight.border),
    disabled: Color(SyzygyColorTokensLight.disabled),
    onDisabled: Color(SyzygyColorTokensLight.textSecondary),
    primaryMuted: Color(SyzygyColorTokensLight.primaryMuted),
    primarySubtle: Color(SyzygyColorTokensLight.primarySubtle),
    destructiveMuted: Color(SyzygyColorTokensLight.destructiveMuted),
    errorMuted: Color(SyzygyColorTokensLight.errorMuted),
    successMuted: Color(SyzygyColorTokensLight.successMuted),
    warningMuted: Color(SyzygyColorTokensLight.warningMuted),
    surfaceSecondary: Color(SyzygyColorTokensLight.surfaceSecondary),
    surfaceTertiary: Color(SyzygyColorTokensLight.surfaceTertiary),
    textPrimary: Color(SyzygyColorTokensLight.textPrimary),
    textSecondary: Color(SyzygyColorTokensLight.textSecondary),
    textTertiary: Color(SyzygyColorTokensLight.textTertiary),
    textDisabled: Color(SyzygyColorTokensLight.textDisabled),
    textInverse: Color(SyzygyColorTokensLight.textInverse),
    overlay: Color.from(
      alpha: SyzygyColorTokensLight.overlayAlpha,
      red: 0,
      green: 0,
      blue: 0,
    ),
    scrim: Color.from(
      alpha: SyzygyColorTokensLight.overlayAlpha,
      red: 0,
      green: 0,
      blue: 0,
    ),
    link: Color(SyzygyColorTokensLight.link),
    focus: Color(SyzygyColorTokensLight.focus),
    separator: Color(SyzygyColorTokensLight.separator),
  );

  static const AppColors dark = AppColors(
    primary: Color(SyzygyColorTokensDark.primary),
    onPrimary: Color(SyzygyColorTokensDark.onPrimary),
    secondary: Color(SyzygyColorTokensDark.secondary),
    onSecondary: Color(SyzygyColorTokensDark.textInverse),
    destructive: Color(SyzygyColorTokensDark.destructive),
    onDestructive: Color(SyzygyColorTokensDark.onDestructive),
    success: Color(SyzygyColorTokensDark.success),
    onSuccess: Color(SyzygyColorTokensDark.onSuccess),
    warning: Color(SyzygyColorTokensDark.warning),
    onWarning: Color(SyzygyColorTokensDark.onWarning),
    error: Color(SyzygyColorTokensDark.error),
    onError: Color(SyzygyColorTokensDark.onError),
    surface: Color(SyzygyColorTokensDark.surface),
    onSurface: Color(SyzygyColorTokensDark.onSurface),
    background: Color(SyzygyColorTokensDark.background),
    onBackground: Color(SyzygyColorTokensDark.textPrimary),
    border: Color(SyzygyColorTokensDark.border),
    disabled: Color(SyzygyColorTokensDark.disabled),
    onDisabled: Color(SyzygyColorTokensDark.textSecondary),
    primaryMuted: Color(SyzygyColorTokensDark.primaryMuted),
    primarySubtle: Color(SyzygyColorTokensDark.primarySubtle),
    destructiveMuted: Color(SyzygyColorTokensDark.destructiveMuted),
    errorMuted: Color(SyzygyColorTokensDark.errorMuted),
    successMuted: Color(SyzygyColorTokensDark.successMuted),
    warningMuted: Color(SyzygyColorTokensDark.warningMuted),
    surfaceSecondary: Color(SyzygyColorTokensDark.surfaceSecondary),
    surfaceTertiary: Color(SyzygyColorTokensDark.surfaceTertiary),
    textPrimary: Color(SyzygyColorTokensDark.textPrimary),
    textSecondary: Color(SyzygyColorTokensDark.textSecondary),
    textTertiary: Color(SyzygyColorTokensDark.textTertiary),
    textDisabled: Color(SyzygyColorTokensDark.textDisabled),
    textInverse: Color(SyzygyColorTokensDark.textInverse),
    overlay: Color.from(
      alpha: SyzygyColorTokensDark.overlayAlpha,
      red: 0,
      green: 0,
      blue: 0,
    ),
    scrim: Color.from(
      alpha: SyzygyColorTokensDark.overlayAlpha,
      red: 0,
      green: 0,
      blue: 0,
    ),
    link: Color(SyzygyColorTokensDark.link),
    focus: Color(SyzygyColorTokensDark.focus),
    separator: Color(SyzygyColorTokensDark.separator),
  );

  static const AppColors highContrast = AppColors(
    primary: Color(SyzygyColorTokensHighContrast.primary),
    onPrimary: Color(SyzygyColorTokensHighContrast.onPrimary),
    secondary: Color(SyzygyColorTokensHighContrast.secondary),
    onSecondary: Color(SyzygyColorTokensHighContrast.textInverse),
    destructive: Color(SyzygyColorTokensHighContrast.destructive),
    onDestructive: Color(SyzygyColorTokensHighContrast.onDestructive),
    success: Color(SyzygyColorTokensHighContrast.success),
    onSuccess: Color(SyzygyColorTokensHighContrast.onSuccess),
    warning: Color(SyzygyColorTokensHighContrast.warning),
    onWarning: Color(SyzygyColorTokensHighContrast.onWarning),
    error: Color(SyzygyColorTokensHighContrast.error),
    onError: Color(SyzygyColorTokensHighContrast.onError),
    surface: Color(SyzygyColorTokensHighContrast.surface),
    onSurface: Color(SyzygyColorTokensHighContrast.onSurface),
    background: Color(SyzygyColorTokensHighContrast.background),
    onBackground: Color(SyzygyColorTokensHighContrast.textPrimary),
    border: Color(SyzygyColorTokensHighContrast.border),
    disabled: Color(SyzygyColorTokensHighContrast.disabled),
    onDisabled: Color(SyzygyColorTokensHighContrast.textSecondary),
    primaryMuted: Color(SyzygyColorTokensHighContrast.primaryMuted),
    primarySubtle: Color(SyzygyColorTokensHighContrast.primarySubtle),
    destructiveMuted: Color(SyzygyColorTokensHighContrast.destructiveMuted),
    errorMuted: Color(SyzygyColorTokensHighContrast.errorMuted),
    successMuted: Color(SyzygyColorTokensHighContrast.successMuted),
    warningMuted: Color(SyzygyColorTokensHighContrast.warningMuted),
    surfaceSecondary: Color(SyzygyColorTokensHighContrast.surfaceSecondary),
    surfaceTertiary: Color(SyzygyColorTokensHighContrast.surfaceTertiary),
    textPrimary: Color(SyzygyColorTokensHighContrast.textPrimary),
    textSecondary: Color(SyzygyColorTokensHighContrast.textSecondary),
    textTertiary: Color(SyzygyColorTokensHighContrast.textTertiary),
    textDisabled: Color(SyzygyColorTokensHighContrast.textDisabled),
    textInverse: Color(SyzygyColorTokensHighContrast.textInverse),
    overlay: Color.from(
      alpha: SyzygyColorTokensHighContrast.overlayAlpha,
      red: 0,
      green: 0,
      blue: 0,
    ),
    scrim: Color.from(
      alpha: SyzygyColorTokensHighContrast.overlayAlpha,
      red: 0,
      green: 0,
      blue: 0,
    ),
    link: Color(SyzygyColorTokensHighContrast.link),
    focus: Color(SyzygyColorTokensHighContrast.focus),
    separator: Color(SyzygyColorTokensHighContrast.separator),
  );

  /// Resolves the current [AppColors] from [context], falling back to
  /// brightness-derived defaults if no [ThemeExtension] was registered.
  static AppColors of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<AppColors>() ??
        (theme.brightness == Brightness.dark ? dark : light);
  }

  @override
  AppColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? secondary,
    Color? onSecondary,
    Color? destructive,
    Color? onDestructive,
    Color? success,
    Color? onSuccess,
    Color? warning,
    Color? onWarning,
    Color? error,
    Color? onError,
    Color? surface,
    Color? onSurface,
    Color? background,
    Color? onBackground,
    Color? border,
    Color? disabled,
    Color? onDisabled,
    Color? primaryMuted,
    Color? primarySubtle,
    Color? destructiveMuted,
    Color? errorMuted,
    Color? successMuted,
    Color? warningMuted,
    Color? surfaceSecondary,
    Color? surfaceTertiary,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textDisabled,
    Color? textInverse,
    Color? overlay,
    Color? scrim,
    Color? link,
    Color? focus,
    Color? separator,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      destructive: destructive ?? this.destructive,
      onDestructive: onDestructive ?? this.onDestructive,
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      surface: surface ?? this.surface,
      onSurface: onSurface ?? this.onSurface,
      background: background ?? this.background,
      onBackground: onBackground ?? this.onBackground,
      border: border ?? this.border,
      disabled: disabled ?? this.disabled,
      onDisabled: onDisabled ?? this.onDisabled,
      primaryMuted: primaryMuted ?? this.primaryMuted,
      primarySubtle: primarySubtle ?? this.primarySubtle,
      destructiveMuted: destructiveMuted ?? this.destructiveMuted,
      errorMuted: errorMuted ?? this.errorMuted,
      successMuted: successMuted ?? this.successMuted,
      warningMuted: warningMuted ?? this.warningMuted,
      surfaceSecondary: surfaceSecondary ?? this.surfaceSecondary,
      surfaceTertiary: surfaceTertiary ?? this.surfaceTertiary,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      textDisabled: textDisabled ?? this.textDisabled,
      textInverse: textInverse ?? this.textInverse,
      overlay: overlay ?? this.overlay,
      scrim: scrim ?? this.scrim,
      link: link ?? this.link,
      focus: focus ?? this.focus,
      separator: separator ?? this.separator,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t)!,
      destructive: Color.lerp(destructive, other.destructive, t)!,
      onDestructive: Color.lerp(onDestructive, other.onDestructive, t)!,
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      onWarning: Color.lerp(onWarning, other.onWarning, t)!,
      error: Color.lerp(error, other.error, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      background: Color.lerp(background, other.background, t)!,
      onBackground: Color.lerp(onBackground, other.onBackground, t)!,
      border: Color.lerp(border, other.border, t)!,
      disabled: Color.lerp(disabled, other.disabled, t)!,
      onDisabled: Color.lerp(onDisabled, other.onDisabled, t)!,
      primaryMuted: Color.lerp(primaryMuted, other.primaryMuted, t)!,
      primarySubtle: Color.lerp(primarySubtle, other.primarySubtle, t)!,
      destructiveMuted: Color.lerp(
        destructiveMuted,
        other.destructiveMuted,
        t,
      )!,
      errorMuted: Color.lerp(errorMuted, other.errorMuted, t)!,
      successMuted: Color.lerp(successMuted, other.successMuted, t)!,
      warningMuted: Color.lerp(warningMuted, other.warningMuted, t)!,
      surfaceSecondary: Color.lerp(
        surfaceSecondary,
        other.surfaceSecondary,
        t,
      )!,
      surfaceTertiary: Color.lerp(surfaceTertiary, other.surfaceTertiary, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      textDisabled: Color.lerp(textDisabled, other.textDisabled, t)!,
      textInverse: Color.lerp(textInverse, other.textInverse, t)!,
      overlay: Color.lerp(overlay, other.overlay, t)!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
      link: Color.lerp(link, other.link, t)!,
      focus: Color.lerp(focus, other.focus, t)!,
      separator: Color.lerp(separator, other.separator, t)!,
    );
  }
}

/// Convenience [ThemeData] builders built from the Syzygy themes.
class AppTheme {
  AppTheme._();

  static ThemeData light() => SyzygyTheme.defaultTheme.toThemeData();

  static ThemeData dark() => SyzygyTheme.dark.toThemeData();

  static ThemeData highContrast() => SyzygyTheme.highContrast.toThemeData();
}
