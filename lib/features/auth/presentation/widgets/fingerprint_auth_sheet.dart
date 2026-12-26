// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/uptodo_buttons.dart';
import '../controllers/login_controller.dart';

class FingerprintAuthSheet extends StatelessWidget {
  const FingerprintAuthSheet({super.key, required this.controller});

  final LoginController controller;

  static Future<void> show(
    BuildContext context, {
    required LoginController controller,
  }) {
    controller.resetFingerprintState();
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surfaceElevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (_) => FingerprintAuthSheet(controller: controller),
    );
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final duration = reduceMotion
        ? Duration.zero
        : const Duration(milliseconds: 220);

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageHorizontal,
                AppSpacing.sm,
                AppSpacing.pageHorizontal,
                AppSpacing.lg,
              ),
              child: Obx(() {
                final status = controller.fingerprintStatus.value;
                final isFailed = status == FingerprintStatus.failed;
                final iconColor = isFailed
                    ? AppColors.error
                    : AppColors.primarySoft;
                final ringColor = isFailed
                    ? AppColors.errorGlow
                    : AppColors.primaryGlow;
                final title = isFailed
                    ? 'Fingerprint not recognized'
                    : 'Biometric sign-in';
                final message = isFailed
                    ? 'Your fingerprint did not match. Please try again.'
                    : 'Please hold your finger at the fingerprint scanner to verify your identity';

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 38,
                      height: 4,
                      decoration: const BoxDecoration(
                        color: AppColors.borderSubtle,
                        borderRadius: AppRadius.pillRadius,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AnimatedContainer(
                      duration: duration,
                      curve: Curves.easeOutCubic,
                      width: 96,
                      height: 96,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ringColor,
                        border: Border.all(
                          color: iconColor.withValues(alpha: 0.45),
                          width: 1.4,
                        ),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        shape: const CircleBorder(),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () => controller.attemptFingerprintScan(),
                          child: Icon(
                            Icons.fingerprint,
                            size: 54,
                            color: iconColor,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: AppTypography.screenTitle.copyWith(
                        fontSize: 20,
                        color: isFailed ? AppColors.error : AppColors.textPure,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 290),
                      child: Text(
                        message,
                        textAlign: TextAlign.center,
                        style: AppTypography.body.copyWith(
                          fontSize: 14,
                          color: isFailed
                              ? AppColors.error.withValues(alpha: 0.9)
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: TextButton(
                              onPressed: () => Navigator.of(context).pop(),
                              style: TextButton.styleFrom(
                                backgroundColor: AppColors.surface,
                                foregroundColor: AppColors.textPrimary,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: AppRadius.button,
                                  side: BorderSide(
                                    color: AppColors.borderSubtle,
                                  ),
                                ),
                              ),
                              child: const Text('Cancel'),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: UpTodoPrimaryButton(
                            label: 'Use Password',
                            onPressed: () {
                              Navigator.of(context).pop();
                              controller.passwordFocus.requestFocus();
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
