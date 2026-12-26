// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/uptodo_buttons.dart';
import '../../domain/entities/task_item.dart';
import '../../domain/formatters/task_date_formatter.dart';
import '../controllers/task_detail_controller.dart';
import '../widgets/add_subtask_dialog.dart';
import '../widgets/delete_task_dialog.dart';
import '../widgets/edit_task_title_dialog.dart';
import '../widgets/task_category_dialog.dart';
import '../widgets/task_category_icon_mapper.dart';
import '../widgets/task_date_picker_dialog.dart';
import '../widgets/task_priority_dialog.dart';
import '../widgets/task_time_picker_dialog.dart';

class TaskDetailPage extends GetView<TaskDetailController> {
  const TaskDetailPage({super.key});

  Future<void> _editTitle(BuildContext context, TaskItem current) async {
    final result = await EditTaskTitleDialog.show(
      context,
      initialTitle: current.title,
      initialDescription: current.description,
    );
    if (result == null) return;
    controller.updateTitleAndDescription(
      title: result.title,
      description: result.description,
    );
  }

  Future<void> _editDateTime(BuildContext context, TaskItem current) async {
    final pickedDate = await TaskDatePickerDialog.show(
      context,
      initialDate: current.dueDateTime,
    );
    if (pickedDate == null || !context.mounted) return;

    final pickedTime = await TaskTimePickerDialog.show(
      context,
      initialTime: TimeOfDay.fromDateTime(current.dueDateTime),
    );
    if (pickedTime == null) return;

    controller.updateDueDateTime(
      DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      ),
    );
  }

  Future<void> _editCategory(BuildContext context, TaskItem current) async {
    final picked = await TaskCategoryDialog.show(
      context,
      initialCategory: current.category,
    );
    if (picked == null) return;
    controller.updateCategory(picked);
  }

  Future<void> _editPriority(BuildContext context, TaskItem current) async {
    final picked = await TaskPriorityDialog.show(
      context,
      initialPriority: current.priority,
    );
    if (picked == null) return;
    controller.updatePriority(picked);
  }

  Future<void> _addSubTask(BuildContext context) async {
    final title = await AddSubTaskDialog.show(context);
    if (title == null) return;
    controller.addSubTask(title);
  }

  Future<void> _confirmDelete(BuildContext context, TaskItem current) async {
    final confirmed = await DeleteTaskDialog.show(
      context,
      taskTitle: current.title,
    );
    if (confirmed == true) {
      controller.deleteTask();
    }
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
            child: Obx(() {
              final current = controller.task.value;
              if (current == null) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Task not found',
                        style: AppTypography.screenTitle.copyWith(fontSize: 20),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      UpTodoPrimaryButton(
                        label: 'Back to Home',
                        onPressed: controller.close,
                      ),
                    ],
                  ),
                );
              }

              final category = current.category;

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.md,
                      AppSpacing.xs,
                      AppSpacing.pageHorizontal,
                      AppSpacing.xs,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          tooltip: 'Close',
                          onPressed: controller.close,
                          icon: const Icon(
                            Icons.close_rounded,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: current.isCompleted
                                ? AppColors.success.withValues(alpha: 0.16)
                                : AppColors.primaryGlow,
                            borderRadius: AppRadius.pillRadius,
                          ),
                          child: Text(
                            current.isCompleted ? 'Completed' : 'In Progress',
                            style: AppTypography.body.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: current.isCompleted
                                  ? AppColors.success
                                  : AppColors.primarySoft,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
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
                          sliver: SliverList.list(
                            children: [
                              _TaskHeaderCard(
                                task: current,
                                onToggleComplete: controller.toggleCompleted,
                                onEdit: () => _editTitle(context, current),
                              ),
                              const SizedBox(height: AppSpacing.lg),
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: AppRadius.card,
                                  border: Border.all(
                                    color: AppColors.borderSubtle,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    _DetailPropertyRow(
                                      icon: Icons.schedule_rounded,
                                      label: 'Task Time',
                                      trailing: _ValuePill(
                                        label: TaskDateFormatter.formatDueLabel(
                                          current.dueDateTime,
                                          now: controller.now,
                                        ),
                                      ),
                                      onTap: () =>
                                          _editDateTime(context, current),
                                    ),
                                    const Divider(
                                      color: AppColors.borderSubtle,
                                      height: 1,
                                    ),
                                    _DetailPropertyRow(
                                      icon: Icons.local_offer_outlined,
                                      label: 'Task Category',
                                      trailing: category != null
                                          ? _ValuePill(
                                              icon: taskCategoryIconData(
                                                category.icon,
                                              ),
                                              label: category.name,
                                              tint: Color(category.colorValue),
                                            )
                                          : const _ValuePill(label: 'None'),
                                      onTap: () =>
                                          _editCategory(context, current),
                                    ),
                                    const Divider(
                                      color: AppColors.borderSubtle,
                                      height: 1,
                                    ),
                                    _DetailPropertyRow(
                                      icon: Icons.flag_outlined,
                                      label: 'Task Priority',
                                      trailing: _ValuePill(
                                        icon: Icons.flag_outlined,
                                        label: 'P${current.priority}',
                                        tint: AppColors.primarySoft,
                                      ),
                                      onTap: () =>
                                          _editPriority(context, current),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: AppSpacing.lg),
                              _SubTasksCard(
                                subTasks: current.subTasks,
                                onAddSubTask: () => _addSubTask(context),
                                onToggleSubTask: controller.toggleSubTask,
                                onRemoveSubTask: controller.removeSubTask,
                              ),
                              const SizedBox(height: AppSpacing.lg),
                              Material(
                                color: AppColors.error.withValues(alpha: 0.1),
                                shape: RoundedRectangleBorder(
                                  borderRadius: AppRadius.button,
                                  side: BorderSide(
                                    color: AppColors.error.withValues(
                                      alpha: 0.35,
                                    ),
                                  ),
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: InkWell(
                                  onTap: () => _confirmDelete(context, current),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.md,
                                      vertical: 14,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Icon(
                                          Icons.delete_outline_rounded,
                                          color: AppColors.error,
                                          size: 20,
                                        ),
                                        const SizedBox(width: AppSpacing.xs),
                                        Text(
                                          'Delete Task',
                                          style: AppTypography.button.copyWith(
                                            fontSize: 14,
                                            letterSpacing: 0.2,
                                            color: AppColors.error,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.pageHorizontal,
                      AppSpacing.sm,
                      AppSpacing.pageHorizontal,
                      AppSpacing.lg,
                    ),
                    child: UpTodoPrimaryButton(
                      label: 'Edit Task',
                      expand: true,
                      onPressed: controller.saveChanges,
                    ),
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _TaskHeaderCard extends StatelessWidget {
  const _TaskHeaderCard({
    required this.task,
    required this.onToggleComplete,
    required this.onEdit,
  });

  final TaskItem task;
  final VoidCallback onToggleComplete;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.card,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            customBorder: const CircleBorder(),
            onTap: onToggleComplete,
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: task.isCompleted
                      ? AppColors.primary
                      : Colors.transparent,
                  border: Border.all(
                    color: task.isCompleted
                        ? AppColors.primary
                        : AppColors.textSecondary,
                    width: 1.8,
                  ),
                ),
                child: task.isCompleted
                    ? const Icon(
                        Icons.check_rounded,
                        size: 15,
                        color: AppColors.textPure,
                      )
                    : null,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: AppTypography.screenTitle.copyWith(
                    fontSize: 20,
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    color: task.isCompleted
                        ? AppColors.textMuted
                        : AppColors.textPure,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  task.description.isEmpty
                      ? 'No description added'
                      : task.description,
                  style: AppTypography.body.copyWith(
                    fontSize: 14,
                    color: task.description.isEmpty
                        ? AppColors.textMuted
                        : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Edit Task Title',
            onPressed: onEdit,
            icon: const Icon(
              Icons.edit_outlined,
              size: 20,
              color: AppColors.primarySoft,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailPropertyRow extends StatelessWidget {
  const _DetailPropertyRow({
    required this.icon,
    required this.label,
    required this.trailing,
    required this.onTap,
  });

  final IconData icon;
  final String label;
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
            Icon(icon, size: 20, color: AppColors.textSecondary),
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
            trailing,
          ],
        ),
      ),
    );
  }
}

class _ValuePill extends StatelessWidget {
  const _ValuePill({required this.label, this.icon, this.tint});

  final String label;
  final IconData? icon;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final color = tint ?? AppColors.textSecondary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: tint != null
            ? color.withValues(alpha: 0.18)
            : AppColors.surfaceElevated,
        borderRadius: const BorderRadius.all(Radius.circular(AppRadius.sm)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: AppTypography.body.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textPure,
            ),
          ),
        ],
      ),
    );
  }
}

class _SubTasksCard extends StatelessWidget {
  const _SubTasksCard({
    required this.subTasks,
    required this.onAddSubTask,
    required this.onToggleSubTask,
    required this.onRemoveSubTask,
  });

  final List<SubTaskItem> subTasks;
  final VoidCallback onAddSubTask;
  final ValueChanged<String> onToggleSubTask;
  final ValueChanged<String> onRemoveSubTask;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.card,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(
                Icons.account_tree_outlined,
                size: 20,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  'Sub-Tasks (${subTasks.length})',
                  style: AppTypography.body.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: onAddSubTask,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primarySoft,
                  backgroundColor: AppColors.primaryGlow,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  minimumSize: const Size(0, 34),
                ),
                icon: const Icon(Icons.add_rounded, size: 16),
                label: const Text('Add Sub-Task'),
              ),
            ],
          ),
          if (subTasks.isEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Break this task into smaller steps.',
              style: AppTypography.body.copyWith(
                fontSize: 13,
                color: AppColors.textMuted,
              ),
            ),
          ] else ...[
            const SizedBox(height: AppSpacing.sm),
            ...subTasks.map(
              (item) => Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => onToggleSubTask(item.id),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Icon(
                          item.isCompleted
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                          size: 20,
                          color: item.isCompleted
                              ? AppColors.primary
                              : AppColors.textMuted,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: Text(
                        item.title,
                        style: AppTypography.body.copyWith(
                          fontSize: 14,
                          color: item.isCompleted
                              ? AppColors.textMuted
                              : AppColors.textPrimary,
                          decoration: item.isCompleted
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Remove sub-task',
                      onPressed: () => onRemoveSubTask(item.id),
                      icon: const Icon(
                        Icons.close_rounded,
                        size: 16,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
