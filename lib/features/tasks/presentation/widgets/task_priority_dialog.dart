// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/uptodo_buttons.dart';

class TaskPriorityDialog extends StatefulWidget {
  const TaskPriorityDialog({super.key, required this.initialPriority});

  final int initialPriority;

  static Future<int?> show(
    BuildContext context, {
    required int initialPriority,
  }) {
    return showDialog<int>(
      context: context,
      builder: (_) => TaskPriorityDialog(initialPriority: initialPriority),
    );
  }

  @override
  State<TaskPriorityDialog> createState() => _TaskPriorityDialogState();
}

class _TaskPriorityDialogState extends State<TaskPriorityDialog> {
  late int _selectedPriority;

  @override
  void initState() {
    super.initState();
    _selectedPriority = widget.initialPriority.clamp(1, 10);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surfaceElevated,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pageHorizontal,
      ),
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.card),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Task Priority',
                style: AppTypography.button.copyWith(fontSize: 16),
              ),
              const Divider(color: AppColors.borderSubtle, height: 24),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 10,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.0,
                ),
                itemBuilder: (context, index) {
                  final level = index + 1;
                  final isSelected = level == _selectedPriority;

                  return Material(
                    color: isSelected ? AppColors.primary : AppColors.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: const BorderRadius.all(
                        Radius.circular(AppRadius.md),
                      ),
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.borderSubtle,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => setState(() => _selectedPriority = level),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.flag_outlined,
                            size: 20,
                            color: isSelected
                                ? AppColors.textPure
                                : AppColors.textSecondary,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$level',
                            style: AppTypography.button.copyWith(
                              fontSize: 14,
                              color: isSelected
                                  ? AppColors.textPure
                                  : AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.primarySoft,
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: UpTodoPrimaryButton(
                      label: 'Save',
                      onPressed: () =>
                          Navigator.of(context).pop(_selectedPriority),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
