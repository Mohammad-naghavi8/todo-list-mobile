import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:uptodo/features/focus/domain/entities/focus_stats.dart';
import 'package:uptodo/features/focus/presentation/controllers/focus_controller.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  group('FocusController', () {
    test(
      'manages presets, countdown ticks, start/stop, period, and app mute',
      () {
        final controller = Get.put(FocusController());

        expect(controller.formattedTimer, '25:00');
        expect(controller.isFocusing.value, isFalse);

        controller.selectPreset(15);
        expect(controller.formattedTimer, '15:00');

        controller.startFocusing();
        expect(controller.isFocusing.value, isTrue);

        controller.tick();
        expect(controller.formattedTimer, '14:59');
        expect(controller.progress, greaterThan(0));

        controller.stopFocusing();
        expect(controller.isFocusing.value, isFalse);
        expect(controller.formattedTimer, '15:00');

        controller.setPeriod(FocusPeriod.lastWeek);
        expect(controller.selectedPeriod.value, FocusPeriod.lastWeek);

        final initialMute = controller.appUsage.first.isMutedDuringFocus;
        controller.toggleAppMute(controller.appUsage.first.id);
        expect(controller.appUsage.first.isMutedDuringFocus, !initialMute);
      },
    );
  });
}
