// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/uptodo_buttons.dart';
import '../../domain/entities/app_settings_options.dart';
import '../controllers/settings_controller.dart';

class SettingsPage extends GetView<SettingsController> {
  const SettingsPage({super.key});

  void _openColorSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surfaceElevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (_) => _AccentColorSheet(controller: controller),
    );
  }

  void _openTypographySheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surfaceElevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (_) => _TypographySheet(controller: controller),
    );
  }

  void _openLanguageSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surfaceElevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (_) => _LanguageSheet(controller: controller),
    );
  }

  void _openGoogleCalendarSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surfaceElevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (_) => _GoogleCalendarImportSheet(controller: controller),
    );
  }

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
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.pageHorizontal,
                    AppSpacing.xs,
                    AppSpacing.pageHorizontal,
                    AppSpacing.xl,
                  ),
                  sliver: SliverList.list(
                    children: [
                      Row(
                        children: [
                          IconButton(
                            tooltip: 'Back',
                            onPressed: controller.goBack,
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
                          Expanded(
                            child: Text(
                              'Settings',
                              textAlign: TextAlign.center,
                              style: AppTypography.screenTitle.copyWith(
                                fontSize: 20,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.minTapTarget),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      const _SettingsSectionLabel('Appearance'),
                      const SizedBox(height: AppSpacing.xs),
                      _SettingsCard(
                        children: [
                          Obx(() {
                            final accent = controller.selectedAccent.value;
                            return _SettingsTile(
                              icon: Icons.brush_outlined,
                              label: 'Change app color',
                              subtitle: accent.name,
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 16,
                                    height: 16,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Color(accent.colorValue),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  const Icon(
                                    Icons.chevron_right_rounded,
                                    size: 20,
                                    color: AppColors.textMuted,
                                  ),
                                ],
                              ),
                              onTap: () => _openColorSheet(context),
                            );
                          }),
                          const _SettingsDivider(),
                          Obx(() {
                            final typo = controller.selectedTypography.value;
                            return _SettingsTile(
                              icon: Icons.text_fields_rounded,
                              label: 'Change app typography',
                              subtitle: typo.label,
                              trailing: const Icon(
                                Icons.chevron_right_rounded,
                                size: 20,
                                color: AppColors.textMuted,
                              ),
                              onTap: () => _openTypographySheet(context),
                            );
                          }),
                          const _SettingsDivider(),
                          Obx(() {
                            final lang = controller.selectedLanguage.value;
                            return _SettingsTile(
                              icon: Icons.translate_rounded,
                              label: 'Change app language',
                              subtitle: lang.nativeName,
                              trailing: const Icon(
                                Icons.chevron_right_rounded,
                                size: 20,
                                color: AppColors.textMuted,
                              ),
                              onTap: () => _openLanguageSheet(context),
                            );
                          }),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      const _SettingsSectionLabel('Preferences'),
                      const SizedBox(height: AppSpacing.xs),
                      _SettingsCard(
                        children: [
                          Obx(() {
                            final accentColor = Color(
                              controller.selectedAccent.value.colorValue,
                            );
                            return SwitchListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.md,
                                vertical: 2,
                              ),
                              activeThumbColor: accentColor,
                              secondary: const Icon(
                                Icons.notifications_none_rounded,
                                size: 21,
                                color: AppColors.textSecondary,
                              ),
                              title: Text(
                                'Task Reminders',
                                style: AppTypography.body.copyWith(
                                  fontSize: 15,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              value: controller.remindersEnabled.value,
                              onChanged: controller.toggleReminders,
                            );
                          }),
                          const _SettingsDivider(),
                          Obx(() {
                            final accentColor = Color(
                              controller.selectedAccent.value.colorValue,
                            );
                            return SwitchListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.md,
                                vertical: 2,
                              ),
                              activeThumbColor: accentColor,
                              secondary: const Icon(
                                Icons.vibration_rounded,
                                size: 21,
                                color: AppColors.textSecondary,
                              ),
                              title: Text(
                                'Haptic Feedback',
                                style: AppTypography.body.copyWith(
                                  fontSize: 15,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              value: controller.hapticsEnabled.value,
                              onChanged: controller.toggleHaptics,
                            );
                          }),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      const _SettingsSectionLabel('Import'),
                      const SizedBox(height: AppSpacing.xs),
                      _SettingsCard(
                        children: [
                          Obx(() {
                            final connected =
                                controller.googleCalendarConnected.value;
                            return _SettingsTile(
                              icon: Icons.download_outlined,
                              label: 'Import from Google Calendar',
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (connected)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.success.withValues(
                                          alpha: 0.16,
                                        ),
                                        borderRadius: AppRadius.pillRadius,
                                      ),
                                      child: Text(
                                        'Connected',
                                        style: AppTypography.body.copyWith(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.success,
                                        ),
                                      ),
                                    ),
                                  const SizedBox(width: 4),
                                  const Icon(
                                    Icons.chevron_right_rounded,
                                    size: 20,
                                    color: AppColors.textMuted,
                                  ),
                                ],
                              ),
                              onTap: () => _openGoogleCalendarSheet(context),
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingsSectionLabel extends StatelessWidget {
  const _SettingsSectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        text,
        style: AppTypography.body.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textMuted,
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: AppRadius.card,
        side: BorderSide(color: AppColors.borderSubtle),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(children: children),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.label,
    required this.trailing,
    required this.onTap,
    this.subtitle,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final Widget trailing;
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.body.copyWith(
                      fontSize: 15,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.body.copyWith(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            trailing,
          ],
        ),
      ),
    );
  }
}

class _SettingsDivider extends StatelessWidget {
  const _SettingsDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(color: AppColors.borderSubtle, height: 1, indent: 48);
  }
}

class _AccentColorSheet extends StatelessWidget {
  const _AccentColorSheet({required this.controller});

  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    return _SettingsModalContainer(
      title: 'Change app color',
      child: Obx(() {
        final activeId = controller.selectedAccent.value.id;
        return Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: kAppAccentOptions.map((option) {
            final isSelected = option.id == activeId;
            final color = Color(option.colorValue);
            return InkWell(
              borderRadius: AppRadius.button,
              onTap: () {
                controller.selectAccent(option);
                Navigator.of(context).pop();
              },
              child: Container(
                width: 100,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? color.withValues(alpha: 0.2)
                      : AppColors.surface,
                  borderRadius: AppRadius.button,
                  border: Border.all(
                    color: isSelected ? color : AppColors.borderSubtle,
                    width: isSelected ? 1.6 : 1,
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: color,
                      ),
                      child: isSelected
                          ? const Icon(
                              Icons.check_rounded,
                              size: 18,
                              color: AppColors.textPure,
                            )
                          : null,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      option.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.body.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      }),
    );
  }
}

class _TypographySheet extends StatelessWidget {
  const _TypographySheet({required this.controller});

  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    return _SettingsModalContainer(
      title: 'Change app typography',
      child: Obx(() {
        final activeId = controller.selectedTypography.value.id;
        return Column(
          children: kAppTypographyOptions.map((option) {
            final isSelected = option.id == activeId;
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 4),
              title: Text(
                option.label,
                style: AppTypography.button.copyWith(
                  fontSize: 15 * option.scaleFactor,
                  letterSpacing: 0,
                ),
              ),
              subtitle: Text(
                option.description,
                style: AppTypography.body.copyWith(
                  fontSize: 12,
                  color: AppColors.textMuted,
                ),
              ),
              trailing: isSelected
                  ? const Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.primary,
                    )
                  : const Icon(
                      Icons.radio_button_unchecked_rounded,
                      color: AppColors.textMuted,
                    ),
              onTap: () {
                controller.selectTypography(option);
                Navigator.of(context).pop();
              },
            );
          }).toList(),
        );
      }),
    );
  }
}

class _LanguageSheet extends StatelessWidget {
  const _LanguageSheet({required this.controller});

  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    return _SettingsModalContainer(
      title: 'Change app language',
      child: Obx(() {
        final activeCode = controller.selectedLanguage.value.code;
        return Column(
          children: kAppLanguageOptions.map((option) {
            final isSelected = option.code == activeCode;
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 4),
              title: Text(
                option.nativeName,
                style: AppTypography.body.copyWith(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: AppColors.textPrimary,
                ),
              ),
              subtitle: Text(
                option.name,
                style: AppTypography.body.copyWith(
                  fontSize: 12,
                  color: AppColors.textMuted,
                ),
              ),
              trailing: isSelected
                  ? const Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.primary,
                    )
                  : null,
              onTap: () {
                controller.selectLanguage(option);
                Navigator.of(context).pop();
              },
            );
          }).toList(),
        );
      }),
    );
  }
}

class _GoogleCalendarImportSheet extends StatelessWidget {
  const _GoogleCalendarImportSheet({required this.controller});

  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    return _SettingsModalContainer(
      title: 'Google Calendar Import',
      child: Obx(() {
        final connected = controller.googleCalendarConnected.value;
        return Column(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryGlow,
              ),
              child: const Icon(
                Icons.event_repeat_rounded,
                size: 28,
                color: AppColors.primarySoft,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              connected
                  ? 'Your Google Calendar sync is active. Upcoming events appear in your schedule.'
                  : 'Connect your Google Calendar to import upcoming events directly into UpTodo.',
              textAlign: TextAlign.center,
              style: AppTypography.body.copyWith(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            UpTodoPrimaryButton(
              label: connected ? 'Disconnect Calendar' : 'Connect & Import',
              expand: true,
              onPressed: () {
                controller.toggleGoogleCalendarSync();
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      }),
    );
  }
}

class _SettingsModalContainer extends StatelessWidget {
  const _SettingsModalContainer({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.pageHorizontal,
          AppSpacing.sm,
          AppSpacing.pageHorizontal,
          AppSpacing.lg,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: Column(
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
                const SizedBox(height: AppSpacing.md),
                Text(
                  title,
                  style: AppTypography.screenTitle.copyWith(fontSize: 18),
                ),
                const Divider(color: AppColors.borderSubtle, height: 24),
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
