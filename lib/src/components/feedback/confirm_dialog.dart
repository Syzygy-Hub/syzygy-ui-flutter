import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';
import '../overlay/modal_dialog.dart';

/// A title, message, cancel and confirm dialog.
class ConfirmDialog extends StatelessWidget {
  const ConfirmDialog({
    super.key,
    required this.title,
    required this.message,
    this.confirmLabel,
    this.cancelLabel,
    this.isDestructive = false,
    this.theme,
  });

  final String title;
  final String message;
  final String? confirmLabel;
  final String? cancelLabel;
  final bool isDestructive;
  final SyzygyTheme? theme;

  /// Shows the dialog; true when confirmed, false when cancelled or dismissed.
  static Future<bool> show(
    BuildContext context, {
    required String title,
    required String message,
    String? confirmLabel,
    String? cancelLabel,
    bool isDestructive = false,
    SyzygyTheme? theme,
  }) async {
    final result = await ModalDialog.show<bool>(
      context,
      theme: theme,
      builder: (_) => ConfirmDialog(
        title: title,
        message: message,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        isDestructive: isDestructive,
        theme: theme,
      ),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final strings = SyzygyThemeProvider.stringsOf(context);
    final buttonStyle = TextButton.styleFrom(
      minimumSize: const Size(48, 48),
      foregroundColor: theme.colors.primary,
      textStyle: withFont(
        theme,
        theme.typography.subheadline.copyWith(fontWeight: FontWeight.w600),
      ),
    );

    return themed(
      theme,
      Semantics(
        liveRegion: true,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(
                  title,
                  style: theme.typography.title.copyWith(
                    color: theme.colors.onSurface,
                  ),
                ),
              ),
              SizedBox(height: theme.spacing.sm),
              Text(
                message,
                style: theme.typography.subheadline.copyWith(
                  color: theme.colors.textSecondary,
                ),
              ),
              SizedBox(height: theme.spacing.lg),
              OverflowBar(
                alignment: MainAxisAlignment.end,
                spacing: theme.spacing.sm,
                overflowAlignment: OverflowBarAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    style: buttonStyle,
                    child: Text(cancelLabel ?? strings.cancel),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    style: isDestructive
                        ? buttonStyle.copyWith(
                            foregroundColor: WidgetStatePropertyAll(
                              theme.colors.error,
                            ),
                          )
                        : buttonStyle,
                    child: Text(confirmLabel ?? strings.confirm),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
