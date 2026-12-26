import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/validators/auth_validator.dart';

class RegisterController extends GetxController {
  RegisterController({this._onRegisterSuccess, this._onSocialRegister});

  final void Function(String username)? _onRegisterSuccess;
  final void Function(String provider)? _onSocialRegister;

  late final TextEditingController usernameController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  late final FocusNode usernameFocus;
  late final FocusNode passwordFocus;
  late final FocusNode confirmPasswordFocus;

  final RxBool obscurePassword = true.obs;
  final RxBool obscureConfirmPassword = true.obs;
  final RxBool isSubmitting = false.obs;
  final RxBool isFormValid = false.obs;
  final RxInt passwordStrength = 0.obs;
  final RxnString usernameError = RxnString();
  final RxnString passwordError = RxnString();
  final RxnString confirmPasswordError = RxnString();

  @override
  void onInit() {
    super.onInit();
    usernameController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    usernameFocus = FocusNode();
    passwordFocus = FocusNode();
    confirmPasswordFocus = FocusNode();
    usernameController.addListener(_syncFormValidity);
    passwordController.addListener(_syncFormValidity);
    confirmPasswordController.addListener(_syncFormValidity);
  }

  void _syncFormValidity() {
    final username = usernameController.text;
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;

    if (usernameError.value != null) {
      usernameError.value = AuthValidator.validateUsername(username);
    }
    if (passwordError.value != null) {
      passwordError.value = AuthValidator.validatePassword(password);
    }
    if (confirmPasswordError.value != null) {
      confirmPasswordError.value = AuthValidator.validateConfirmPassword(
        password,
        confirmPassword,
      );
    }

    passwordStrength.value = _calculatePasswordStrength(password);

    isFormValid.value =
        AuthValidator.validateUsername(username) == null &&
        AuthValidator.validatePassword(password) == null &&
        AuthValidator.validateConfirmPassword(password, confirmPassword) ==
            null;
  }

  int _calculatePasswordStrength(String password) {
    if (password.isEmpty) return 0;
    var score = 1;
    if (password.length >= AuthValidator.minPasswordLength) score = 2;
    final hasDigit = password.contains(RegExp(r'[0-9]'));
    final hasUpper = password.contains(RegExp(r'[A-Z]'));
    if (password.length >= 8 && (hasDigit || hasUpper)) score = 3;
    return score;
  }

  void togglePasswordVisibility() {
    obscurePassword.toggle();
  }

  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.toggle();
  }

  void submitRegister() {
    final username = usernameController.text;
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;

    usernameError.value = AuthValidator.validateUsername(username);
    passwordError.value = AuthValidator.validatePassword(password);
    confirmPasswordError.value = AuthValidator.validateConfirmPassword(
      password,
      confirmPassword,
    );

    if (usernameError.value != null ||
        passwordError.value != null ||
        confirmPasswordError.value != null) {
      return;
    }

    isSubmitting.value = true;
    try {
      if (_onRegisterSuccess != null) {
        _onRegisterSuccess(username.trim());
        return;
      }
      Get.offAllNamed<void>(AppRoutes.home);
    } finally {
      isSubmitting.value = false;
    }
  }

  void registerWithProvider(String provider) {
    if (_onSocialRegister != null) {
      _onSocialRegister(provider);
      return;
    }
    _showNotice(
      title: 'Register with $provider',
      message: '$provider registration will be connected with backend setup.',
    );
  }

  void goToLogin() {
    Get.offNamed<void>(AppRoutes.login);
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
    confirmPasswordController
      ..removeListener(_syncFormValidity)
      ..dispose();
    usernameFocus.dispose();
    passwordFocus.dispose();
    confirmPasswordFocus.dispose();
    super.onClose();
  }
}
