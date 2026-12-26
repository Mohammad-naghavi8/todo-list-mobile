// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/uptodo_buttons.dart';
import '../../domain/formatters/task_date_formatter.dart';

class TaskDatePickerDialog extends StatefulWidget {
  const TaskDatePickerDialog({super.key, required this.initialDate});

  final DateTime initialDate;

  static Future<DateTime?> show(
    BuildContext context, {
    required DateTime initialDate,
  }) {
    return showDialog<DateTime>(
      context: context,
      builder: (_) => TaskDatePickerDialog(initialDate: initialDate),
    );
  }

  @override
  State<TaskDatePickerDialog> createState() => _TaskDatePickerDialogState();
}

class _TaskDatePickerDialogState extends State<TaskDatePickerDialog> {
  static const List<String> _weekdays = [
    'SUN',
    'MON',
    'TUE',
    'WED',
    'THU',
    'FRI',
    'SAT',
  ];

  late DateTime _displayedMonth;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime(
      widget.initialDate.year,
      widget.initialDate.month,
      widget.initialDate.day,
    );
    _displayedMonth = DateTime(_selectedDate.year, _selectedDate.month);
  }

  void _changeMonth(int delta) {
    setState(() {
      _displayedMonth = DateTime(
        _displayedMonth.year,
        _displayedMonth.month + delta,
      );
    });
  }

  List<DateTime> _buildCalendarCells() {
    final firstDay = DateTime(_displayedMonth.year, _displayedMonth.month, 1);
    final leadingDays = firstDay.weekday % 7;
    final start = firstDay.subtract(Duration(days: leadingDays));
    return List<DateTime>.generate(
      42,
      (index) => DateTime(start.year, start.month, start.day + index),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cells = _buildCalendarCells();

    return Dialog(
      backgroundColor: AppColors.surfaceElevated,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.pageHorizontal,
        vertical: AppSpacing.lg,
      ),
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.card),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    tooltip: 'Previous month',
                    onPressed: () => _changeMonth(-1),
                    icon: const Icon(
                      Icons.chevron_left_rounded,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        TaskDateFormatter.monthHeading(_displayedMonth.month),
                        style: AppTypography.button.copyWith(fontSize: 14),
                      ),
                      Text(
                        '${_displayedMonth.year}',
                        style: AppTypography.body.copyWith(
                          fontSize: 12,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    tooltip: 'Next month',
                    onPressed: () => _changeMonth(1),
                    icon: const Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              const Divider(color: AppColors.borderSubtle, height: 16),
              Row(
                children: List<Widget>.generate(_weekdays.length, (index) {
                  final isWeekend = index == 0 || index == 6;
                  return Expanded(
                    child: Text(
                      _weekdays[index],
                      textAlign: TextAlign.center,
                      style: AppTypography.body.copyWith(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: isWeekend
                            ? AppColors.accentCoral
                            : AppColors.textSecondary,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: AppSpacing.sm),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: cells.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                ),
                itemBuilder: (context, index) {
                  final day = cells[index];
                  final isCurrentMonth = day.month == _displayedMonth.month;
                  final isSelected =
                      day.year == _selectedDate.year &&
                      day.month == _selectedDate.month &&
                      day.day == _selectedDate.day;

                  return Material(
                    color: isSelected
                        ? AppColors.primary
                        : isCurrentMonth
                        ? AppColors.surface
                        : Colors.transparent,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(AppRadius.sm),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        setState(() {
                          _selectedDate = day;
                          _displayedMonth = DateTime(day.year, day.month);
                        });
                      },
                      child: Center(
                        child: Text(
                          '${day.day}',
                          style: AppTypography.body.copyWith(
                            fontSize: 13,
                            fontWeight: isSelected
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: isSelected
                                ? AppColors.textPure
                                : isCurrentMonth
                                ? AppColors.textPrimary
                                : AppColors.textMuted.withValues(alpha: 0.45),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.md),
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
                      label: 'Choose Time',
                      onPressed: () => Navigator.of(context).pop(_selectedDate),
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
