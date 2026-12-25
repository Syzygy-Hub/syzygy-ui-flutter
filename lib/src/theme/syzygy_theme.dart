import 'package:flutter/material.dart';

import '../tokens/colors.dart';
import 'syzygy_animation.dart';
import 'syzygy_colors.dart';
import 'syzygy_elevation.dart';
import 'syzygy_radius.dart';
import 'syzygy_spacing.dart';
import 'syzygy_typography.dart';

final Expando<ThemeData> _materialThemes = Expando<ThemeData>('syzygy');

/// Root theme object. Provide via `SyzygyThemeProvider`; access via
/// `SyzygyThemeProvider.of`.
@immutable
class SyzygyTheme {
  const SyzygyTheme({
    required this.colors,
    required this.radius,
    required this.typography,
    required this.spacing,
    required this.elevation,
    required this.animation,
  });

  final SyzygyColors colors;
  final SyzygyRadius radius;
  final SyzygyTypography typography;
  final SyzygySpacing spacing;
  final SyzygyElevation elevation;
  final SyzygyAnimation animation;

  /// Derived from the luminance of the background color.
  Brightness get brightness => colors.background.computeLuminance() < 0.5
      ? Brightness.dark
      : Brightness.light;

  /// The Material [ThemeData] equivalent of this theme. Built once per theme
  /// instance and cached.
  ThemeData toThemeData() => _materialThemes[this] ??= _buildThemeData();

  ThemeData _buildThemeData() {
    final c = colors;
    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.primary,
      onPrimary: c.onPrimary,
      primaryContainer: c.primaryMuted,
      onPrimaryContainer: c.onSurface,
      secondary: c.primary,
      onSecondary: c.onPrimary,
      secondaryContainer: c.primaryMuted,
      onSecondaryContainer: c.onSurface,
      tertiary: c.primary,
      onTertiary: c.onPrimary,
      error: c.error,
      onError: c.onError,
      errorContainer: c.errorMuted,
      onErrorContainer: c.onSurface,
      surface: c.surface,
      onSurface: c.onSurface,
      onSurfaceVariant: c.textSecondary,
      surfaceContainerLowest: c.surface,
      surfaceContainerLow: c.surface,
      surfaceContainer: c.surfaceSecondary,
      surfaceContainerHigh: c.surfaceSecondary,
      surfaceContainerHighest: c.surfaceTertiary,
      outline: c.border,
      outlineVariant: c.separator,
      shadow: c.overlay,
      scrim: c.scrim,
      inverseSurface: c.textPrimary,
      onInverseSurface: c.textInverse,
      inversePrimary: c.primaryMuted,
      surfaceTint: c.surface,
    );
    final base = ThemeData(colorScheme: scheme);
    TextStyle? merge(TextStyle? from, TextStyle to) =>
        (from ?? const TextStyle()).merge(to).copyWith(color: c.onSurface);
    final t = base.textTheme;
    return base.copyWith(
      scaffoldBackgroundColor: c.background,
      textTheme: t.copyWith(
        displayLarge: merge(t.displayLarge, typography.largeTitle),
        headlineMedium: merge(t.headlineMedium, typography.display),
        titleLarge: merge(t.titleLarge, typography.title),
        titleMedium: merge(t.titleMedium, typography.headline),
        bodyLarge: merge(t.bodyLarge, typography.body),
        bodyMedium: merge(t.bodyMedium, typography.subheadline),
        bodySmall: merge(t.bodySmall, typography.footnote),
        labelSmall: merge(t.labelSmall, typography.caption),
      ),
      extensions: <ThemeExtension<dynamic>>[_legacyColors()],
    );
  }

  AppColors _legacyColors() {
    final c = colors;
    return AppColors(
      primary: c.primary,
      onPrimary: c.onPrimary,
      secondary: c.secondary,
      onSecondary: c.textInverse,
      destructive: c.destructive,
      onDestructive: c.onDestructive,
      success: c.success,
      onSuccess: c.onSuccess,
      warning: c.warning,
      onWarning: c.onWarning,
      error: c.error,
      onError: c.onError,
      surface: c.surface,
      onSurface: c.onSurface,
      background: c.background,
      onBackground: c.textPrimary,
      border: c.border,
      disabled: c.disabled,
      onDisabled: c.onDisabled,
      primaryMuted: c.primaryMuted,
      primarySubtle: c.primarySubtle,
      destructiveMuted: c.destructiveMuted,
      errorMuted: c.errorMuted,
      successMuted: c.successMuted,
      warningMuted: c.warningMuted,
      surfaceSecondary: c.surfaceSecondary,
      surfaceTertiary: c.surfaceTertiary,
      textPrimary: c.textPrimary,
      textSecondary: c.textSecondary,
      textTertiary: c.textTertiary,
      textDisabled: c.textDisabled,
      textInverse: c.textInverse,
      overlay: c.overlay.withValues(alpha: c.overlayAlpha),
      scrim: c.barrier,
      link: c.link,
      focus: c.focus,
      separator: c.separator,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SyzygyTheme &&
          runtimeType == other.runtimeType &&
          colors == other.colors &&
          radius == other.radius &&
          typography == other.typography &&
          spacing == other.spacing &&
          elevation == other.elevation &&
          animation == other.animation;

  @override
  int get hashCode =>
      Object.hash(colors, radius, typography, spacing, elevation, animation);

  SyzygyTheme copyWith({
    SyzygyColors? colors,
    SyzygyRadius? radius,
    SyzygyTypography? typography,
    SyzygySpacing? spacing,
    SyzygyElevation? elevation,
    SyzygyAnimation? animation,
  }) => SyzygyTheme(
    colors: colors ?? this.colors,
    radius: radius ?? this.radius,
    typography: typography ?? this.typography,
    spacing: spacing ?? this.spacing,
    elevation: elevation ?? this.elevation,
    animation: animation ?? this.animation,
  );

  static const defaultTheme = SyzygyTheme(
    colors: SyzygyColors.defaultColors,
    radius: SyzygyRadius.defaultRadius,
    typography: SyzygyTypography.defaultTypography,
    spacing: SyzygySpacing.defaultSpacing,
    elevation: SyzygyElevation.defaultElevation,
    animation: SyzygyAnimation.defaultAnimation,
  );

  static const dark = SyzygyTheme(
    colors: SyzygyColors.darkColors,
    radius: SyzygyRadius.defaultRadius,
    typography: SyzygyTypography.defaultTypography,
    spacing: SyzygySpacing.defaultSpacing,
    elevation: SyzygyElevation.defaultElevation,
    animation: SyzygyAnimation.defaultAnimation,
  );

  static const highContrast = SyzygyTheme(
    colors: SyzygyColors.highContrastColors,
    radius: SyzygyRadius.sharp,
    typography: SyzygyTypography.highContrast,
    spacing: SyzygySpacing.defaultSpacing,
    elevation: SyzygyElevation.defaultElevation,
    animation: SyzygyAnimation.defaultAnimation,
  );
}
