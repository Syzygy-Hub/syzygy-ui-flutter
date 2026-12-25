import 'package:flutter/material.dart';

import '../../theme/theme.dart';

/// Swipeable paged content. Starts on [initialPage], or wherever [controller]
/// says when one is given.
class PagerView extends StatefulWidget {
  const PagerView({
    super.key,
    required this.children,
    this.controller,
    this.initialPage = 0,
    this.onPageChanged,
    this.theme,
  }) : assert(
         controller == null || initialPage == 0,
         'Set the start page on the controller.',
       );

  final List<Widget> children;
  final PageController? controller;
  final int initialPage;
  final ValueChanged<int>? onPageChanged;
  final SyzygyTheme? theme;

  @override
  State<PagerView> createState() => _PagerViewState();
}

class _PagerViewState extends State<PagerView> {
  PageController? _own;

  PageController get _controller =>
      widget.controller ??
      (_own ??= PageController(initialPage: widget.initialPage));

  @override
  void didUpdateWidget(PagerView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller == null &&
        oldWidget.initialPage != widget.initialPage &&
        _own != null &&
        _own!.hasClients) {
      _own!.jumpToPage(widget.initialPage);
    }
  }

  @override
  void dispose() {
    _own?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PageView(
    controller: _controller,
    onPageChanged: widget.onPageChanged,
    children: widget.children,
  );
}
