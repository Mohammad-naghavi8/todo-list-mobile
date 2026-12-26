// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/uptodo_logo_mark.dart';

class AuthScaffold extends StatelessWidget {
  const AuthScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onBack,
    required this.body,
    required this.footer,
    this.trailingAction,
  });

  final String title;
  final String subtitle;
  final VoidCallback onBack;
  final Widget body;
  final Widget footer;
  final Widget? trailingAction;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          const Positioned(
            top: -120,
            right: -80,
            child: RepaintBoundary(
              child: IgnorePointer(
                child: SizedBox(
                  width: 280,
                  height: 280,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [AppColors.primaryGlow, Colors.transparent],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSpacing.maxContentWidth,
                ),
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.pageHorizontal,
                        AppSpacing.sm,
                        AppSpacing.pageHorizontal,
                        AppSpacing.lg,
                      ),
                      sliver: SliverFillRemaining(
                        hasScrollBody: false,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  tooltip: 'Back',
                                  onPressed: onBack,
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(
                                    minWidth: AppSpacing.minTapTarget,
                                    minHeight: AppSpacing.minTapTarget,
                                  ),
                                  alignment: AlignmentDirectional.centerStart,
                                  icon: const Icon(
                                    Icons.arrow_back_ios_new_rounded,
                                    size: 20,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                ?trailingAction,
                              ],
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            const Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: UpTodoLogoMark(size: 42, showGlow: false),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Text(title, style: AppTypography.screenTitle),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              subtitle,
                              style: AppTypography.body.copyWith(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xl),
                            body,
                            const Spacer(),
                            const SizedBox(height: AppSpacing.lg),
                            footer,
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AuthFooterLink extends StatelessWidget {
  const AuthFooterLink({
    super.key,
    required this.prompt,
    required this.actionLabel,
    required this.onTap,
  });

  final String prompt;
  final String actionLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            prompt,
            style: AppTypography.body.copyWith(
              fontSize: 13,
              color: AppColors.textMuted,
            ),
          ),
        ),
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primarySoft,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
            minimumSize: const Size(0, AppSpacing.minTapTarget),
            textStyle: AppTypography.body.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.primarySoft,
            ),
          ),
          child: Text(actionLabel),
        ),
      ],
    );
  }
}
