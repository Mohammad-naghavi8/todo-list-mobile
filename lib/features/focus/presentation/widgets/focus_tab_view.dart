// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/uptodo_buttons.dart';
import '../../domain/entities/focus_stats.dart';
import '../controllers/focus_controller.dart';
import 'focus_overview_chart.dart';
import 'focus_timer_ring.dart';

class FocusTabView extends StatelessWidget {
  const FocusTabView({super.key, required this.controller});

  final FocusController controller;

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
            AppSpacing.md,
          ),
          sliver: SliverToBoxAdapter(
            child: Text(
              'Focus Mode',
              textAlign: TextAlign.center,
              style: AppTypography.screenTitle.copyWith(fontSize: 20),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageHorizontal,
          ),
          sliver: SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: AppRadius.card,
                border: Border.all(color: AppColors.borderSubtle),
              ),
              child: Column(
                children: [
                  Obx(
                    () => FocusTimerRing(
                      progress: controller.progress,
                      timeText: controller.formattedTimer,
                      isFocusing: controller.isFocusing.value,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Obx(() {
                    final selected = controller.selectedPresetMinutes.value;
                    final locked = controller.isFocusing.value;
                    return Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      alignment: WrapAlignment.center,
                      children: kFocusPresetMinutes.map((minutes) {
                        final isSelected = minutes == selected;
                        return ChoiceChip(
                          label: Text('${minutes}m'),
                          selected: isSelected,
                          onSelected: locked
                              ? null
                              : (_) => controller.selectPreset(minutes),
                          selectedColor: AppColors.primary,
                          backgroundColor: AppColors.surfaceElevated,
                          side: BorderSide(
                            color: isSelected
                                ? AppColors.primary
                                : AppColors.borderSubtle,
                          ),
                          labelStyle: AppTypography.body.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isSelected
                                ? AppColors.textPure
                                : AppColors.textSecondary,
                          ),
                          showCheckmark: false,
                        );
                      }).toList(),
                    );
                  }),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'While your focus mode is on, all of your notifications will be off',
                    textAlign: TextAlign.center,
                    style: AppTypography.body.copyWith(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Obx(() {
                    final active = controller.isFocusing.value;
                    return UpTodoPrimaryButton(
                      label: active ? 'Stop Focusing' : 'Start Focusing',
                      expand: true,
                      onPressed: controller.toggleFocus,
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.lg)),
        SliverPadding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageHorizontal,
          ),
          sliver: SliverToBoxAdapter(
            child: FocusOverviewChart(controller: controller),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageHorizontal,
            AppSpacing.lg,
            AppSpacing.pageHorizontal,
            AppSpacing.sm,
          ),
          sliver: SliverToBoxAdapter(
            child: Text(
              'Applications',
              style: AppTypography.screenTitle.copyWith(fontSize: 18),
            ),
          ),
        ),
        Obx(() {
          final apps = controller.appUsage;
          return SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pageHorizontal,
            ),
            sliver: SliverList.separated(
              itemCount: apps.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final app = apps[index];
                return _AppUsageCard(
                  entry: app,
                  onToggleMute: () => controller.toggleAppMute(app.id),
                );
              },
            ),
          );
        }),
        const SliverToBoxAdapter(child: SizedBox(height: 108)),
      ],
    );
  }
}

class _AppUsageCard extends StatelessWidget {
  const _AppUsageCard({required this.entry, required this.onToggleMute});

  final AppUsageEntry entry;
  final VoidCallback onToggleMute;

  IconData _appIcon(String id) {
    return switch (id) {
      'instagram' => Icons.camera_alt_outlined,
      'twitter' => Icons.alternate_email_rounded,
      'facebook' => Icons.public_rounded,
      'telegram' => Icons.send_rounded,
      'gmail' => Icons.mail_outline_rounded,
      _ => Icons.apps_rounded,
    };
  }

  @override
  Widget build(BuildContext context) {
    final tint = Color(entry.brandColorValue);
    final fraction = (entry.minutesToday / 240).clamp(0.1, 1.0);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.card,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: tint.withValues(alpha: 0.18),
              borderRadius: AppRadius.button,
            ),
            child: Icon(_appIcon(entry.id), color: tint, size: 22),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.name,
                  style: AppTypography.button.copyWith(
                    fontSize: 14,
                    letterSpacing: 0,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'You spent ${entry.formattedUsage} on ${entry.name} today',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.body.copyWith(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: AppRadius.pillRadius,
                  child: LinearProgressIndicator(
                    value: fraction,
                    minHeight: 4,
                    backgroundColor: AppColors.surfaceElevated,
                    valueColor: AlwaysStoppedAnimation<Color>(tint),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          IconButton(
            tooltip: entry.isMutedDuringFocus
                ? 'Muted during focus'
                : 'Allowed during focus',
            onPressed: onToggleMute,
            icon: Icon(
              entry.isMutedDuringFocus
                  ? Icons.notifications_off_outlined
                  : Icons.notifications_active_outlined,
              size: 20,
              color: entry.isMutedDuringFocus
                  ? AppColors.primarySoft
                  : AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
