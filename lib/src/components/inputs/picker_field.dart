// Internal. The tappable field shared by the date and time pickers.
import 'package:flutter/material.dart';

import '../../theme/component_support.dart';
import '../../theme/theme.dart';

class PickerField extends StatelessWidget {
  const PickerField({
    super.key,
    required this.theme,
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  final SyzygyTheme theme;
  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(theme.radius.md);
    return themed(
      theme,
      Semantics(
        button: true,
        label: label,
        value: value,
        onTap: onTap,
        excludeSemantics: true,
        child: Material(
          color: theme.colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: radius,
            side: BorderSide(color: theme.colors.border),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: theme.spacing.md,
                  vertical: theme.spacing.sm,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            label,
                            style: theme.typography.caption.copyWith(
                              color: theme.colors.textSecondary,
                            ),
                          ),
                          Text(value, style: inputTextStyle(theme)),
                        ],
                      ),
                    ),
                    Icon(icon, size: 20, color: theme.colors.secondary),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
