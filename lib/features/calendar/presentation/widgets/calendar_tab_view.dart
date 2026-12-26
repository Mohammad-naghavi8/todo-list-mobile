// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../tasks/domain/formatters/task_date_formatter.dart';
import '../../../tasks/presentation/controllers/home_controller.dart';
import '../../../tasks/presentation/widgets/task_card.dart';
import '../controllers/calendar_controller.dart';

class CalendarTabView extends StatelessWidget {
  const CalendarTabView({
    super.key,
    required this.homeController,
    required this.calendarController,
    required this.onDelete,
  });

  final HomeController homeController;
  final CalendarController calendarController;
  final ValueChanged<String> onDelete;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageHorizontal,
            AppSpacing.md,
            AppSpacing.pageHorizontal,
            AppSpacing.sm,
          ),
          child: Row(
            children: [
              const SizedBox(width: 56),
              Expanded(
                child: Text(
                  'Calendar',
                  textAlign: TextAlign.center,
                  style: AppTypography.screenTitle.copyWith(fontSize: 20),
                ),
              ),
              SizedBox(
                width: 56,
                child: Obx(() {
                  if (calendarController.isSelectedToday) {
                    return const SizedBox.shrink();
                  }
                  return Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: InkWell(
                      borderRadius: AppRadius.pillRadius,
                      onTap: calendarController.jumpToToday,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: const BoxDecoration(
                          color: AppColors.primaryGlow,
                          borderRadius: AppRadius.pillRadius,
                        ),
                        child: Text(
                          'Today',
                          style: AppTypography.body.copyWith(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primarySoft,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageHorizontal,
          ),
          child: _CalendarWeekCard(controller: calendarController),
        ),
        const SizedBox(height: AppSpacing.md),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageHorizontal,
          ),
          child: _CalendarSegmentControl(controller: calendarController),
        ),
        const SizedBox(height: AppSpacing.md),
        Expanded(
          child: Obx(() {
            final items = calendarController.visibleTasks;
            final isCompletedTab =
                calendarController.selectedSegment.value ==
                CalendarTaskSegment.completed;

            if (items.isEmpty) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.pageHorizontal,
                  AppSpacing.lg,
                  AppSpacing.pageHorizontal,
                  96,
                ),
                child: _CalendarEmptyState(isCompletedTab: isCompletedTab),
              );
            }

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.pageHorizontal,
                  ),
                  sliver: SliverList.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (context, index) {
                      final task = items[index];
                      return TaskCard(
                        task: task,
                        now: homeController.now,
                        onTap: () => Get.toNamed<void>(
                          AppRoutes.taskDetail,
                          arguments: task.id,
                        ),
                        onToggleComplete: () =>
                            homeController.toggleTaskCompletion(task.id),
                        onDelete: () => onDelete(task.id),
                      );
                    },
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 108)),
              ],
            );
          }),
        ),
      ],
    );
  }
}

class _CalendarWeekCard extends StatelessWidget {
  const _CalendarWeekCard({required this.controller});

  static const List<String> _weekdays = [
    'SUN',
    'MON',
    'TUE',
    'WED',
    'THU',
    'FRI',
    'SAT',
  ];

  final CalendarController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.sm,
        AppSpacing.xs,
        AppSpacing.sm,
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.card,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Obx(() {
        final selected = controller.selectedDate.value;
        final weekDays = controller.currentWeekDays;

        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  tooltip: 'Previous week',
                  onPressed: () => controller.shiftWeek(-1),
                  icon: const Icon(
                    Icons.chevron_left_rounded,
                    color: AppColors.textPrimary,
                  ),
                ),
                Column(
                  children: [
                    Text(
                      TaskDateFormatter.monthHeading(selected.month),
                      style: AppTypography.button.copyWith(fontSize: 14),
                    ),
                    Text(
                      '${selected.year}',
                      style: AppTypography.body.copyWith(
                        fontSize: 11,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  tooltip: 'Next week',
                  onPressed: () => controller.shiftWeek(1),
                  icon: const Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: List<Widget>.generate(weekDays.length, (index) {
                final day = weekDays[index];
                final isSelected =
                    day.year == selected.year &&
                    day.month == selected.month &&
                    day.day == selected.day;
                final isWeekend = index == 0 || index == 6;
                final hasTasks = controller.hasTasksOn(day);

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Material(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.surfaceElevated.withValues(alpha: 0.7),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(AppRadius.md),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => controller.selectDate(day),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _weekdays[index],
                                style: AppTypography.body.copyWith(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: isSelected
                                      ? AppColors.textPure.withValues(
                                          alpha: 0.9,
                                        )
                                      : isWeekend
                                      ? AppColors.accentCoral
                                      : AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${day.day}',
                                style: AppTypography.button.copyWith(
                                  fontSize: 14,
                                  letterSpacing: 0,
                                  color: isSelected
                                      ? AppColors.textPure
                                      : AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Container(
                                width: 5,
                                height: 5,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: hasTasks
                                      ? (isSelected
                                            ? AppColors.textPure
                                            : AppColors.primarySoft)
                                      : Colors.transparent,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        );
      }),
    );
  }
}

class _CalendarSegmentControl extends StatelessWidget {
  const _CalendarSegmentControl({required this.controller});

  final CalendarController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.button,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Obx(() {
        final segment = controller.selectedSegment.value;
        final activeCount = controller.activeTasksForSelectedDate.length;
        final completedCount = controller.completedTasksForSelectedDate.length;
        final activeLabel = controller.isSelectedToday ? 'Today' : 'Tasks';

        return Row(
          children: [
            Expanded(
              child: _SegmentButton(
                label: activeCount > 0
                    ? '$activeLabel ($activeCount)'
                    : activeLabel,
                isSelected: segment == CalendarTaskSegment.active,
                onTap: () =>
                    controller.selectSegment(CalendarTaskSegment.active),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: _SegmentButton(
                label: completedCount > 0
                    ? 'Completed ($completedCount)'
                    : 'Completed',
                isSelected: segment == CalendarTaskSegment.completed,
                onTap: () =>
                    controller.selectSegment(CalendarTaskSegment.completed),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.primary : Colors.transparent,
      borderRadius: const BorderRadius.all(Radius.circular(10)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 42,
          child: Center(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.button.copyWith(
                fontSize: 13,
                letterSpacing: 0.2,
                color: isSelected
                    ? AppColors.textPure
                    : AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CalendarEmptyState extends StatelessWidget {
  const _CalendarEmptyState({required this.isCompletedTab});

  final bool isCompletedTab;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryGlow,
            ),
            child: Icon(
              isCompletedTab
                  ? Icons.task_alt_rounded
                  : Icons.event_available_rounded,
              size: 30,
              color: AppColors.primarySoft,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            isCompletedTab
                ? 'No completed tasks on this day'
                : 'No tasks scheduled for this day',
            textAlign: TextAlign.center,
            style: AppTypography.button.copyWith(
              fontSize: 16,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            isCompletedTab
                ? 'Complete a task to see it here.'
                : 'Tap + to schedule a task for this date.',
            textAlign: TextAlign.center,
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
