// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/uptodo_buttons.dart';
import '../../domain/entities/task_category.dart';
import '../controllers/create_category_controller.dart';
import '../widgets/task_category_icon_mapper.dart';

class CreateCategoryPage extends GetView<CreateCategoryController> {
  const CreateCategoryPage({super.key});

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
            child: Column(
              children: [
                Expanded(
                  child: CustomScrollView(
                    physics: const BouncingScrollPhysics(),
                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.pageHorizontal,
                          AppSpacing.xs,
                          AppSpacing.pageHorizontal,
                          AppSpacing.lg,
                        ),
                        sliver: SliverList.list(
                          children: [
                            Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: IconButton(
                                tooltip: 'Back',
                                onPressed: controller.cancel,
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(
                                  minWidth: AppSpacing.minTapTarget,
                                  minHeight: AppSpacing.minTapTarget,
                                ),
                                alignment: AlignmentDirectional.centerStart,
                                icon: const Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  size: 20,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              'Create new category',
                              style: AppTypography.screenTitle.copyWith(
                                fontSize: 26,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              'Customize a name, icon, and color to organize your tasks.',
                              style: AppTypography.body.copyWith(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Obx(
                              () => _CategoryLivePreviewCard(
                                name: controller.categoryName.value,
                                icon: controller.selectedIcon.value,
                                color: Color(
                                  controller.selectedColorValue.value,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              'Category name',
                              style: AppTypography.body.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            TextField(
                              controller: controller.nameController,
                              textCapitalization: TextCapitalization.words,
                              textInputAction: TextInputAction.done,
                              style: AppTypography.body.copyWith(
                                fontSize: 15,
                                color: AppColors.textPure,
                              ),
                              cursorColor: AppColors.primary,
                              decoration: const InputDecoration(
                                hintText: 'e.g. Family, Reading, Finance',
                                prefixIcon: Icon(
                                  Icons.local_offer_outlined,
                                  size: 20,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              'Category icon',
                              style: AppTypography.body.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Obx(
                              () => _CategoryIconSelector(
                                selectedIcon: controller.selectedIcon.value,
                                accentColor: Color(
                                  controller.selectedColorValue.value,
                                ),
                                onSelected: controller.selectIcon,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            Text(
                              'Category color',
                              style: AppTypography.body.copyWith(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            SizedBox(
                              height: 46,
                              child: Obx(() {
                                final activeColor =
                                    controller.selectedColorValue.value;
                                return ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  physics: const BouncingScrollPhysics(),
                                  itemCount: kCategoryColorPalette.length,
                                  separatorBuilder: (_, _) =>
                                      const SizedBox(width: 12),
                                  itemBuilder: (context, index) {
                                    final colorValue =
                                        kCategoryColorPalette[index];
                                    return _ColorSwatchItem(
                                      color: Color(colorValue),
                                      isSelected: colorValue == activeColor,
                                      onTap: () =>
                                          controller.selectColor(colorValue),
                                    );
                                  },
                                );
                              }),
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
                  child: Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 52,
                          child: TextButton(
                            onPressed: controller.cancel,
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
                        child: Obx(
                          () => UpTodoPrimaryButton(
                            label: 'Create Category',
                            expand: true,
                            onPressed: controller.canSubmit
                                ? controller.submit
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryLivePreviewCard extends StatelessWidget {
  const _CategoryLivePreviewCard({
    required this.name,
    required this.icon,
    required this.color,
  });

  final String name;
  final TaskCategoryIcon icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final displayName = name.trim().isEmpty ? 'Category Preview' : name.trim();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.card,
        border: Border.all(color: color.withValues(alpha: 0.45)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color.withValues(alpha: 0.14), AppColors.surface],
        ),
      ),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.22),
              borderRadius: AppRadius.button,
              border: Border.all(color: color.withValues(alpha: 0.5)),
            ),
            child: Icon(taskCategoryIconData(icon), color: color, size: 28),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.button.copyWith(
                    fontSize: 16,
                    letterSpacing: 0,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.2),
                    borderRadius: const BorderRadius.all(
                      Radius.circular(AppRadius.sm),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(taskCategoryIconData(icon), size: 12, color: color),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.body.copyWith(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPure,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryIconSelector extends StatelessWidget {
  const _CategoryIconSelector({
    required this.selectedIcon,
    required this.accentColor,
    required this.onSelected,
  });

  final TaskCategoryIcon selectedIcon;
  final Color accentColor;
  final ValueChanged<TaskCategoryIcon> onSelected;

  @override
  Widget build(BuildContext context) {
    const icons = TaskCategoryIcon.values;
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: List<Widget>.generate(icons.length, (index) {
        final icon = icons[index];
        final isSelected = icon == selectedIcon;

        return Material(
          color: isSelected
              ? accentColor.withValues(alpha: 0.22)
              : AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.button,
            side: BorderSide(
              color: isSelected ? accentColor : AppColors.borderSubtle,
              width: isSelected ? 1.6 : 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => onSelected(icon),
            child: SizedBox(
              width: 48,
              height: 48,
              child: Icon(
                taskCategoryIconData(icon),
                size: 22,
                color: isSelected ? accentColor : AppColors.textSecondary,
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _ColorSwatchItem extends StatelessWidget {
  const _ColorSwatchItem({
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final checkColor = color.computeLuminance() > 0.55
        ? AppColors.background
        : AppColors.textPure;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          border: Border.all(
            color: isSelected ? AppColors.textPure : Colors.transparent,
            width: 2.5,
          ),
        ),
        child: isSelected
            ? Icon(Icons.check_rounded, size: 20, color: checkColor)
            : null,
      ),
    );
  }
}
