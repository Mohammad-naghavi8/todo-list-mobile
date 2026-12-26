import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:uptodo/features/tasks/domain/entities/task_category.dart';
import 'package:uptodo/features/tasks/domain/formatters/task_date_formatter.dart';
import 'package:uptodo/features/tasks/presentation/controllers/home_controller.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  final fixedNow = DateTime(2026, 2, 9, 10, 0);

  group('TaskDateFormatter', () {
    test('formats today, tomorrow, yesterday, and arbitrary dates', () {
      expect(
        TaskDateFormatter.formatDueLabel(
          DateTime(2026, 2, 9, 16, 45),
          now: fixedNow,
        ),
        'Today At 16:45',
      );
      expect(
        TaskDateFormatter.formatDueLabel(
          DateTime(2026, 2, 10, 8, 5),
          now: fixedNow,
        ),
        'Tomorrow At 08:05',
      );
      expect(
        TaskDateFormatter.formatDueLabel(
          DateTime(2026, 2, 8, 19, 0),
          now: fixedNow,
        ),
        'Yesterday At 19:00',
      );
      expect(
        TaskDateFormatter.formatDueLabel(
          DateTime(2026, 3, 14, 9, 30),
          now: fixedNow,
        ),
        'Mar 14 At 09:30',
      );
    });
  });

  group('HomeController', () {
    test('adds, completes, filters, searches, and removes tasks', () {
      final controller = Get.put(HomeController(clock: () => fixedNow));

      controller.addTask(
        title: 'Do math homework',
        description: 'Chapter 2 to 5',
        dueDateTime: DateTime(2026, 2, 9, 16, 45),
        priority: 3,
        category: kDefaultTaskCategories.first,
      );
      controller.addTask(
        title: 'Tack out dogs',
        dueDateTime: DateTime(2026, 2, 9, 18, 20),
        priority: 1,
      );

      expect(controller.activeTasks.length, 2);
      expect(controller.completedTasks, isEmpty);

      controller.togglePrioritySort();
      expect(controller.activeTasks.first.priority, 1);

      controller.updateSearchQuery('math');
      expect(controller.activeTasks.length, 1);
      expect(controller.activeTasks.first.title, 'Do math homework');

      controller.clearSearch();
      final taskId = controller.activeTasks.first.id;
      controller.toggleTaskCompletion(taskId);
      expect(controller.activeTasks.length, 1);
      expect(controller.completedTasks.length, 1);

      final removed = controller.removeTask(taskId);
      expect(removed, isNotNull);
      expect(controller.completedTasks, isEmpty);
    });
  });
}
