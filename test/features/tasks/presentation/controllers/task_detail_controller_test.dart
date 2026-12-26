import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:uptodo/features/tasks/domain/entities/task_category.dart';
import 'package:uptodo/features/tasks/presentation/controllers/home_controller.dart';
import 'package:uptodo/features/tasks/presentation/controllers/task_detail_controller.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  group('TaskDetailController', () {
    test('edits task fields, manages sub-tasks, saves, and deletes', () {
      final home = Get.put(HomeController());
      home.addTask(
        title: 'Do math homework',
        description: 'Chapter 2',
        dueDateTime: DateTime(2026, 2, 9, 16, 45),
        priority: 2,
      );
      final created = home.tasks.first;

      final detail = Get.put(TaskDetailController(initialTask: created));

      detail.updateTitleAndDescription(
        title: 'Do physics homework',
        description: 'Chapter 3 & 4',
      );
      detail.updatePriority(5);
      detail.updateCategory(kDefaultTaskCategories.first);
      detail.addSubTask('Solve problem 1');
      expect(detail.task.value!.subTasks.length, 1);

      final subId = detail.task.value!.subTasks.first.id;
      detail.toggleSubTask(subId);
      expect(detail.task.value!.subTasks.first.isCompleted, isTrue);

      detail.saveChanges();
      final saved = home.findTaskById(created.id)!;
      expect(saved.title, 'Do physics homework');
      expect(saved.priority, 5);
      expect(saved.category?.id, kDefaultTaskCategories.first.id);
      expect(saved.subTasks.length, 1);

      detail.deleteTask();
      expect(home.findTaskById(created.id), isNull);
    });
  });
}
