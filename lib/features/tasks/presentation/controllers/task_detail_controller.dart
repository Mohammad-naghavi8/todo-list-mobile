import 'package:get/get.dart';

import '../../domain/entities/task_category.dart';
import '../../domain/entities/task_item.dart';
import 'home_controller.dart';

class TaskDetailController extends GetxController {
  TaskDetailController({this._initialTask});

  final TaskItem? _initialTask;
  final Rxn<TaskItem> task = Rxn<TaskItem>();
  final RxBool hasUnsavedChanges = false.obs;

  int _subTaskCounter = 0;

  DateTime get now => Get.isRegistered<HomeController>()
      ? Get.find<HomeController>().now
      : DateTime.now();

  @override
  void onInit() {
    super.onInit();
    if (_initialTask != null) {
      task.value = _initialTask;
      return;
    }

    final args = Get.arguments;
    if (args is TaskItem) {
      task.value = args;
      return;
    }
    if (args is String && Get.isRegistered<HomeController>()) {
      task.value = Get.find<HomeController>().findTaskById(args);
    }
  }

  void toggleCompleted() {
    final current = task.value;
    if (current == null) return;
    task.value = current.copyWith(isCompleted: !current.isCompleted);
    hasUnsavedChanges.value = true;
  }

  void updateTitleAndDescription({
    required String title,
    required String description,
  }) {
    final current = task.value;
    final cleanTitle = title.trim();
    if (current == null || cleanTitle.isEmpty) return;
    task.value = current.copyWith(
      title: cleanTitle,
      description: description.trim(),
    );
    hasUnsavedChanges.value = true;
  }

  void updateDueDateTime(DateTime dueDateTime) {
    final current = task.value;
    if (current == null) return;
    task.value = current.copyWith(dueDateTime: dueDateTime);
    hasUnsavedChanges.value = true;
  }

  void updateCategory(TaskCategory category) {
    final current = task.value;
    if (current == null) return;
    task.value = current.copyWith(category: category);
    hasUnsavedChanges.value = true;
  }

  void updatePriority(int priority) {
    final current = task.value;
    if (current == null) return;
    task.value = current.copyWith(priority: priority.clamp(1, 10));
    hasUnsavedChanges.value = true;
  }

  void addSubTask(String title) {
    final current = task.value;
    final cleanTitle = title.trim();
    if (current == null || cleanTitle.isEmpty) return;

    _subTaskCounter += 1;
    final subTask = SubTaskItem(
      id: 'sub_${now.microsecondsSinceEpoch}_$_subTaskCounter',
      title: cleanTitle,
    );
    task.value = current.copyWith(subTasks: [...current.subTasks, subTask]);
    hasUnsavedChanges.value = true;
  }

  void toggleSubTask(String subTaskId) {
    final current = task.value;
    if (current == null) return;
    final updatedSubTasks = current.subTasks.map((item) {
      if (item.id != subTaskId) return item;
      return item.copyWith(isCompleted: !item.isCompleted);
    }).toList();
    task.value = current.copyWith(subTasks: updatedSubTasks);
    hasUnsavedChanges.value = true;
  }

  void removeSubTask(String subTaskId) {
    final current = task.value;
    if (current == null) return;
    final updatedSubTasks = current.subTasks
        .where((item) => item.id != subTaskId)
        .toList();
    task.value = current.copyWith(subTasks: updatedSubTasks);
    hasUnsavedChanges.value = true;
  }

  void saveChanges() {
    final current = task.value;
    if (current == null) return;
    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().updateTask(current);
    }
    hasUnsavedChanges.value = false;
    Get.back<void>();
  }

  void deleteTask() {
    final current = task.value;
    if (current == null) return;
    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().removeTask(current.id);
    }
    Get.back<void>();
  }

  void close() {
    Get.back<void>();
  }
}
