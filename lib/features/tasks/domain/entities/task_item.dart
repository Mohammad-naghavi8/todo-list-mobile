import 'task_category.dart';

class SubTaskItem {
  const SubTaskItem({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final bool isCompleted;

  SubTaskItem copyWith({String? title, bool? isCompleted}) {
    return SubTaskItem(
      id: id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

class TaskItem {
  const TaskItem({
    required this.id,
    required this.title,
    this.description = '',
    required this.dueDateTime,
    required this.priority,
    this.category,
    this.isCompleted = false,
    this.subTasks = const <SubTaskItem>[],
  });

  final String id;
  final String title;
  final String description;
  final DateTime dueDateTime;
  final int priority;
  final TaskCategory? category;
  final bool isCompleted;
  final List<SubTaskItem> subTasks;

  TaskItem copyWith({
    String? title,
    String? description,
    DateTime? dueDateTime,
    int? priority,
    TaskCategory? category,
    bool clearCategory = false,
    bool? isCompleted,
    List<SubTaskItem>? subTasks,
  }) {
    return TaskItem(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDateTime: dueDateTime ?? this.dueDateTime,
      priority: priority ?? this.priority,
      category: clearCategory ? null : (category ?? this.category),
      isCompleted: isCompleted ?? this.isCompleted,
      subTasks: subTasks ?? this.subTasks,
    );
  }
}
