// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/app_settings_options.dart';

class SettingsController extends GetxController {
  final Rx<AppAccentOption> selectedAccent = kAppAccentOptions.first.obs;
  final Rx<AppTypographyOption> selectedTypography =
      kAppTypographyOptions[1].obs;
  final Rx<AppLanguageOption> selectedLanguage = kAppLanguageOptions.first.obs;
  final RxBool remindersEnabled = true.obs;
  final RxBool hapticsEnabled = true.obs;
  final RxBool googleCalendarConnected = false.obs;

  void selectAccent(AppAccentOption option) {
    selectedAccent.value = option;
    Get.changeTheme(AppTheme.darkWithAccent(Color(option.colorValue)));
  }

  void selectTypography(AppTypographyOption option) {
    selectedTypography.value = option;
  }

  void selectLanguage(AppLanguageOption option) {
    selectedLanguage.value = option;
  }

  void toggleReminders(bool value) {
    remindersEnabled.value = value;
  }

  void toggleHaptics(bool value) {
    hapticsEnabled.value = value;
  }

  void toggleGoogleCalendarSync() {
    googleCalendarConnected.toggle();
  }

  void goBack() {
    Get.back<void>();
  }
}
