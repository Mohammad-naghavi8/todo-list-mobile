// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../controllers/profile_controller.dart';
import 'profile_dialogs.dart';

class ProfileTabView extends StatelessWidget {
  const ProfileTabView({super.key, required this.controller});

  final ProfileController controller;

  Future<void> _changeName(BuildContext context) async {
    final updated = await ChangeAccountNameDialog.show(
      context,
      initialName: controller.accountName.value,
    );
    if (updated == null) return;
    controller.updateAccountName(updated);
  }

  Future<void> _changePassword(BuildContext context) async {
    final changed = await ChangePasswordDialog.show(
      context,
      onValidate: (oldPass, newPass) =>
          controller.updatePassword(oldPassword: oldPass, newPassword: newPass),
    );
    if (changed != true || !context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: AppColors.surfaceElevated,
          content: Text(
            'Account password updated.',
            style: AppTypography.body.copyWith(
              fontSize: 13,
              color: AppColors.textPure,
            ),
          ),
        ),
      );
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final confirmed = await LogoutConfirmDialog.show(context);
    if (confirmed == true) {
      controller.logout();
    }
  }

  void _showInfo(BuildContext context, String title, String message) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.surfaceElevated,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.card),
        title: Text(title, style: AppTypography.button.copyWith(fontSize: 16)),
        content: Text(
          message,
          style: AppTypography.body.copyWith(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(foregroundColor: AppColors.primarySoft),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageHorizontal,
            AppSpacing.md,
            AppSpacing.pageHorizontal,
            AppSpacing.lg,
          ),
          sliver: SliverList.list(
            children: [
              Text(
                'Profile',
                textAlign: TextAlign.center,
                style: AppTypography.screenTitle.copyWith(fontSize: 20),
              ),
              const SizedBox(height: AppSpacing.lg),
              Center(
                child: Obx(() {
                  final avatar = controller.currentAvatar;
                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      GestureDetector(
                        onTap: () => ChangeAccountImageSheet.show(
                          context,
                          controller: controller,
                        ),
                        child: Container(
                          width: 92,
                          height: 92,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color(avatar.primaryColorValue),
                                Color(avatar.secondaryColorValue),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Color(avatar.primaryColorValue)
                                    .withValues(alpha: 0.35),
                                blurRadius: 20,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              controller.initials,
                              style: AppTypography.screenTitle.copyWith(
                                fontSize: 30,
                                color: AppColors.textPure,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: -2,
                        bottom: -2,
                        child: Material(
                          color: AppColors.surfaceElevated,
                          shape: const CircleBorder(
                            side: BorderSide(
                              color: AppColors.background,
                              width: 2.5,
                            ),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () => ChangeAccountImageSheet.show(
                              context,
                              controller: controller,
                            ),
                            child: const SizedBox(
                              width: 30,
                              height: 30,
                              child: Icon(
                                Icons.camera_alt_outlined,
                                size: 15,
                                color: AppColors.primarySoft,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ),
              const SizedBox(height: AppSpacing.md),
              Obx(
                () => Text(
                  controller.accountName.value,
                  textAlign: TextAlign.center,
                  style: AppTypography.screenTitle.copyWith(fontSize: 21),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Obx(
                () => Row(
                  children: [
                    Expanded(
                      child: _ProfileStatCard(
                        value: '${controller.tasksLeftCount}',
                        label: 'Tasks left',
                        accentColor: AppColors.primarySoft,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _ProfileStatCard(
                        value: '${controller.tasksDoneCount}',
                        label: 'Tasks done',
                        accentColor: AppColors.success,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const _SectionHeader('Settings'),
              const SizedBox(height: AppSpacing.xs),
              _SettingsGroupCard(
                children: [
                  _SettingsRow(
                    icon: Icons.settings_outlined,
                    label: 'App Settings',
                    onTap: () => Get.toNamed<void>(AppRoutes.settings),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              const _SectionHeader('Account'),
              const SizedBox(height: AppSpacing.xs),
              _SettingsGroupCard(
                children: [
                  _SettingsRow(
                    icon: Icons.person_outline_rounded,
                    label: 'Change account name',
                    onTap: () => _changeName(context),
                  ),
                  const _GroupDivider(),
                  _SettingsRow(
                    icon: Icons.key_outlined,
                    label: 'Change account password',
                    onTap: () => _changePassword(context),
                  ),
                  const _GroupDivider(),
                  _SettingsRow(
                    icon: Icons.camera_alt_outlined,
                    label: 'Change account image',
                    onTap: () => ChangeAccountImageSheet.show(
                      context,
                      controller: controller,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              const _SectionHeader('UpTodo'),
              const SizedBox(height: AppSpacing.xs),
              _SettingsGroupCard(
                children: [
                  _SettingsRow(
                    icon: Icons.grid_view_rounded,
                    label: 'About Us',
                    onTap: () => _showInfo(
                      context,
                      'About UpTodo',
                      'UpTodo helps you plan tasks, build daily routines, and stay focused every day.',
                    ),
                  ),
                  const _GroupDivider(),
                  _SettingsRow(
                    icon: Icons.help_outline_rounded,
                    label: 'FAQ',
                    onTap: () => _showInfo(
                      context,
                      'FAQ',
                      'Tap + to add tasks, swipe left on any task to delete, or tap a task to edit details and sub-tasks.',
                    ),
                  ),
                  const _GroupDivider(),
                  _SettingsRow(
                    icon: Icons.bolt_outlined,
                    label: 'Help & Feedback',
                    onTap: () => _showInfo(
                      context,
                      'Help & Feedback',
                      'Share suggestions and bug reports to help us make UpTodo even better.',
                    ),
                  ),
                  const _GroupDivider(),
                  _SettingsRow(
                    icon: Icons.thumb_up_outlined,
                    label: 'Support Us',
                    onTap: () => _showInfo(
                      context,
                      'Support Us',
                      'Thank you for using UpTodo! Share it with friends to support the project.',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Material(
                color: AppColors.error.withValues(alpha: 0.1),
                shape: RoundedRectangleBorder(
                  borderRadius: AppRadius.card,
                  side: BorderSide(
                    color: AppColors.error.withValues(alpha: 0.35),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _confirmLogout(context),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: 15,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.logout_rounded,
                          size: 20,
                          color: AppColors.error,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          'Log out',
                          style: AppTypography.button.copyWith(
                            fontSize: 15,
                            letterSpacing: 0.2,
                            color: AppColors.error,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 92),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileStatCard extends StatelessWidget {
  const _ProfileStatCard({
    required this.value,
    required this.label,
    required this.accentColor,
  });

  final String value;
  final String label;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.card,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: AppTypography.screenTitle.copyWith(
              fontSize: 22,
              color: accentColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppTypography.body.copyWith(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        title,
        style: AppTypography.body.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textMuted,
        ),
      ),
    );
  }
}

class _SettingsGroupCard extends StatelessWidget {
  const _SettingsGroupCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.card,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 14,
        ),
        child: Row(
          children: [
            Icon(icon, size: 21, color: AppColors.textSecondary),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                label,
                style: AppTypography.body.copyWith(
                  fontSize: 15,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: AppColors.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}

class _GroupDivider extends StatelessWidget {
  const _GroupDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(color: AppColors.borderSubtle, height: 1, indent: 48);
  }
}
