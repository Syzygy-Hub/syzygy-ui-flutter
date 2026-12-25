import 'package:flutter/material.dart' hide BottomSheet;

import '../../theme/theme.dart';
import 'bottom_sheet.dart';

/// A single action listed in an [ActionSheet].
class ActionSheetItem {
  const ActionSheetItem({
    required this.label,
    this.isDestructive = false,
    required this.onTap,
  });

  final String label;
  final bool isDestructive;
  final VoidCallback onTap;
}

/// A bottom sheet listing labelled actions.
class ActionSheet extends StatelessWidget {
  const ActionSheet({super.key, required this.actions, this.theme});

  final List<ActionSheetItem> actions;
  final SyzygyTheme? theme;

  static Future<void> show(
    BuildContext context, {
    required List<ActionSheetItem> actions,
    SyzygyTheme? theme,
  }) {
    return BottomSheet.show<void>(
      context,
      theme: theme,
      builder: (_) => ActionSheet(actions: actions, theme: theme),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);

    return SingleChildScrollView(
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final action in actions)
              Semantics(
                container: true,
                button: true,
                child: InkWell(
                  onTap: () {
                    Navigator.of(context).pop();
                    action.onTap();
                  },
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 48),
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(vertical: theme.spacing.sm),
                    child: Text(
                      action.label,
                      textAlign: TextAlign.center,
                      style: theme.typography.body.copyWith(
                        color: action.isDestructive
                            ? theme.colors.error
                            : theme.colors.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
