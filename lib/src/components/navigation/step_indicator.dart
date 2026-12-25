import 'package:flutter/material.dart';

import '../../theme/theme.dart';

/// A horizontal step-progress indicator.
class StepIndicator extends StatelessWidget {
  const StepIndicator({
    super.key,
    required this.steps,
    required this.currentStep,
    this.theme,
  });

  final List<String> steps;
  final int currentStep;
  final SyzygyTheme? theme;

  @override
  Widget build(BuildContext context) {
    final theme = this.theme ?? SyzygyThemeProvider.of(context);
    final strings = SyzygyThemeProvider.stringsOf(context);
    final c = theme.colors;

    return Row(
      children: List.generate(steps.length, (index) {
        final isCompleted = index < currentStep;
        final isActive = index == currentStep;
        final isLast = index == steps.length - 1;

        final Widget marker;
        if (isCompleted) {
          marker = CircleAvatar(
            radius: 10,
            backgroundColor: c.primary,
            child: Icon(Icons.check, size: 12, color: c.onPrimary),
          );
        } else {
          marker = Container(
            width: isActive ? 20 : 8,
            height: isActive ? 20 : 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive ? null : c.border,
              border: isActive ? Border.all(color: c.primary, width: 2) : null,
            ),
          );
        }

        final state = isCompleted
            ? strings.stepCompleted
            : isActive
            ? strings.stepCurrent
            : null;

        return Expanded(
          flex: isLast ? 0 : 1,
          child: Row(
            children: [
              Semantics(
                container: true,
                label: state == null ? steps[index] : '${steps[index]}, $state',
                child: marker,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    height: 2,
                    color: isCompleted ? c.primary : c.border,
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}
