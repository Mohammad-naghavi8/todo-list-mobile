import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:uptodo/features/settings/domain/entities/app_settings_options.dart';
import 'package:uptodo/features/settings/presentation/controllers/settings_controller.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  group('SettingsController', () {
    test('updates accent color, typography, language, preferences, and calendar sync', () {
      final controller = Get.put(SettingsController());

      expect(controller.selectedAccent.value.id, 'violet');
      expect(controller.selectedTypography.value.id, 'default');
      expect(controller.selectedLanguage.value.code, 'en');
      expect(controller.googleCalendarConnected.value, isFalse);

      controller.selectAccent(kAppAccentOptions[2]);
      expect(controller.selectedAccent.value.id, 'emerald');

      controller.selectTypography(kAppTypographyOptions[2]);
      expect(controller.selectedTypography.value.id, 'comfortable');

      controller.selectLanguage(kAppLanguageOptions[1]);
      expect(controller.selectedLanguage.value.code, 'fa');

      controller.toggleReminders(false);
      expect(controller.remindersEnabled.value, isFalse);

      controller.toggleGoogleCalendarSync();
      expect(controller.googleCalendarConnected.value, isTrue);
    });
  });
}
