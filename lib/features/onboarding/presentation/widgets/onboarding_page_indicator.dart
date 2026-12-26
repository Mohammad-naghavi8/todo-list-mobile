// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';

class OnboardingPageIndicator extends StatelessWidget {
  const OnboardingPageIndicator({
    super.key,
    required this.count,
    required this.activeIndex,
  });

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final duration = reduceMotion
        ? Duration.zero
        : const Duration(milliseconds: 220);

    return Semantics(
      label: 'Step ${activeIndex + 1} of $count',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List<Widget>.generate(count, (index) {
          final isActive = index == activeIndex;
          return AnimatedContainer(
            duration: duration,
            curve: Curves.easeOutCubic,
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xxs),
            width: isActive ? 30 : 22,
            height: 4,
            decoration: BoxDecoration(
              color: isActive
                  ? AppColors.textPure
                  : AppColors.indicatorInactive,
              borderRadius: AppRadius.pillRadius,
            ),
          );
        }),
      ),
    );
  }
}
