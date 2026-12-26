// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/focus_stats.dart';
import '../controllers/focus_controller.dart';

class FocusOverviewChart extends StatelessWidget {
  const FocusOverviewChart({super.key, required this.controller});

  static const double _maxMinutes = 360;
  static const double _maxBarHeight = 128;

  final FocusController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.card,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Obx(() {
        final period = controller.selectedPeriod.value;
        final entries = controller.dailyEntries;
        final selectedIndex = controller.selectedBarIndex.value;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Overview',
                        style: AppTypography.screenTitle.copyWith(fontSize: 18),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        controller.formattedWeeklyTotal,
                        style: AppTypography.body.copyWith(
                          fontSize: 12,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<FocusPeriod>(
                  color: AppColors.surfaceElevated,
                  initialValue: period,
                  onSelected: controller.setPeriod,
                  itemBuilder: (_) => const [
                    PopupMenuItem(
                      value: FocusPeriod.thisWeek,
                      child: Text('This Week'),
                    ),
                    PopupMenuItem(
                      value: FocusPeriod.lastWeek,
                      child: Text('Last Week'),
                    ),
                  ],
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceElevated,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(AppRadius.sm),
                      ),
                      border: Border.all(color: AppColors.borderSubtle),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          period == FocusPeriod.thisWeek
                              ? 'This Week'
                              : 'Last Week',
                          style: AppTypography.body.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 16,
                          color: AppColors.textSecondary,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              height: _maxBarHeight + 52,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const _ChartYAxis(height: _maxBarHeight),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: List<Widget>.generate(entries.length, (index) {
                        final entry = entries[index];
                        final isSelected = index == selectedIndex;
                        final barHeight =
                            (entry.minutes / _maxMinutes).clamp(0.08, 1.0) *
                            _maxBarHeight;

                        return Expanded(
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => controller.selectBar(index),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  entry.formattedDuration,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.body.copyWith(
                                    fontSize: 9,
                                    fontWeight: isSelected
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: isSelected
                                        ? AppColors.primarySoft
                                        : AppColors.textMuted,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 220),
                                  curve: Curves.easeOutCubic,
                                  width: 22,
                                  height: barHeight,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? AppColors.primary
                                        : AppColors.borderSubtle,
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(6),
                                      bottom: Radius.circular(3),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  entry.dayLabel,
                                  style: AppTypography.body.copyWith(
                                    fontSize: 10,
                                    fontWeight: isSelected
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: entry.isWeekend
                                        ? AppColors.accentCoral
                                        : isSelected
                                        ? AppColors.textPure
                                        : AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _ChartYAxis extends StatelessWidget {
  const _ChartYAxis({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: SizedBox(
        height: height,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            _AxisLabel('6h'),
            _AxisLabel('4h'),
            _AxisLabel('2h'),
            _AxisLabel('0h'),
          ],
        ),
      ),
    );
  }
}

class _AxisLabel extends StatelessWidget {
  const _AxisLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTypography.body.copyWith(
        fontSize: 10,
        color: AppColors.textMuted,
      ),
    );
  }
}
