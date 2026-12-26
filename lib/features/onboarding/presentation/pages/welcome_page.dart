// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/uptodo_buttons.dart';
import '../../../../core/widgets/uptodo_logo_mark.dart';
import '../controllers/welcome_controller.dart';

class WelcomePage extends GetView<WelcomeController> {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: IntrinsicHeight(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.pageHorizontal,
                          AppSpacing.xs,
                          AppSpacing.pageHorizontal,
                          AppSpacing.xl,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: IconButton(
                                tooltip: 'Back',
                                onPressed: controller.goBack,
                                icon: const Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  size: 20,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xl),
                            const Center(
                              child: UpTodoLogoMark(size: 56, showGlow: false),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            const Text(
                              'Welcome to UpTodo',
                              textAlign: TextAlign.center,
                              style: AppTypography.screenTitle,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Center(
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 300,
                                ),
                                child: const Text(
                                  'Please login to your account or create a new account to continue',
                                  textAlign: TextAlign.center,
                                  style: AppTypography.body,
                                ),
                              ),
                            ),
                            const Spacer(),
                            const SizedBox(height: AppSpacing.xxl),
                            UpTodoPrimaryButton(
                              label: 'LOGIN',
                              expand: true,
                              onPressed: controller.openLogin,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            UpTodoOutlinedButton(
                              label: 'CREATE ACCOUNT',
                              expand: true,
                              onPressed: controller.openCreateAccount,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
