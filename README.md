# syzygy_ui_flutter

[![Flutter](https://img.shields.io/badge/Flutter-3.35+-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Version](https://img.shields.io/badge/version-3.5.7-D85A30?style=flat)](https://github.com/Syzygy-Hub/syzygy-ui-flutter/releases)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20macOS%20%7C%20Web-lightgrey)](https://flutter.dev)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![CI](https://github.com/Syzygy-Hub/syzygy-ui-flutter/actions/workflows/ci.yml/badge.svg)](https://github.com/Syzygy-Hub/syzygy-ui-flutter/actions/workflows/ci.yml)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/Syzygy-Hub/.github/main/brand/assets/banners/syzygy-banner-dark-2400.png">
  <img src="https://raw.githubusercontent.com/Syzygy-Hub/.github/main/brand/assets/banners/syzygy-banner-light-2400.png" alt="Syzygy" width="500">
</picture>

The Flutter design system layer of the Syzygy ecosystem — providing SyzygyTheme, runtime theme switching, and UI components for Flutter (iOS and Android).

Flutter component library with design tokens, light, dark and high-contrast themes, and no third-party dependencies.

## About

syzygy-ui-flutter is the design system for Syzygy Flutter apps: themes with light, dark and high-contrast variants, design tokens and ready-made components. It depends on Foundation only and is usable without adopting Core, Services or AI.

### Ecosystem

`syzygy-ui-flutter` is the design system layer. It depends only on the Flutter SDK and [`syzygy-foundation-flutter`](https://github.com/Syzygy-Hub/syzygy-foundation-flutter), never on Core, Services or AI.

Full ecosystem architecture: [ecosystem-fragment.md](https://github.com/Syzygy-Hub/.github/blob/main/docs/ecosystem-fragment.md)

## Platforms

| Platform | Min Version | Package Manager | Status |
|---|---|---|---|
| Flutter | Flutter 3.35+ | pub.dev | ✅ Supported |

## Requirements

- Flutter 3.35+
- Dart 3.9+

## Installation

Add to your `pubspec.yaml`:
```yaml
dependencies:
  syzygy_ui_flutter: ^3.5.7
  syzygy_foundation_flutter: ^3.5.0 # if you pass Foundation types
```

Then run:
```sh
flutter pub get
```

## Architecture

**Module structure:**

- `syzygy_ui_flutter.dart` — the single library: `components`, `theme`, `tokens`, `transitions`, `images`, `utils`

**Depends on:** syzygy-foundation-flutter

**Used by:** apps, such as syzygy-base-flutter

## Components

Components by category:

Several components are named to avoid colliding with Flutter Material's own widgets of the same name — either by using a distinct name (e.g. `SliderInput` instead of `Slider`, `SyzygyAppBar` instead of `AppBar`), or by hiding Material's version in favor of this library's (e.g. `import 'package:flutter/material.dart' hide TabBar;`), the same way this library's own `Badge` already hides Material's `Badge`. Any collision-hiding or collision-avoiding component is noted below.

- **Buttons:** PrimaryButton, SecondaryButton, DestructiveButton, GhostButton, AppIconButton, AppFloatingActionButton *(distinct name — avoids colliding with Material's `FloatingActionButton`)*
- **Inputs:** TextInput (`autocorrect: false` for names, codes and addresses), SecureInput, SearchInput (debounced, with clear button), ToggleSwitch, CheckboxInput, RadioButtonInput, SliderInput, Dropdown *(`searchable: true` adds a filtering search field)*, SegmentedControl *(`SegmentedControl.multiSelect` for several choices)*, QuantityStepper, TextArea, OTPInput, TagInput, DatePickerField, TimePickerField, AppFormField *(distinct name — avoids colliding with Flutter's own `FormField<T>` base class)*, PasswordStrengthIndicator, PhoneInput (tappable flag + dial-code prefix, minimal 15-country default list, overridable), CurrencyInput (locale-aware, no `intl` dependency)
- **Display:** Avatar, DividerLine, Chip *(hides Material's `Chip`)*, ListRow, SectionHeader, LazyImageView, StarRatingView *(pass `onRatingChanged` for input)*, CountBadge, AvatarGroup, StatsCard *(aka MetricCard)*, PageControl *(aka DotIndicator; read-only, syncs with `PagerView`)*, Accordion (one or more collapsible sections; single-open-by-default via `allowMultipleOpen`), Timeline *(aka ActivityFeed)*, ColorSwatchView *(distinct name — avoids colliding with Flutter Material's own `ColorSwatch<T>` class)*
- **Feedback:** LoadingView, EmptyStateView, ToastView, ProgressBar, PullToRefresh, ErrorStateView, SkeletonView, CircularProgress, InlineAlert *(aka Banner — distinct name avoids colliding with both Material's `Banner` and `MaterialBanner`)*, AppSnackbar *(builder around Material's own `SnackBar`, not a widget; closes after its duration, also with an action — distinct name avoids colliding with Material's `SnackBar`)*, NetworkStatusBanner (consumer-driven `isOffline` prop — Flutter has no built-in connectivity API, so this doesn't self-detect), ConfirmDialog (preset `ModalDialog` variant with confirm/cancel + `isDestructive` styling)
- **Overlay:** ModalDialog, BottomSheet *(hides Material's `BottomSheet`)*, ActionSheet, Popover, AppTooltip *(distinct name — avoids colliding with Material's `Tooltip`)*
- **Navigation:** AppBackButton, TabBar *(hides Material's `TabBar`)*, SyzygyAppBar *(distinct name — no hide needed; implements `PreferredSizeWidget` so it still works in `Scaffold(appBar: ...)`)*, SideMenu *(aka Drawer — wraps Material's own `Drawer` for `Scaffold(drawer: ...)` integration)*, FloatingTabBar (floating pill bar; `showLabels: false` for icons only), StepIndicator *(aka WizardSteps)*, Breadcrumbs
- **Cards:** CardView
- **Badges:** Badge *(hides Material's `Badge`)*
- **Layout:** KeyboardAvoidingScrollView, PagerView *(swipeable paged content, not navigation chrome; `onPageChanged` reports the current page index for you to use as local state — e.g. a carousel — or feed into a navigator, as needed)*, AdaptiveStack, FlowLayout, StickyHeader, SafeAreaWrapper (themed wrapper around Flutter's own native `SafeArea`), LabeledDivider (wraps `DividerLine` with a centered/leading/trailing label; a long label wraps)
- **Transitions:** `NavigationTransitions.slideTransition`, `.crossFadeTransition`, `.slideVerticalTransition`, `.modalPresentationTransition`, `.scaleTransition`, `.fadeThroughTransition` — `PageRouteBuilder` factories

### Design tokens

All tokens live under `lib/src/tokens/`.

**Colors**

Colors come from the Syzygy token file, generated into `lib/src/tokens/color_tokens.dart` (do not edit it). `SyzygyTheme.colors` and the `AppColors` theme extension both read from it.

| Token | Light | Dark |
|---|---|---|
| `primary` | `#5B52C4` | `#ADA7F0` |
| `error` / `destructive` | `#C42B2B` | `#FF8A80` |
| `success` | `#146C51` | `#5FD3A8` |
| `warning` | `#8F5200` | `#FFC266` |
| `background` | `#F4F4F8` | `#000000` |
| `surface` | `#FFFFFF` | `#1C1C1E` |
| `textPrimary` | `#1C1C1E` | `#F2F2F7` |
| `textSecondary` | `#55555C` | `#B4B4BA` |
| `border` | `#D1D1D6` | `#48484A` |

**Typography (`AppTypography`)**

Thin wrappers over `Theme.of(context).textTheme`: `displayLarge` · `headlineLarge` · `headlineMedium` · `titleLarge` · `titleMedium` · `bodyLarge` · `bodyMedium` · `bodySmall` · `labelLarge` · `labelSmall` · `largeTitle` (bold `displayLarge`).

```dart
Text('Hello', style: AppTypography.titleMedium(context))
```

**Spacing (`AppSpacing`)**

| Token | Value |
|---|---|
| `xxs` | 2.0 |
| `xs` | 4.0 |
| `sm` | 8.0 |
| `md` | 16.0 |
| `lg` | 24.0 |
| `xl` | 32.0 |
| `xxl` | 48.0 |
| `xxxl` | 64.0 |

**Corner Radius (`AppRadius`)**

| Token | Value |
|---|---|
| `xs` | 2.0 |
| `sm` | 4.0 |
| `md` | 8.0 |
| `lg` | 16.0 |
| `xl` | 24.0 |
| `full` | 9999.0 (pill/capsule shapes) |

**Elevation (`AppElevation`)**

| Token | Value |
|---|---|
| `none` | 0.0 |
| `sm` | 1.0 |
| `md` | 4.0 |
| `lg` | 8.0 |

**Opacity (`AppOpacity`)**

| Token | Value |
|---|---|
| `disabled` | 0.38 |
| `secondary` | 0.60 |
| `overlay` | 0.54 |

**Border Width (`AppBorderWidth`)**

| Token | Value |
|---|---|
| `thin` | 0.5 |
| `regular` | 1.0 |
| `thick` | 2.0 |

**Icon Size (`AppIconSize`)**

| Token | Value |
|---|---|
| `sm` | 16.0 |
| `md` | 20.0 |
| `lg` | 24.0 |
| `xl` | 32.0 |

**Animation (`AppAnimationDuration` / `AppAnimationEasing`)**

| Duration Token | Value |
|---|---|
| `fast` | 150ms |
| `normal` | 300ms |
| `slow` | 500ms |

| Easing Token | Maps to |
|---|---|
| `standard` | `Curves.easeInOut` |
| `decelerate` | `Curves.decelerate` |
| `accelerate` | `Curves.easeIn` |
| `spring` | `Curves.elasticOut` (closest built-in approximation — Flutter has no true physics-spring curve) |

## Usage

### Basics

```dart
import 'package:syzygy_ui_flutter/syzygy_ui_flutter.dart';

PrimaryButton(label: 'Get Started', onPressed: () {})

TextInput(label: 'Email', controller: emailController)

Badge(text: 'New', variant: BadgeVariant.primary)
```

### Theming

Put `SyzygyThemeProvider` above the `Navigator`, so dialogs, sheets and snackbars are themed too:

```dart
MaterialApp(
  builder: (context, child) => SyzygyThemeProvider(child: child!),
  home: const MyHomePage(),
)
```

With no `theme`, it follows the system light/dark and high-contrast settings and updates live. An explicit `theme` always wins:

```dart
SyzygyThemeProvider(theme: SyzygyTheme.dark, child: child!)
```

The provider also applies the matching Material `ThemeData` to everything below it. Without a provider, components follow the brightness of the surrounding Material theme (`AppTheme.light()` / `AppTheme.dark()`).

**Your own brand colours**

Pass `lightTheme` and `darkTheme`; the app still switches between them with the system:

```dart
SyzygyThemeProvider(
  lightTheme: SyzygyTheme.defaultTheme.copyWith(
    colors: SyzygyColors.defaultColors.copyWith(
      primary: const Color(0xFF00695C),
      onPrimary: Colors.white,
      primaryMuted: const Color(0xFFB2DFDB),
      link: const Color(0xFF00695C),
      focus: const Color(0xFF00695C),
    ),
  ),
  darkTheme: SyzygyTheme.dark.copyWith(
    colors: SyzygyColors.darkColors.copyWith(
      primary: const Color(0xFF80CBC4),
      onPrimary: const Color(0xFF00201C),
      primaryMuted: const Color(0xFF004D40),
      link: const Color(0xFF80CBC4),
      focus: const Color(0xFF80CBC4),
    ),
  ),
  child: child!,
)
```

Check the contrast of the colours you choose. When the system asks for high contrast in light mode, `highContrastTheme` is used; pass your own to keep your brand there.

A custom font goes in the typography styles (`fontFamily`).

**Using the theme**

```dart
final theme = SyzygyThemeProvider.of(context);
theme.colors.primary;
theme.radius.md;
theme.spacing.lg;
theme.typography.headline;
```

Every component also takes a `theme` parameter for a one-off override.

**Runtime switching**

```dart
SyzygyThemeProvider(
  builder: (context, setTheme) => TextButton(
    onPressed: () => setTheme(SyzygyTheme.dark), // setTheme(null) follows the system
    child: const Text('Dark'),
  ),
)
```

**Text and translation**

Every built-in English string can be replaced:

```dart
SyzygyThemeProvider(
  strings: const SyzygyStrings(retry: 'Erneut versuchen', cancel: 'Abbrechen'),
  child: child!,
)
```

### Forms, screens and paging

```dart
ValidatedFormField<String>(
  label: 'Email',
  value: email,
  rules: [emailRule], // your own, or Core's
  showErrors: submitted,
  child: TextField(onChanged: onEmail),
)

LoadStateView<User>(
  state: userState, // Foundation LoadState
  retry: reload, // offered only for retryable errors
  content: (context, user) => Text(user.name),
)

PagedList<Item>(
  state: itemsState, // LoadState<SyzygyPage<Item>>; join pages with appendPage
  loadNext: loadNext,
  retry: loadNext,
  row: (context, item) => ListRow(title: item.name),
)
```

Also: `SyzygyErrorView`, `ConnectivityBanner`, `FormattedDateText`, and `DatePickerField(style: SyzygyDateStyle.medium)`.

- The load-state view shows loading, empty, error or content; an error over a kept value shows a small notice above it. Retry is offered only for errors Foundation calls retryable.
- The paged list asks for the next page once for each page value it is given, and again for a new one, also after a reload. Join pages with Foundation `appendPage`.
- The form field shows a rule's first message once the value changes, or at once when you set its show-errors flag. An explicit error wins; `""` counts as none.

### Dates

`SyzygyDateFormatter` uses Flutter's `MaterialLocalizations`, which are English only unless your app adds `flutter_localizations`. Pass the loaded localizations, or use `SyzygyDateFormatter.load(locale, delegate: ...)`. `timeZoneOffset` is a fixed offset from UTC (no daylight saving rules); leave it null for the device's zone. Relative wording comes from `SyzygyStrings`: "just now" under one minute, then whole minutes, hours and days.

### Logging and tracking

Nothing is logged or tracked unless you pass a logger or an analytics provider. A button records only when it has a tracking name that is not empty or only white space; its title is never used.

```dart
PrimaryButton(
  label: 'Save',
  onPressed: save,
  trackingName: 'save', // without a name (or with a blank one) nothing is recorded
  logger: logger,
  analytics: analytics,
)
```

### Images

`LazyImageView` loads `http` and `https` addresses that have a host and no leading white space, within 15 seconds and up to 10 MB, following up to 5 redirects. Any 2xx status is success and an HTTP status error is not retried. A logged failure carries the `host` and the `reason`, never the full address.

A refused or failed load is not retried until the view loads again.

### Inputs

`CurrencyInput` follows the locale's decimal separator and reports `null` when empty; pass `currencyCode: 'JPY'` for currencies without decimals. `PhoneInput` reports `raw`, `formatted` and `e164`. `OTPInput` supports system autofill and paste. The parsers are public: `parseCurrencyInput`, `normalizePhoneNumber`, `sanitizeOneTimeCode`.

Phone numbers accept any Unicode decimal digit and show it as ASCII. `formatPhoneNumber` returns a number starting with "+" (also after "(", or full-width) unchanged, and an empty string for text with no digits.

Phone numbers are grouped by dial code for display while the field is not focused. Any Unicode decimal digit counts and is shown as ASCII; a number starting with "+" is returned unchanged.

## Platform Notes

**PagerView — placement note**: PagerView is a presentational paged-content component, not a navigation element. It is listed under **Layout** for that reason — wire its `onPageChanged` output into your own navigator if you want navigation semantics.

**NetworkStatusBanner — Flutter note**: Flutter has no built-in connectivity API, so this library does not detect the network. Pass `isOffline` to `NetworkStatusBanner`, or pass a Foundation `ConnectivityProvider` to `ConnectivityBanner` (Services ships ones your detector can report to).

On the web the browser loads images, so the size limit and redirect check of `LazyImageView` do not apply.

## Contributing

Contributions are welcome. Please follow the [Syzygy engineering standards](https://github.com/Syzygy-Hub/.github/tree/main/engineering/standards) when submitting pull requests.

### Tests

Golden images in `test/goldens/` are compared on macOS only. Regenerate them there with `flutter test --update-goldens test/golden_test.dart`.

## Releases

1. On a `release/x.y.z` branch, set the version in `pubspec.yaml`, `syzygy.yml` and `lib/src/version.dart`, and add a `## [x.y.z] - YYYY-MM-DD` entry to `CHANGELOG.md`.
2. Check:
```sh
flutter analyze
flutter test
dart pub publish --dry-run
```
3. Open a pull request into `main` and merge it once CI is green.
4. Tag the merge commit with the bare version (no `v`) and push the tag. The release workflow publishes to pub.dev and creates the GitHub release.

**Version format**

- Patch: `1.0.1` — bug fixes
- Minor: `1.1.0` — new features
- Major: `2.0.0` — breaking changes

3.5.0 is an agreed exception: it has breaking changes, kept in step with the other Syzygy layers.

See the [Syzygy Release Standard](https://github.com/Syzygy-Hub/.github/blob/main/engineering/standards/release-standard.md).

### Upgrading to 3.5.0

3.5.0 has breaking changes. See the migration table in [CHANGELOG.md](CHANGELOG.md).

## License

MIT, [Ayush Kumar Sethi](https://github.com/aks5686). See [LICENSE](LICENSE).
