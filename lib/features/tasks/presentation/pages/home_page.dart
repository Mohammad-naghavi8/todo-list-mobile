// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../calendar/presentation/controllers/calendar_controller.dart';
import '../../../calendar/presentation/widgets/calendar_tab_view.dart';
import '../../../focus/presentation/controllers/focus_controller.dart';
import '../../../focus/presentation/widgets/focus_tab_view.dart';
import '../../../profile/presentation/controllers/profile_controller.dart';
import '../../../profile/presentation/widgets/profile_tab_view.dart';
import '../controllers/home_controller.dart';
import '../widgets/add_task_sheet.dart';
import '../widgets/empty_tasks_view.dart';
import '../widgets/home_bottom_nav.dart';
import '../widgets/task_card.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  Future<void> _openAddTaskSheet(BuildContext context) async {
    final initialDateTime =
        controller.selectedTabIndex.value == 1 &&
            Get.isRegistered<CalendarController>()
        ? Get.find<CalendarController>().defaultNewTaskDateTime()
        : controller.now;

    final draft = await AddTaskSheet.show(
      context,
      initialDateTime: initialDateTime,
    );
    if (draft == null) return;

    controller.addTask(
      title: draft.title,
      description: draft.description,
      dueDateTime: draft.dueDateTime,
      priority: draft.priority,
      category: draft.category,
    );
  }

  void _handleDelete(BuildContext context, String taskId) {
    final removed = controller.removeTask(taskId);
    if (removed == null) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: AppColors.surfaceElevated,
          content: Text(
            'Deleted "${removed.title}"',
            style: AppTypography.body.copyWith(
              fontSize: 13,
              color: AppColors.textPure,
            ),
          ),
          action: SnackBarAction(
            label: 'Undo',
            textColor: AppColors.primarySoft,
            onPressed: () => controller.restoreTask(removed),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add Task',
        onPressed: () => _openAddTaskSheet(context),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textPure,
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.add_rounded, size: 30),
      ),
      bottomNavigationBar: Obx(
        () => HomeBottomNavBar(
          selectedIndex: controller.selectedTabIndex.value,
          onSelected: controller.selectTab,
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: Obx(() {
              final tabIndex = controller.selectedTabIndex.value;
              if (tabIndex == 1) {
                return CalendarTabView(
                  homeController: controller,
                  calendarController: Get.find<CalendarController>(),
                  onDelete: (id) => _handleDelete(context, id),
                );
              }
              if (tabIndex == 2) {
                return FocusTabView(controller: Get.find<FocusController>());
              }
              if (tabIndex == 3) {
                return ProfileTabView(
                  controller: Get.find<ProfileController>(),
                );
              }
              return _IndexTabBody(
                controller: controller,
                onDelete: (id) => _handleDelete(context, id),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _IndexTabBody extends StatelessWidget {
  const _IndexTabBody({required this.controller, required this.onDelete});

  final HomeController controller;
  final ValueChanged<String> onDelete;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _HomeTopBar(controller: controller),
        Expanded(
          child: Obx(() {
            if (controller.tasks.isEmpty) {
              return const Padding(
                padding: EdgeInsets.only(bottom: 84),
                child: EmptyTasksView(),
              );
            }

            final active = controller.activeTasks;
            final completed = controller.completedTasks;
            final showCompleted = controller.showCompletedSection.value;

            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.pageHorizontal,
                    AppSpacing.sm,
                    AppSpacing.pageHorizontal,
                    AppSpacing.md,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: _TaskSearchBar(controller: controller),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.pageHorizontal,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: _FilterChipMenu(controller: controller),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(
                  child: SizedBox(height: AppSpacing.md),
                ),
                if (active.isEmpty)
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.pageHorizontal,
                      vertical: AppSpacing.lg,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Container(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: AppRadius.card,
                          border: Border.all(color: AppColors.borderSubtle),
                        ),
                        child: Text(
                          'No matching active tasks.',
                          textAlign: TextAlign.center,
                          style: AppTypography.body.copyWith(
                            fontSize: 14,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.pageHorizontal,
                    ),
                    sliver: SliverList.separated(
                      itemCount: active.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppSpacing.sm),
                      itemBuilder: (context, index) {
                        final task = active[index];
                        return TaskCard(
                          task: task,
                          now: controller.now,
                          onTap: () => Get.toNamed<void>(
                            AppRoutes.taskDetail,
                            arguments: task.id,
                          ),
                          onToggleComplete: () =>
                              controller.toggleTaskCompletion(task.id),
                          onDelete: () => onDelete(task.id),
                        );
                      },
                    ),
                  ),
                if (completed.isNotEmpty) ...[
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.pageHorizontal,
                      AppSpacing.lg,
                      AppSpacing.pageHorizontal,
                      AppSpacing.sm,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: _CompletedTogglePill(
                          count: completed.length,
                          expanded: showCompleted,
                          onTap: controller.toggleCompletedSection,
                        ),
                      ),
                    ),
                  ),
                  if (showCompleted)
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.pageHorizontal,
                      ),
                      sliver: SliverList.separated(
                        itemCount: completed.length,
                        separatorBuilder: (_, _) =>
                            const SizedBox(height: AppSpacing.sm),
                        itemBuilder: (context, index) {
                          final task = completed[index];
                          return TaskCard(
                            task: task,
                            now: controller.now,
                            onTap: () => Get.toNamed<void>(
                              AppRoutes.taskDetail,
                              arguments: task.id,
                            ),
                            onToggleComplete: () =>
                                controller.toggleTaskCompletion(task.id),
                            onDelete: () => onDelete(task.id),
                          );
                        },
                      ),
                    ),
                ],
                const SliverToBoxAdapter(child: SizedBox(height: 108)),
              ],
            );
          }),
        ),
      ],
    );
  }
}

class _HomeTopBar extends StatelessWidget {
  const _HomeTopBar({required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.pageHorizontal,
        AppSpacing.xs,
      ),
      child: Row(
        children: [
          Obx(() {
            final isPrioritySorted = controller.sortByPriority.value;
            return IconButton(
              tooltip: isPrioritySorted
                  ? 'Sorted by priority'
                  : 'Sort by priority',
              onPressed: controller.togglePrioritySort,
              icon: Icon(
                Icons.filter_list_rounded,
                color: isPrioritySorted
                    ? AppColors.primarySoft
                    : AppColors.textPrimary,
              ),
            );
          }),
          Expanded(
            child: Text(
              'Index',
              textAlign: TextAlign.center,
              style: AppTypography.screenTitle.copyWith(fontSize: 20),
            ),
          ),
          CircleAvatar(
            radius: 19,
            backgroundColor: AppColors.surfaceElevated,
            child: Icon(
              Icons.person_rounded,
              size: 20,
              color: AppColors.primarySoft,
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskSearchBar extends StatelessWidget {
  const _TaskSearchBar({required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller.searchController,
      onChanged: controller.updateSearchQuery,
      style: AppTypography.body.copyWith(
        fontSize: 15,
        color: AppColors.textPure,
      ),
      cursorColor: AppColors.primary,
      decoration: InputDecoration(
        hintText: 'Search for your task...',
        prefixIcon: const Icon(
          Icons.search_rounded,
          color: AppColors.textMuted,
          size: 22,
        ),
        suffixIcon: Obx(() {
          if (controller.searchQuery.value.isEmpty) {
            return const SizedBox.shrink();
          }
          return IconButton(
            tooltip: 'Clear search',
            onPressed: controller.clearSearch,
            icon: const Icon(
              Icons.close_rounded,
              size: 18,
              color: AppColors.textMuted,
            ),
          );
        }),
      ),
    );
  }
}

class _FilterChipMenu extends StatelessWidget {
  const _FilterChipMenu({required this.controller});

  final HomeController controller;

  String _label(TaskTimeFilter filter) {
    return switch (filter) {
      TaskTimeFilter.today => 'Today',
      TaskTimeFilter.upcoming => 'Upcoming',
      TaskTimeFilter.all => 'All Tasks',
    };
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final current = controller.selectedFilter.value;
      return PopupMenuButton<TaskTimeFilter>(
        color: AppColors.surfaceElevated,
        initialValue: current,
        onSelected: controller.setFilter,
        itemBuilder: (_) => const [
          PopupMenuItem(value: TaskTimeFilter.today, child: Text('Today')),
          PopupMenuItem(
            value: TaskTimeFilter.upcoming,
            child: Text('Upcoming'),
          ),
          PopupMenuItem(value: TaskTimeFilter.all, child: Text('All Tasks')),
        ],
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: const BorderRadius.all(Radius.circular(AppRadius.sm)),
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _label(current),
                style: AppTypography.body.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 6),
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 18,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _CompletedTogglePill extends StatelessWidget {
  const _CompletedTogglePill({
    required this.count,
    required this.expanded,
    required this.onTap,
  });

  final int count;
  final bool expanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(AppRadius.sm)),
        side: BorderSide(color: AppColors.borderSubtle),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Completed ($count)',
                style: AppTypography.body.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                expanded
                    ? Icons.keyboard_arrow_down_rounded
                    : Icons.keyboard_arrow_right_rounded,
                size: 18,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
