// Fresh widgets on every build keep the two brightness renders independent.
// ignore_for_file: prefer_const_constructors
// ignore_for_file: prefer_const_literals_to_create_immutables
import 'package:flutter/material.dart' hide Badge, BottomSheet, Chip, TabBar;
import 'package:syzygy_ui_flutter/syzygy_ui_flutter.dart';

const _items = [
  TabBarItem(tag: 'home', icon: Icons.home, label: 'Home'),
  TabBarItem(tag: 'search', icon: Icons.search, label: 'Search'),
  TabBarItem(tag: 'me', icon: Icons.person, label: 'Profile'),
];

Widget _page(List<Widget> children) => Padding(
  padding: const EdgeInsets.all(12),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final child in children) ...[child, const SizedBox(height: 10)],
    ],
  ),
);

void _noop([Object? _]) {}

/// The main components, shared by the accessibility and golden tests.
final Map<String, Widget Function()> galleryPages = {
  'buttons': () => _page([
    PrimaryButton(label: 'Primary', icon: Icons.check, onPressed: _noop),
    const PrimaryButton(label: 'Primary disabled', onPressed: null),
    SecondaryButton(label: 'Secondary', onPressed: _noop),
    const SecondaryButton(label: 'Secondary disabled', onPressed: null),
    DestructiveButton(label: 'Delete', onPressed: _noop),
    GhostButton(label: 'Ghost', onPressed: _noop),
    const GhostButton(label: 'Ghost disabled', onPressed: null),
    Row(
      children: [
        AppIconButton(icon: Icons.add, semanticLabel: 'Add', onPressed: _noop),
        AppBackButton(onPressed: _noop),
        AppFloatingActionButton(
          icon: Icons.edit,
          semanticLabel: 'Edit',
          onPressed: _noop,
        ),
      ],
    ),
    SegmentedControl<String>.multiSelect(
      options: const ['Day', 'Week', 'Month'],
      selections: const {'Day', 'Week'},
      onSelectionsChanged: _noop,
      optionTitle: (o) => o,
    ),
    SegmentedControl<String>(
      options: const ['List', 'Grid'],
      selection: 'List',
      onChanged: _noop,
      optionTitle: (o) => o,
    ),
  ]),
  'inputs': () => _page([
    const TextInput(label: 'Email', hintText: 'you@example.com'),
    const TextInput(label: 'With error', errorText: 'Required'),
    const TextInput(label: 'Disabled', hintText: 'No entry', enabled: false),
    const SecureInput(label: 'Password'),
    const PasswordStrengthIndicator(password: 'Str0ng!Passw0rd'),
    const CurrencyInput(label: 'Amount', value: 1250.5),
    const PhoneInput(label: 'Phone'),
    OTPInput(code: '123', onCodeChange: _noop),
    const SearchInput(),
  ]),
  'controls': () => _page([
    CheckboxInput(label: 'Remember me', value: true, onChanged: _noop),
    RadioButtonInput<int>(
      label: 'Option',
      value: 1,
      groupValue: 1,
      onChanged: _noop,
    ),
    ToggleSwitch(label: 'Notifications', value: true, onChanged: _noop),
    SliderInput(label: 'Volume', value: 0.4, onChanged: _noop),
    QuantityStepper(value: 2, onChanged: _noop),
    Dropdown<String>(
      label: 'Country',
      value: 'India',
      options: const ['India'],
      onChanged: _noop,
      optionTitle: (o) => o,
    ),
    Dropdown<String>(
      searchable: true,
      label: 'City',
      value: null,
      options: const ['Pune'],
      onChanged: _noop,
      optionTitle: (o) => o,
    ),
    DatePickerField(label: 'Date', onDateChange: _noop),
    TimePickerField(label: 'Time', onTimeChange: _noop),
    TagInput(tags: const ['flutter', 'dart'], onTagsChange: _noop),
    StarRatingView(rating: 3, onRatingChanged: _noop),
  ]),
  'display': () => _page([
    const Row(
      children: [
        Avatar(initials: 'AK'),
        SizedBox(width: 12),
        AvatarGroup(avatars: ['A', 'B', 'C', 'D', 'E'], max: 3),
        SizedBox(width: 12),
        CountBadge(count: 7),
      ],
    ),
    const Wrap(
      spacing: 6,
      children: [
        Badge(text: 'Primary'),
        Badge(text: 'Success', variant: BadgeVariant.success),
        Badge(text: 'Warning', variant: BadgeVariant.warning),
        Badge(text: 'Error', variant: BadgeVariant.error),
      ],
    ),
    const StatsCard(
      label: 'Revenue',
      value: '12,400',
      trend: TrendDirection.up,
      trendValue: '+12%',
    ),
    const CardView(child: Text('A card')),
    ListRow(title: 'Settings', subtitle: 'Preferences', onTap: _noop),
    SectionHeader(
      title: 'Recent',
      actionLabel: 'See all',
      onActionPressed: _noop,
    ),
    const LabeledDivider(label: 'or'),
    const PageControl(pageCount: 3, currentPage: 1),
    const Timeline(
      items: [
        TimelineItem(title: 'Placed', subtitle: 'Paid', timestamp: '9:00'),
        TimelineItem(title: 'Shipped'),
      ],
    ),
    Accordion(
      sections: const [
        AccordionSection(title: 'Section', child: Text('Content')),
      ],
      initiallyOpenIndexes: const {0},
    ),
    const ColorSwatchView(color: Colors.teal, label: 'Teal', isSelected: true),
  ]),
  'feedback': () => _page([
    const NetworkStatusBanner(isOffline: true),
    const InlineAlert(message: 'Information', variant: AlertVariant.info),
    const InlineAlert(message: 'Saved', variant: AlertVariant.success),
    const InlineAlert(message: 'Careful', variant: AlertVariant.warning),
    const InlineAlert(message: 'Failed', variant: AlertVariant.error),
    const ProgressBar(progress: 0.6),
    const Row(children: [CircularProgress(progress: 0.7)]),
    const SkeletonView(),
    ErrorStateView(
      title: 'Something went wrong',
      subtitle: 'Check your connection',
      onRetryPressed: _noop,
    ),
    EmptyStateView(
      icon: Icons.inbox,
      title: 'Nothing here',
      subtitle: 'Yet',
      ctaLabel: 'Add',
      onCtaPressed: _noop,
    ),
  ]),
  'navigation': () => _page([
    const SyzygyAppBar(title: 'Title'),
    Breadcrumbs(
      items: [
        BreadcrumbItem(label: 'Home', onTap: _noop),
        const BreadcrumbItem(label: 'Settings'),
      ],
    ),
    const StepIndicator(steps: ['One', 'Two', 'Three'], currentStep: 1),
    TabBar<String>(items: _items, selection: 'home', onSelectionChanged: _noop),
    FloatingTabBar<String>(
      items: _items,
      selection: 'home',
      onSelectionChange: _noop,
    ),
    FloatingTabBar<String>(
      items: _items,
      selection: 'home',
      showLabels: false,
      onSelectionChange: _noop,
    ),
    const Chip(text: 'Chip'),
    Chip(text: 'Removable', onRemove: _noop),
  ]),
};
