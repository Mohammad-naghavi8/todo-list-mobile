// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/onboarding_slide.dart';
import 'onboarding_illustrations.dart';

class OnboardingSlideView extends StatelessWidget {
  const OnboardingSlideView({super.key, required this.slide});

  final OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final illustrationSize = (constraints.maxHeight * 0.44).clamp(
          150.0,
          250.0,
        );

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageHorizontal,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OnboardingIllustration(
                  type: slide.illustration,
                  maxDimension: illustrationSize,
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  slide.title,
                  textAlign: TextAlign.center,
                  style: AppTypography.screenTitle,
                ),
                const SizedBox(height: AppSpacing.md),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 320),
                  child: Text(
                    slide.description,
                    textAlign: TextAlign.center,
                    style: AppTypography.body,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
