import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:uptodo/features/onboarding/presentation/controllers/intro_controller.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  group('IntroController', () {
    test('triggers completion callback after displayDuration', () async {
      var completed = false;
      final controller = IntroController(
        displayDuration: const Duration(milliseconds: 20),
        onComplete: () => completed = true,
      );

      Get.put(controller);
      controller.onReady();

      expect(completed, isFalse);
      await Future<void>.delayed(const Duration(milliseconds: 40));
      expect(completed, isTrue);
    });

    test('cancels pending navigation timer when closed early', () async {
      var completed = false;
      final controller = IntroController(
        displayDuration: const Duration(milliseconds: 30),
        onComplete: () => completed = true,
      );

      Get.put(controller);
      controller.onReady();
      Get.delete<IntroController>();

      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(completed, isFalse);
    });
  });
}
