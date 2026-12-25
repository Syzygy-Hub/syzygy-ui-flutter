import 'package:flutter/widgets.dart';

/// A destination shown in `TabBar` or `FloatingTabBar`.
class TabBarItem<T> {
  const TabBarItem({
    required this.tag,
    required this.icon,
    required this.label,
  });

  final T tag;
  final IconData icon;
  final String label;
}
