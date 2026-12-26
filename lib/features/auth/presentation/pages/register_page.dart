// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/uptodo_buttons.dart';
import '../controllers/register_controller.dart';
import '../widgets/auth_divider.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/social_auth_buttons.dart';

class RegisterPage extends GetView<RegisterController> {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Register',
      subtitle: 'Create your UpTodo account and build better daily habits.',
      onBack: controller.goBack,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Obx(
            () => AuthTextField(
              label: 'Username',
              hintText: 'Choose a username',
              prefixIcon: Icons.person_outline_rounded,
              controller: controller.usernameController,
              focusNode: controller.usernameFocus,
              errorText: controller.usernameError.value,
              autofillHints: const [AutofillHints.newUsername],
              onSubmitted: (_) => controller.passwordFocus.requestFocus(),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Obx(
            () => AuthTextField(
              label: 'Password',
              hintText: 'Create a password',
              prefixIcon: Icons.lock_outline_rounded,
              controller: controller.passwordController,
              focusNode: controller.passwordFocus,
              obscureText: controller.obscurePassword.value,
              errorText: controller.passwordError.value,
              autofillHints: const [AutofillHints.newPassword],
              onSubmitted: (_) =>
                  controller.confirmPasswordFocus.requestFocus(),
              suffixIcon: IconButton(
                tooltip: controller.obscurePassword.value
                    ? 'Show password'
                    : 'Hide password',
                onPressed: controller.togglePasswordVisibility,
                icon: Icon(
                  controller.obscurePassword.value
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: AppColors.textMuted,
                  size: 20,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Obx(
            () => _PasswordStrengthBar(
              strength: controller.passwordStrength.value,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Obx(
            () => AuthTextField(
              label: 'Confirm Password',
              hintText: 'Re-enter your password',
              prefixIcon: Icons.verified_user_outlined,
              controller: controller.confirmPasswordController,
              focusNode: controller.confirmPasswordFocus,
              obscureText: controller.obscureConfirmPassword.value,
              textInputAction: TextInputAction.done,
              errorText: controller.confirmPasswordError.value,
              autofillHints: const [AutofillHints.newPassword],
              onSubmitted: (_) => controller.submitRegister(),
              suffixIcon: IconButton(
                tooltip: controller.obscureConfirmPassword.value
                    ? 'Show confirm password'
                    : 'Hide confirm password',
                onPressed: controller.toggleConfirmPasswordVisibility,
                icon: Icon(
                  controller.obscureConfirmPassword.value
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: AppColors.textMuted,
                  size: 20,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Obx(
            () => UpTodoPrimaryButton(
              label: 'Register',
              expand: true,
              onPressed:
                  controller.isFormValid.value && !controller.isSubmitting.value
                  ? controller.submitRegister
                  : null,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          const AuthDivider(),
          const SizedBox(height: AppSpacing.lg),
          SocialAuthButtons(
            onGooglePressed: () => controller.registerWithProvider('Google'),
            onApplePressed: () => controller.registerWithProvider('Apple'),
          ),
        ],
      ),
      footer: AuthFooterLink(
        prompt: 'Already have an account?',
        actionLabel: 'Login',
        onTap: controller.goToLogin,
      ),
    );
  }
}

class _PasswordStrengthBar extends StatelessWidget {
  const _PasswordStrengthBar({required this.strength});

  final int strength;

  @override
  Widget build(BuildContext context) {
    if (strength == 0) {
      return const SizedBox.shrink();
    }

    final activeColor = switch (strength) {
      1 => AppColors.error,
      2 => AppColors.warning,
      _ => AppColors.success,
    };

    return Row(
      children: List<Widget>.generate(3, (index) {
        final isActive = index < strength;
        return Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            height: 3,
            margin: EdgeInsets.only(right: index < 2 ? AppSpacing.xs : 0),
            decoration: BoxDecoration(
              color: isActive ? activeColor : AppColors.borderSubtle,
              borderRadius: AppRadius.pillRadius,
            ),
          ),
        );
      }),
    );
  }
}
