import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:uptodo/features/onboarding/domain/entities/onboarding_slide.dart';
import 'package:uptodo/features/onboarding/presentation/controllers/onboarding_controller.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  group('OnboardingController', () {
    test('starts at first slide with expected boundary flags', () {
      final controller = Get.put(OnboardingController());

      expect(controller.slides.length, kOnboardingSlides.length);
      expect(controller.currentPage.value, 0);
      expect(controller.isFirstPage, isTrue);
      expect(controller.isLastPage, isFalse);
    });

    test('advances through slides and completes on the final slide', () {
      var finished = false;
      final controller = Get.put(
        OnboardingController(onFinished: () => finished = true),
      );

      controller.nextPage();
      expect(controller.currentPage.value, 1);
      expect(controller.isFirstPage, isFalse);
      expect(controller.isLastPage, isFalse);
      expect(finished, isFalse);

      controller.nextPage();
      expect(controller.currentPage.value, 2);
      expect(controller.isLastPage, isTrue);
      expect(finished, isFalse);

      controller.nextPage();
      expect(finished, isTrue);
    });

    test(
      'previousPage does nothing on first slide and steps back otherwise',
      () {
        final controller = Get.put(OnboardingController());

        controller.previousPage();
        expect(controller.currentPage.value, 0);

        controller.onPageChanged(2);
        controller.previousPage();
        expect(controller.currentPage.value, 1);

        controller.previousPage();
        expect(controller.currentPage.value, 0);
      },
    );

    test('skipOnboarding completes onboarding immediately', () {
      var finished = false;
      final controller = Get.put(
        OnboardingController(onFinished: () => finished = true),
      );

      controller.skipOnboarding();
      expect(finished, isTrue);
    });

    test('onPageChanged ignores out-of-range indices', () {
      final controller = Get.put(OnboardingController());

      controller.onPageChanged(-1);
      expect(controller.currentPage.value, 0);

      controller.onPageChanged(99);
      expect(controller.currentPage.value, 0);
    });
  });
}
