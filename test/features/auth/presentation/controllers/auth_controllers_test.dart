import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:uptodo/features/auth/presentation/controllers/login_controller.dart';
import 'package:uptodo/features/auth/presentation/controllers/register_controller.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  group('LoginController', () {
    test('tracks form validity and submits trimmed username', () {
      String? signedInUser;
      final controller = Get.put(
        LoginController(onLoginSuccess: (u) => signedInUser = u),
      );

      expect(controller.isFormValid.value, isFalse);

      controller.usernameController.text = '  Mahsa  ';
      expect(controller.isFormValid.value, isFalse);

      controller.passwordController.text = 'secret123';
      expect(controller.isFormValid.value, isTrue);

      controller.submitLogin();
      expect(signedInUser, 'Mahsa');
    });

    test('toggles password visibility and updates fingerprint status', () {
      final controller = Get.put(LoginController());

      expect(controller.obscurePassword.value, isTrue);
      controller.togglePasswordVisibility();
      expect(controller.obscurePassword.value, isFalse);

      expect(controller.fingerprintStatus.value, FingerprintStatus.idle);
      controller.attemptFingerprintScan(matched: false);
      expect(controller.fingerprintStatus.value, FingerprintStatus.failed);

      controller.resetFingerprintState();
      expect(controller.fingerprintStatus.value, FingerprintStatus.idle);
    });
  });

  group('RegisterController', () {
    test(
      'enables submission only when username and matching passwords are valid',
      () {
        String? registeredUser;
        final controller = Get.put(
          RegisterController(onRegisterSuccess: (u) => registeredUser = u),
        );

        controller.usernameController.text = 'Mahsa';
        controller.passwordController.text = 'secret123';
        controller.confirmPasswordController.text = 'mismatch';
        expect(controller.isFormValid.value, isFalse);

        controller.confirmPasswordController.text = 'secret123';
        expect(controller.isFormValid.value, isTrue);

        controller.submitRegister();
        expect(registeredUser, 'Mahsa');
      },
    );
  });
}
