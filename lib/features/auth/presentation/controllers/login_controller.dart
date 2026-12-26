import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/validators/auth_validator.dart';

enum FingerprintStatus { idle, failed, verified }

class LoginController extends GetxController {
  LoginController({this._onLoginSuccess, this._onSocialLogin});

  final void Function(String username)? _onLoginSuccess;
  final void Function(String provider)? _onSocialLogin;

  late final TextEditingController usernameController;
  late final TextEditingController passwordController;
  late final FocusNode usernameFocus;
  late final FocusNode passwordFocus;

  final RxBool obscurePassword = true.obs;
  final RxBool isSubmitting = false.obs;
  final RxBool isFormValid = false.obs;
  final RxnString usernameError = RxnString();
  final RxnString passwordError = RxnString();
  final Rx<FingerprintStatus> fingerprintStatus = FingerprintStatus.idle.obs;

  @override
  void onInit() {
    super.onInit();
    usernameController = TextEditingController();
    passwordController = TextEditingController();
    usernameFocus = FocusNode();
    passwordFocus = FocusNode();
    usernameController.addListener(_syncFormValidity);
    passwordController.addListener(_syncFormValidity);
  }

  void _syncFormValidity() {
    final username = usernameController.text;
    final password = passwordController.text;
    if (usernameError.value != null) {
      usernameError.value = AuthValidator.validateUsername(username);
    }
    if (passwordError.value != null) {
      passwordError.value = AuthValidator.validatePassword(password);
    }
    isFormValid.value =
        AuthValidator.validateUsername(username) == null &&
        AuthValidator.validatePassword(password) == null;
  }

  void togglePasswordVisibility() {
    obscurePassword.toggle();
  }

  void submitLogin() {
    final username = usernameController.text;
    final password = passwordController.text;

    usernameError.value = AuthValidator.validateUsername(username);
    passwordError.value = AuthValidator.validatePassword(password);

    if (usernameError.value != null || passwordError.value != null) {
      return;
    }

    isSubmitting.value = true;
    try {
      if (_onLoginSuccess != null) {
        _onLoginSuccess(username.trim());
        return;
      }
      Get.offAllNamed<void>(AppRoutes.home);
    } finally {
      isSubmitting.value = false;
    }
  }

  void signInWithProvider(String provider) {
    if (_onSocialLogin != null) {
      _onSocialLogin(provider);
      return;
    }
    _showNotice(
      title: 'Login with $provider',
      message: '$provider authentication will be connected with backend setup.',
    );
  }

  void resetFingerprintState() {
    fingerprintStatus.value = FingerprintStatus.idle;
  }

  void attemptFingerprintScan({bool matched = false}) {
    if (!matched) {
      fingerprintStatus.value = FingerprintStatus.failed;
      return;
    }
    fingerprintStatus.value = FingerprintStatus.verified;
  }

  void goToRegister() {
    Get.offNamed<void>(AppRoutes.register);
  }

  void goBack() {
    Get.back<void>();
  }

  void _showNotice({required String title, required String message}) {
    if (Get.isSnackbarOpen) return;
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.surfaceElevated,
      colorText: AppColors.textPure,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void onClose() {
    usernameController
      ..removeListener(_syncFormValidity)
      ..dispose();
    passwordController
      ..removeListener(_syncFormValidity)
      ..dispose();
    usernameFocus.dispose();
    passwordFocus.dispose();
    super.onClose();
  }
}
