import 'package:flutter/material.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart';

import '../../theme/theme.dart';
import '../buttons/ghost_button.dart';
import '../feedback/inline_alert.dart';
import '../feedback/load_state_view.dart';

/// A list loaded page by page.
///
/// It calls [loadNext] when the last row appears and the page says there is
/// more, once for each page, and never while loading or after a failure. Join
/// the pages with Foundation's `appendPage`. A footer shows loading, or the
/// error with a retry button.
class PagedList<T> extends StatefulWidget {
  const PagedList({
    super.key,
    required this.state,
    required this.loadNext,
    required this.retry,
    required this.row,
    this.controller,
    this.padding,
    this.theme,
  });

  final LoadState<SyzygyPage<T>> state;
  final VoidCallback loadNext;
  final VoidCallback retry;
  final Widget Function(BuildContext context, T item) row;
  final ScrollController? controller;
  final EdgeInsetsGeometry? padding;
  final SyzygyTheme? theme;

  @override
  State<PagedList<T>> createState() => _PagedListState<T>();
}

class _PagedListState<T> extends State<PagedList<T>> {
  // The page whose successor was asked for.
  SyzygyPage<T>? _asked;

  void _askAfter(SyzygyPage<T> page) {
    if (widget.state is! LoadStateLoaded<SyzygyPage<T>>) return;
    if (!page.hasNextPage || identical(page, _asked)) return;
    _asked = page;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.loadNext();
    });
  }

  @override
  void didUpdateWidget(PagedList<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A failure or a reload from nothing: the same page may be asked again.
    if (widget.state.error != null || widget.state.value == null) {
      _asked = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = widget.theme ?? SyzygyThemeProvider.of(context);

    // LoadStateView's error notice sits above the content; here the error
    // belongs in the footer, so it gets the state without it.
    final state = widget.state;
    final value = state.value;
    return LoadStateView<SyzygyPage<T>>(
      state: value != null && state.error != null
          ? LoadState<SyzygyPage<T>>.loaded(value)
          : state,
      retry: widget.retry,
      theme: theme,
      content: (context, page) {
        final footer = _footer(context, theme);
        return ListView.builder(
          controller: widget.controller,
          padding: widget.padding,
          itemCount: page.items.length + (footer == null ? 0 : 1),
          itemBuilder: (context, index) {
            if (index >= page.items.length) return footer!;
            if (index == page.items.length - 1) _askAfter(page);
            return widget.row(context, page.items[index]);
          },
        );
      },
    );
  }

  Widget? _footer(BuildContext context, SyzygyTheme theme) {
    final error = widget.state.error;
    final strings = SyzygyThemeProvider.stringsOf(context);
    if (widget.state.isLoading) {
      return Padding(
        padding: EdgeInsets.all(theme.spacing.md),
        child: Center(
          child: CircularProgressIndicator(
            color: theme.colors.primary,
            semanticsLabel: strings.loading,
          ),
        ),
      );
    }
    if (error == null) return null;
    return Padding(
      padding: EdgeInsets.all(theme.spacing.sm),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InlineAlert(
            message: error.message,
            variant: AlertVariant.error,
            theme: theme,
          ),
          GhostButton(
            label: strings.retry,
            onPressed: widget.retry,
            theme: theme,
          ),
        ],
      ),
    );
  }
}
