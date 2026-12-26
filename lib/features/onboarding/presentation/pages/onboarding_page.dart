// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/uptodo_buttons.dart';
import '../controllers/onboarding_controller.dart';
import '../widgets/onboarding_page_indicator.dart';
import '../widgets/onboarding_slide_view.dart';

class OnboardingPage extends GetView<OnboardingController> {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: Column(
              children: [
                _OnboardingTopBar(onSkip: controller.skipOnboarding),
                Expanded(
                  child: PageView.builder(
                    controller: controller.pageController,
                    itemCount: controller.slides.length,
                    onPageChanged: controller.onPageChanged,
                    itemBuilder: (context, index) {
                      return OnboardingSlideView(
                        slide: controller.slides[index],
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    top: AppSpacing.md,
                    bottom: AppSpacing.lg,
                  ),
                  child: Obx(
                    () => OnboardingPageIndicator(
                      count: controller.slides.length,
                      activeIndex: controller.currentPage.value,
                    ),
                  ),
                ),
                _OnboardingBottomBar(controller: controller),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingTopBar extends StatelessWidget {
  const _OnboardingTopBar({required this.onSkip});

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton(onPressed: onSkip, child: const Text('SKIP')),
      ),
    );
  }
}

class _OnboardingBottomBar extends StatelessWidget {
  const _OnboardingBottomBar({required this.controller});

  final OnboardingController controller;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final duration = reduceMotion
        ? Duration.zero
        : const Duration(milliseconds: 200);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.pageHorizontal,
        AppSpacing.xs,
        AppSpacing.pageHorizontal,
        AppSpacing.lg,
      ),
      child: Obx(() {
        final isFirst = controller.isFirstPage;
        final isLast = controller.isLastPage;
        final primaryLabel = isLast ? 'GET STARTED' : 'NEXT';

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IgnorePointer(
              ignoring: isFirst,
              child: AnimatedOpacity(
                opacity: isFirst ? 0.35 : 1.0,
                duration: duration,
                child: TextButton(
                  onPressed: isFirst ? null : controller.previousPage,
                  child: const Text('BACK'),
                ),
              ),
            ),
            Flexible(
              child: AnimatedSwitcher(
                duration: duration,
                child: UpTodoPrimaryButton(
                  key: ValueKey<String>(primaryLabel),
                  label: primaryLabel,
                  onPressed: controller.nextPage,
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
