import 'package:flutter/material.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart';

import '../../theme/theme.dart';
import '../buttons/ghost_button.dart';
import 'empty_state_view.dart';
import 'inline_alert.dart';
import 'loading_view.dart';
import 'syzygy_error_view.dart';

/// Shows a screen from its [LoadState]: loading, empty or error views while
/// there is no value, and [content] once there is one. A failed refresh keeps
/// the content and adds a small error notice.
class LoadStateView<T> extends StatelessWidget {
  const LoadStateView({
    super.key,
    required this.state,
    required this.content,
    this.retry,
    this.theme,
  });

  final LoadState<T> state;
  final Widget Function(BuildContext context, T value) content;
  final VoidCallback? retry;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final value = state.value;
    final error = state.error;

    if (value != null) {
      // The same shape with and without the notice, so the content keeps its
      // state (such as the scroll position).
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (error == null)
            const SizedBox.shrink()
          else
            Padding(
              padding: EdgeInsets.all(theme.spacing.sm),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InlineAlert(
                    message: error.message,
                    variant: AlertVariant.error,
                    theme: theme,
                  ),
                  if (retry != null && error.isRetryable)
                    GhostButton(
                      label: SyzygyThemeProvider.stringsOf(context).retry,
                      onPressed: retry,
                      theme: theme,
                    ),
                ],
              ),
            ),
          Flexible(child: content(context, value)),
        ],
      );
    }
    if (error != null) {
      return _fitted(SyzygyErrorView(error: error, retry: retry, theme: theme));
    }
    if (state.isLoading) return LoadingView(theme: theme);
    return _fitted(
      EmptyStateView(
        icon: Icons.inbox_outlined,
        title: SyzygyThemeProvider.stringsOf(context).emptyTitle,
        subtitle: SyzygyThemeProvider.stringsOf(context).emptyMessage,
        theme: theme,
      ),
    );
  }

  /// Centred, and scrolling when the space is too short.
  static Widget _fitted(Widget child) =>
      Center(child: SingleChildScrollView(child: child));
}
