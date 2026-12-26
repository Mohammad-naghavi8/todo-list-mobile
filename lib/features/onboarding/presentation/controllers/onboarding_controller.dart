import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../app/router/app_routes.dart';
import '../../domain/entities/onboarding_slide.dart';

class OnboardingController extends GetxController {
  OnboardingController({List<OnboardingSlide>? slides, this._onFinished})
    : slides = slides ?? kOnboardingSlides;

  final List<OnboardingSlide> slides;
  final void Function()? _onFinished;

  late final PageController pageController;
  final RxInt currentPage = 0.obs;

  static const Duration _pageTransitionDuration = Duration(milliseconds: 300);

  bool get isFirstPage => currentPage.value == 0;
  bool get isLastPage => currentPage.value == slides.length - 1;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
  }

  void onPageChanged(int index) {
    if (index < 0 || index >= slides.length) return;
    currentPage.value = index;
  }

  void nextPage() {
    if (isLastPage) {
      completeOnboarding();
      return;
    }
    _animateToPage(currentPage.value + 1);
  }

  void previousPage() {
    if (isFirstPage) return;
    _animateToPage(currentPage.value - 1);
  }

  void skipOnboarding() {
    completeOnboarding();
  }

  void completeOnboarding() {
    if (_onFinished != null) {
      _onFinished();
      return;
    }
    Get.toNamed<void>(AppRoutes.welcome);
  }

  void _animateToPage(int targetIndex) {
    currentPage.value = targetIndex;
    if (!pageController.hasClients) return;
    pageController.animateToPage(
      targetIndex,
      duration: _pageTransitionDuration,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
