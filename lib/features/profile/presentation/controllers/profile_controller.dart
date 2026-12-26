import 'package:get/get.dart';

import '../../../../app/router/app_routes.dart';
import '../../../auth/domain/validators/auth_validator.dart';
import '../../../tasks/presentation/controllers/home_controller.dart';

class ProfileAvatarPreset {
  const ProfileAvatarPreset({
    required this.id,
    required this.label,
    required this.primaryColorValue,
    required this.secondaryColorValue,
  });

  final String id;
  final String label;
  final int primaryColorValue;
  final int secondaryColorValue;
}

const List<ProfileAvatarPreset> kProfileAvatarPresets = [
  ProfileAvatarPreset(
    id: 'violet',
    label: 'Violet',
    primaryColorValue: 0xFF8875FF,
    secondaryColorValue: 0xFF3E46B8,
  ),
  ProfileAvatarPreset(
    id: 'coral',
    label: 'Coral',
    primaryColorValue: 0xFFFF8080,
    secondaryColorValue: 0xFFCC4173,
  ),
  ProfileAvatarPreset(
    id: 'teal',
    label: 'Teal',
    primaryColorValue: 0xFF41CCA7,
    secondaryColorValue: 0xFF0F766E,
  ),
  ProfileAvatarPreset(
    id: 'sky',
    label: 'Sky',
    primaryColorValue: 0xFF38BDF8,
    secondaryColorValue: 0xFF2563EB,
  ),
  ProfileAvatarPreset(
    id: 'amber',
    label: 'Amber',
    primaryColorValue: 0xFFFBBF24,
    secondaryColorValue: 0xFFCC8441,
  ),
];

class ProfileController extends GetxController {
  ProfileController({this._homeController, this._onLogout});

  final HomeController? _homeController;
  final void Function()? _onLogout;

  final RxString accountName = 'Martha Hays'.obs;
  final RxInt selectedAvatarIndex = 0.obs;
  final RxBool notificationsEnabled = true.obs;
  final RxBool hapticsEnabled = true.obs;

  HomeController? get _home {
    if (_homeController != null) return _homeController;
    return Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : null;
  }

  ProfileAvatarPreset get currentAvatar =>
      kProfileAvatarPresets[selectedAvatarIndex.value.clamp(
        0,
        kProfileAvatarPresets.length - 1,
      )];

  String get initials {
    final parts = accountName.value
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'U';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  int get tasksLeftCount {
    final home = _home;
    if (home == null) return 0;
    return home.tasks.where((t) => !t.isCompleted).length;
  }

  int get tasksDoneCount {
    final home = _home;
    if (home == null) return 0;
    return home.tasks.where((t) => t.isCompleted).length;
  }

  String? updateAccountName(String newName) {
    final clean = newName.trim();
    if (clean.length < 2) {
      return 'Name must be at least 2 characters';
    }
    accountName.value = clean;
    return null;
  }

  String? updatePassword({
    required String oldPassword,
    required String newPassword,
  }) {
    if (oldPassword.isEmpty) {
      return 'Current password is required';
    }
    final newError = AuthValidator.validatePassword(newPassword);
    if (newError != null) return newError;
    if (oldPassword == newPassword) {
      return 'New password must be different from old password';
    }
    return null;
  }

  void selectAvatar(int index) {
    if (index < 0 || index >= kProfileAvatarPresets.length) return;
    selectedAvatarIndex.value = index;
  }

  void toggleNotifications(bool value) {
    notificationsEnabled.value = value;
  }

  void toggleHaptics(bool value) {
    hapticsEnabled.value = value;
  }

  void logout() {
    if (_onLogout != null) {
      _onLogout();
      return;
    }
    Get.offAllNamed<void>(AppRoutes.welcome);
  }
}
