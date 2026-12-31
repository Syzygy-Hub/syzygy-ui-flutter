import 'package:flutter/material.dart';
import 'package:syzygy_foundation_flutter/syzygy_foundation_flutter.dart';

import '../../theme/theme.dart';
import '../buttons/primary_button.dart';
import 'error_state_view.dart';

/// An error state for a [SyzygyError]. The retry button shows only when the
/// error is retryable and [retry] is given.
class SyzygyErrorView extends StatelessWidget {
  const SyzygyErrorView({
    super.key,
    required this.error,
    this.retry,
    this.icon = Icons.error_outline,
    this.theme,
  });

  final SyzygyError error;
  final VoidCallback? retry;
  final IconData icon;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final strings = SyzygyThemeProvider.stringsOf(context);
    final onRetry = retry;

    return errorStateLayout(
      theme,
      title: strings.errorTitle,
      message: error.message,
      icon: icon,
      action: onRetry != null && error.isRetryable
          ? PrimaryButton(
              label: strings.retry,
              onPressed: onRetry,
              theme: theme,
            )
          : null,
    );
  }
}
