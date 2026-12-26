// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/uptodo_buttons.dart';
import '../../domain/entities/task_category.dart';
import '../controllers/home_controller.dart';
import 'task_category_icon_mapper.dart';

class TaskCategoryDialog extends StatefulWidget {
  const TaskCategoryDialog({super.key, this.initialCategory});

  final TaskCategory? initialCategory;

  static Future<TaskCategory?> show(
    BuildContext context, {
    TaskCategory? initialCategory,
  }) {
    return showModalBottomSheet<TaskCategory>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surfaceElevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
      builder: (_) => TaskCategoryDialog(initialCategory: initialCategory),
    );
  }

  @override
  State<TaskCategoryDialog> createState() => _TaskCategoryDialogState();
}

class _TaskCategoryDialogState extends State<TaskCategoryDialog> {
  TaskCategory? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialCategory;
  }

  List<TaskCategory> _resolveCategories() {
    if (Get.isRegistered<HomeController>()) {
      return Get.find<HomeController>().categories.toList();
    }
    return kDefaultTaskCategories;
  }

  Future<void> _openCreateCategory() async {
    final created = await Get.toNamed<TaskCategory?>(AppRoutes.createCategory);
    if (created == null || !mounted) return;
    setState(() => _selected = created);
  }

  @override
  Widget build(BuildContext context) {
    final categories = _resolveCategories();
    final maxSheetHeight = MediaQuery.sizeOf(context).height * 0.78;

    return SafeArea(
      top: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: AppSpacing.maxContentWidth,
          maxHeight: maxSheetHeight,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.pageHorizontal,
            AppSpacing.sm,
            AppSpacing.pageHorizontal,
            AppSpacing.lg,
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
                'Choose Category',
                style: AppTypography.screenTitle.copyWith(fontSize: 18),
              ),
              const SizedBox(height: AppSpacing.md),
              Flexible(
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemCount: categories.length + 1,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 12,
                    childAspectRatio: 0.92,
                  ),
                  itemBuilder: (context, index) {
                    if (index == categories.length) {
                      return _CreateNewTile(onTap: _openCreateCategory);
                    }

                    final category = categories[index];
                    final isSelected = _selected?.id == category.id;
                    final tint = Color(category.colorValue);

                    return InkWell(
                      borderRadius: AppRadius.button,
                      onTap: () => setState(() => _selected = category),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 160),
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: tint.withValues(
                                alpha: isSelected ? 0.34 : 0.18,
                              ),
                              borderRadius: AppRadius.button,
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.textPure
                                    : tint.withValues(alpha: 0.4),
                                width: isSelected ? 2 : 1,
                              ),
                            ),
                            child: Icon(
                              taskCategoryIconData(category.icon),
                              color: tint,
                              size: 28,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            category.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.body.copyWith(
                              fontSize: 12,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color: isSelected
                                  ? AppColors.textPure
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: TextButton.styleFrom(
                          backgroundColor: AppColors.surface,
                          foregroundColor: AppColors.textPrimary,
                          shape: const RoundedRectangleBorder(
                            borderRadius: AppRadius.button,
                            side: BorderSide(color: AppColors.borderSubtle),
                          ),
                        ),
                        child: const Text('Cancel'),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    flex: 2,
                    child: UpTodoPrimaryButton(
                      label: 'Add Category',
                      expand: true,
                      onPressed: _selected == null
                          ? null
                          : () => Navigator.of(context).pop(_selected),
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

class _CreateNewTile extends StatelessWidget {
  const _CreateNewTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: AppRadius.button,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.primaryGlow,
              borderRadius: AppRadius.button,
              border: Border.all(
                color: AppColors.primaryOutline.withValues(alpha: 0.7),
                width: 1.4,
              ),
            ),
            child: const Icon(
              Icons.add_rounded,
              color: AppColors.primarySoft,
              size: 30,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Create New',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.body.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.primarySoft,
            ),
          ),
        ],
      ),
    );
  }
}
