// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/task_category.dart';
import '../../domain/formatters/task_date_formatter.dart';
import 'task_category_dialog.dart';
import 'task_category_icon_mapper.dart';
import 'task_date_picker_dialog.dart';
import 'task_priority_dialog.dart';
import 'task_time_picker_dialog.dart';

class AddTaskDraft {
  const AddTaskDraft({
    required this.title,
    required this.description,
    required this.dueDateTime,
    required this.priority,
    this.category,
  });

  final String title;
  final String description;
  final DateTime dueDateTime;
  final int priority;
  final TaskCategory? category;
}

class AddTaskSheet extends StatefulWidget {
  const AddTaskSheet({super.key, required this.initialDateTime});

  final DateTime initialDateTime;

  static Future<AddTaskDraft?> show(
    BuildContext context, {
    required DateTime initialDateTime,
  }) {
    return showModalBottomSheet<AddTaskDraft>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surfaceElevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (_) => AddTaskSheet(initialDateTime: initialDateTime),
    );
  }

  @override
  State<AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late DateTime _dueDateTime;
  int _priority = 1;
  TaskCategory? _category;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
    _dueDateTime = widget.initialDateTime;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickDateAndTime() async {
    final pickedDate = await TaskDatePickerDialog.show(
      context,
      initialDate: _dueDateTime,
    );
    if (pickedDate == null || !mounted) return;

    final pickedTime = await TaskTimePickerDialog.show(
      context,
      initialTime: TimeOfDay.fromDateTime(_dueDateTime),
    );
    if (pickedTime == null || !mounted) return;

    setState(() {
      _dueDateTime = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );
    });
  }

  Future<void> _pickCategory() async {
    final picked = await TaskCategoryDialog.show(
      context,
      initialCategory: _category,
    );
    if (picked == null || !mounted) return;
    setState(() => _category = picked);
  }

  Future<void> _pickPriority() async {
    final picked = await TaskPriorityDialog.show(
      context,
      initialPriority: _priority,
    );
    if (picked == null || !mounted) return;
    setState(() => _priority = picked);
  }

  void _submit() {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    Navigator.of(context).pop(
      AddTaskDraft(
        title: title,
        description: _descriptionController.text.trim(),
        dueDateTime: _dueDateTime,
        priority: _priority,
        category: _category,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: keyboardInset),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageHorizontal,
            AppSpacing.sm,
            AppSpacing.pageHorizontal,
            AppSpacing.md,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSpacing.maxContentWidth,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 38,
                      height: 4,
                      decoration: const BoxDecoration(
                        color: AppColors.borderSubtle,
                        borderRadius: AppRadius.pillRadius,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Add Task',
                    style: AppTypography.screenTitle.copyWith(fontSize: 20),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextField(
                    controller: _titleController,
                    autofocus: true,
                    textInputAction: TextInputAction.next,
                    style: AppTypography.body.copyWith(
                      color: AppColors.textPure,
                    ),
                    cursorColor: AppColors.primary,
                    decoration: const InputDecoration(
                      hintText: 'Do math homework',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextField(
                    controller: _descriptionController,
                    maxLines: 2,
                    minLines: 1,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _submit(),
                    style: AppTypography.body.copyWith(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                    cursorColor: AppColors.primary,
                    decoration: const InputDecoration(hintText: 'Description'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      _MetaChip(
                        icon: Icons.schedule_rounded,
                        label: TaskDateFormatter.formatDueLabel(_dueDateTime),
                        onTap: _pickDateAndTime,
                      ),
                      if (_category != null)
                        _MetaChip(
                          icon: taskCategoryIconData(_category!.icon),
                          label: _category!.name,
                          tint: Color(_category!.colorValue),
                          onTap: _pickCategory,
                        ),
                      _MetaChip(
                        icon: Icons.flag_outlined,
                        label: 'P$_priority',
                        onTap: _pickPriority,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      IconButton(
                        tooltip: 'Choose Date and Time',
                        onPressed: _pickDateAndTime,
                        icon: const Icon(
                          Icons.timer_outlined,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      IconButton(
                        tooltip: 'Choose Category',
                        onPressed: _pickCategory,
                        icon: Icon(
                          Icons.local_offer_outlined,
                          color: _category != null
                              ? Color(_category!.colorValue)
                              : AppColors.textPrimary,
                        ),
                      ),
                      IconButton(
                        tooltip: 'Task Priority',
                        onPressed: _pickPriority,
                        icon: const Icon(
                          Icons.flag_outlined,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const Spacer(),
                      ValueListenableBuilder<TextEditingValue>(
                        valueListenable: _titleController,
                        builder: (context, value, _) {
                          final canSubmit = value.text.trim().isNotEmpty;
                          return IconButton(
                            tooltip: 'Save Task',
                            onPressed: canSubmit ? _submit : null,
                            style: IconButton.styleFrom(
                              backgroundColor: canSubmit
                                  ? AppColors.primary
                                  : AppColors.surface,
                              foregroundColor: canSubmit
                                  ? AppColors.textPure
                                  : AppColors.textMuted,
                            ),
                            icon: const Icon(Icons.send_rounded, size: 20),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({
    required this.icon,
    required this.label,
    required this.onTap,
    this.tint,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = tint ?? AppColors.primarySoft;
    return Material(
      color: effectiveColor.withValues(alpha: 0.14),
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.pillRadius,
        side: BorderSide(color: effectiveColor.withValues(alpha: 0.35)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 14, color: effectiveColor),
              const SizedBox(width: 5),
              Text(
                label,
                style: AppTypography.body.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
