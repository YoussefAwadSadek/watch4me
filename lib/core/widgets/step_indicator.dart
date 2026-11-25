import 'package:flutter/material.dart';
import 'package:watch4me/core/theme/app_colors.dart';

/// Progress through the onboarding screens: finished steps are dim blush,
/// the current step is a wide blush pill, and upcoming steps are faint mauve.
class StepIndicator extends StatelessWidget {
  const StepIndicator({super.key, required this.current, required this.total});

  /// 1-based index of the current step.
  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Step $current of $total',
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(total, (i) {
            final step = i + 1;
            final isCurrent = step == current;
            return Container(
              margin: const EdgeInsetsDirectional.only(end: 6),
              width: isCurrent ? 28 : 8,
              height: 8,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: isCurrent
                    ? AppColors.primary
                    : step < current
                    ? AppColors.primary.withValues(alpha: 0.55)
                    : AppColors.muted.withValues(alpha: 0.3),
              ),
            );
          }),
        ),
      ),
    );
  }
}
