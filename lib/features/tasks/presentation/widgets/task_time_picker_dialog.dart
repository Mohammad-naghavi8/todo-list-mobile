// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/uptodo_buttons.dart';

class TaskTimePickerDialog extends StatefulWidget {
  const TaskTimePickerDialog({super.key, required this.initialTime});

  final TimeOfDay initialTime;

  static Future<TimeOfDay?> show(
    BuildContext context, {
    required TimeOfDay initialTime,
  }) {
    return showDialog<TimeOfDay>(
      context: context,
      builder: (_) => TaskTimePickerDialog(initialTime: initialTime),
    );
  }

  @override
  State<TaskTimePickerDialog> createState() => _TaskTimePickerDialogState();
}

class _TaskTimePickerDialogState extends State<TaskTimePickerDialog> {
  late int _hour12;
  late int _minute;
  late bool _isPm;

  late final FixedExtentScrollController _hourController;
  late final FixedExtentScrollController _minuteController;
  late final FixedExtentScrollController _periodController;

  @override
  void initState() {
    super.initState();
    _isPm = widget.initialTime.period == DayPeriod.pm;
    _hour12 = widget.initialTime.hourOfPeriod == 0
        ? 12
        : widget.initialTime.hourOfPeriod;
    _minute = widget.initialTime.minute;

    _hourController = FixedExtentScrollController(initialItem: _hour12 - 1);
    _minuteController = FixedExtentScrollController(initialItem: _minute);
    _periodController = FixedExtentScrollController(initialItem: _isPm ? 1 : 0);
  }

  @override
  void dispose() {
    _hourController.dispose();
    _minuteController.dispose();
    _periodController.dispose();
    super.dispose();
  }

  TimeOfDay _buildTimeOfDay() {
    final hour24 = switch ((_isPm, _hour12)) {
      (false, 12) => 0,
      (true, 12) => 12,
      (true, final h) => h + 12,
      (false, final h) => h,
    };
    return TimeOfDay(hour: hour24, minute: _minute);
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
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Choose Time',
                style: AppTypography.button.copyWith(fontSize: 16),
              ),
              const Divider(color: AppColors.borderSubtle, height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _WheelColumn(
                    controller: _hourController,
                    itemCount: 12,
                    selectedIndex: _hour12 - 1,
                    labelBuilder: (i) => (i + 1).toString().padLeft(2, '0'),
                    onChanged: (i) => setState(() => _hour12 = i + 1),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                    ),
                    child: Text(
                      ':',
                      style: AppTypography.screenTitle.copyWith(fontSize: 24),
                    ),
                  ),
                  _WheelColumn(
                    controller: _minuteController,
                    itemCount: 60,
                    selectedIndex: _minute,
                    labelBuilder: (i) => i.toString().padLeft(2, '0'),
                    onChanged: (i) => setState(() => _minute = i),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  _WheelColumn(
                    controller: _periodController,
                    itemCount: 2,
                    selectedIndex: _isPm ? 1 : 0,
                    labelBuilder: (i) => i == 0 ? 'AM' : 'PM',
                    onChanged: (i) => setState(() => _isPm = i == 1),
                  ),
                ],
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
                          Navigator.of(context).pop(_buildTimeOfDay()),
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

class _WheelColumn extends StatelessWidget {
  const _WheelColumn({
    required this.controller,
    required this.itemCount,
    required this.selectedIndex,
    required this.labelBuilder,
    required this.onChanged,
  });

  final FixedExtentScrollController controller;
  final int itemCount;
  final int selectedIndex;
  final String Function(int) labelBuilder;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      height: 112,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.button,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: ListWheelScrollView.useDelegate(
        controller: controller,
        itemExtent: 38,
        physics: const FixedExtentScrollPhysics(),
        diameterRatio: 1.5,
        perspective: 0.003,
        onSelectedItemChanged: onChanged,
        childDelegate: ListWheelChildBuilderDelegate(
          childCount: itemCount,
          builder: (context, index) {
            final isSelected = index == selectedIndex;
            return Center(
              child: Text(
                labelBuilder(index),
                style: AppTypography.screenTitle.copyWith(
                  fontSize: isSelected ? 22 : 16,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                  color: isSelected
                      ? AppColors.textPure
                      : AppColors.textMuted.withValues(alpha: 0.5),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
