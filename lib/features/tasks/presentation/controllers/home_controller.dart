import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../domain/entities/task_category.dart';
import '../../domain/entities/task_item.dart';

enum TaskTimeFilter { today, upcoming, all }

class HomeController extends GetxController {
  HomeController({List<TaskItem>? initialTasks, DateTime Function()? clock})
    : _clock = clock ?? DateTime.now {
    if (initialTasks != null) {
      tasks.assignAll(initialTasks);
    }
  }

  final DateTime Function() _clock;

  final RxList<TaskItem> tasks = <TaskItem>[].obs;
  final RxList<TaskCategory> categories = <TaskCategory>[
    ...kDefaultTaskCategories,
  ].obs;
  final RxInt selectedTabIndex = 0.obs;
  final Rx<TaskTimeFilter> selectedFilter = TaskTimeFilter.today.obs;
  final RxString searchQuery = ''.obs;
  final RxBool showCompletedSection = true.obs;
  final RxBool sortByPriority = false.obs;

  late final TextEditingController searchController;

  int _idCounter = 0;

  @override
  void onInit() {
    super.onInit();
    searchController = TextEditingController();
  }

  DateTime get now => _clock();

  void selectTab(int index) {
    if (index < 0 || index > 3) return;
    selectedTabIndex.value = index;
  }

  void setFilter(TaskTimeFilter filter) {
    selectedFilter.value = filter;
  }

  void togglePrioritySort() {
    sortByPriority.toggle();
  }

  void toggleCompletedSection() {
    showCompletedSection.toggle();
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
  }

  void addTask({
    required String title,
    String description = '',
    required DateTime dueDateTime,
    required int priority,
    TaskCategory? category,
  }) {
    final cleanTitle = title.trim();
    if (cleanTitle.isEmpty) return;

    _idCounter += 1;
    final task = TaskItem(
      id: 'task_${_clock().microsecondsSinceEpoch}_$_idCounter',
      title: cleanTitle,
      description: description.trim(),
      dueDateTime: dueDateTime,
      priority: priority.clamp(1, 10),
      category: category,
    );
    tasks.insert(0, task);
  }

  void toggleTaskCompletion(String taskId) {
    final index = tasks.indexWhere((item) => item.id == taskId);
    if (index == -1) return;
    final current = tasks[index];
    tasks[index] = current.copyWith(isCompleted: !current.isCompleted);
  }

  TaskItem? findTaskById(String taskId) {
    final index = tasks.indexWhere((item) => item.id == taskId);
    if (index == -1) return null;
    return tasks[index];
  }

  void updateTask(TaskItem updated) {
    final index = tasks.indexWhere((item) => item.id == updated.id);
    if (index == -1) return;
    tasks[index] = updated;
  }

  TaskItem? removeTask(String taskId) {
    final index = tasks.indexWhere((item) => item.id == taskId);
    if (index == -1) return null;
    return tasks.removeAt(index);
  }

  void restoreTask(TaskItem task) {
    tasks.insert(0, task);
  }

  TaskCategory addCategory({
    required String name,
    required TaskCategoryIcon icon,
    required int colorValue,
  }) {
    final cleanName = name.trim();
    _idCounter += 1;
    final category = TaskCategory(
      id: 'cat_${_clock().microsecondsSinceEpoch}_$_idCounter',
      name: cleanName,
      colorValue: colorValue,
      icon: icon,
    );
    categories.add(category);
    return category;
  }

  List<TaskItem> get activeTasks {
    final filtered = _applySearchAndFilter(
      tasks.where((item) => !item.isCompleted),
    );
    if (sortByPriority.value) {
      filtered.sort((a, b) => a.priority.compareTo(b.priority));
    }
    return filtered;
  }

  List<TaskItem> get completedTasks {
    final query = searchQuery.value.trim().toLowerCase();
    return tasks.where((item) {
      if (!item.isCompleted) return false;
      if (query.isEmpty) return true;
      return item.title.toLowerCase().contains(query) ||
          item.description.toLowerCase().contains(query);
    }).toList();
  }

  List<TaskItem> _applySearchAndFilter(Iterable<TaskItem> source) {
    final query = searchQuery.value.trim().toLowerCase();
    final reference = _clock();
    final today = DateTime(reference.year, reference.month, reference.day);

    return source.where((item) {
      if (query.isNotEmpty) {
        final matchesTitle = item.title.toLowerCase().contains(query);
        final matchesDesc = item.description.toLowerCase().contains(query);
        final matchesCat =
            item.category?.name.toLowerCase().contains(query) ?? false;
        if (!matchesTitle && !matchesDesc && !matchesCat) return false;
      }

      final targetDay = DateTime(
        item.dueDateTime.year,
        item.dueDateTime.month,
        item.dueDateTime.day,
      );

      return switch (selectedFilter.value) {
        TaskTimeFilter.today => targetDay == today,
        TaskTimeFilter.upcoming => targetDay.isAfter(today),
        TaskTimeFilter.all => true,
      };
    }).toList();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}
