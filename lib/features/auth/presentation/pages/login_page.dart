// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/uptodo_buttons.dart';
import '../controllers/login_controller.dart';
import '../widgets/auth_divider.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/fingerprint_auth_sheet.dart';
import '../widgets/social_auth_buttons.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      title: 'Login',
      subtitle: 'Welcome back. Sign in to continue organizing your day.',
      onBack: controller.goBack,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Obx(
            () => AuthTextField(
              label: 'Username',
              hintText: 'Enter your username',
              prefixIcon: Icons.person_outline_rounded,
              controller: controller.usernameController,
              focusNode: controller.usernameFocus,
              errorText: controller.usernameError.value,
              autofillHints: const [AutofillHints.username],
              onSubmitted: (_) => controller.passwordFocus.requestFocus(),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Obx(
            () => AuthTextField(
              label: 'Password',
              hintText: 'Enter your password',
              prefixIcon: Icons.lock_outline_rounded,
              controller: controller.passwordController,
              focusNode: controller.passwordFocus,
              obscureText: controller.obscurePassword.value,
              textInputAction: TextInputAction.done,
              errorText: controller.passwordError.value,
              autofillHints: const [AutofillHints.password],
              onSubmitted: (_) => controller.submitLogin(),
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
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              Expanded(
                child: Obx(
                  () => UpTodoPrimaryButton(
                    label: 'Login',
                    expand: true,
                    onPressed:
                        controller.isFormValid.value &&
                            !controller.isSubmitting.value
                        ? controller.submitLogin
                        : null,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Tooltip(
                message: 'Fingerprint Login',
                child: Material(
                  color: AppColors.surface,
                  shape: const RoundedRectangleBorder(
                    borderRadius: AppRadius.button,
                    side: BorderSide(
                      color: AppColors.primaryOutline,
                      width: 1.2,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => FingerprintAuthSheet.show(
                      context,
                      controller: controller,
                    ),
                    splashColor: AppColors.primaryGlow,
                    child: const SizedBox(
                      width: 52,
                      height: 52,
                      child: Icon(
                        Icons.fingerprint,
                        size: 26,
                        color: AppColors.primarySoft,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          const AuthDivider(),
          const SizedBox(height: AppSpacing.lg),
          SocialAuthButtons(
            onGooglePressed: () => controller.signInWithProvider('Google'),
            onApplePressed: () => controller.signInWithProvider('Apple'),
          ),
        ],
      ),
      footer: AuthFooterLink(
        prompt: "Don't have an account?",
        actionLabel: 'Register',
        onTap: controller.goToRegister,
      ),
    );
  }
}
