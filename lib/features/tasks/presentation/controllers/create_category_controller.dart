import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../domain/entities/task_category.dart';
import 'home_controller.dart';

class CreateCategoryController extends GetxController {
  CreateCategoryController({this._onCreated});

  final void Function(TaskCategory category)? _onCreated;

  late final TextEditingController nameController;

  final RxString categoryName = ''.obs;
  final Rx<TaskCategoryIcon> selectedIcon = TaskCategoryIcon.family.obs;
  final RxInt selectedColorValue = kCategoryColorPalette.first.obs;

  bool get canSubmit => categoryName.value.trim().isNotEmpty;

  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController();
    nameController.addListener(_syncName);
  }

  void _syncName() {
    categoryName.value = nameController.text;
  }

  void selectIcon(TaskCategoryIcon icon) {
    selectedIcon.value = icon;
  }

  void selectColor(int colorValue) {
    selectedColorValue.value = colorValue;
  }

  void submit() {
    final cleanName = categoryName.value.trim();
    if (cleanName.isEmpty) return;

    TaskCategory created;
    if (Get.isRegistered<HomeController>()) {
      created = Get.find<HomeController>().addCategory(
        name: cleanName,
        icon: selectedIcon.value,
        colorValue: selectedColorValue.value,
      );
    } else {
      created = TaskCategory(
        id: 'cat_${DateTime.now().microsecondsSinceEpoch}',
        name: cleanName,
        colorValue: selectedColorValue.value,
        icon: selectedIcon.value,
      );
    }

    if (_onCreated != null) {
      _onCreated(created);
      return;
    }

    Get.back<TaskCategory>(result: created);
  }

  void cancel() {
    Get.back<void>();
  }

  @override
  void onClose() {
    nameController
      ..removeListener(_syncName)
      ..dispose();
    super.onClose();
  }
}
