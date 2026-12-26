import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:uptodo/features/tasks/domain/entities/task_category.dart';
import 'package:uptodo/features/tasks/presentation/controllers/create_category_controller.dart';
import 'package:uptodo/features/tasks/presentation/controllers/home_controller.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  group('CreateCategoryController', () {
    test('updates name, icon, color and registers created category in HomeController', () {
      final homeController = Get.put(HomeController());
      final initialCount = homeController.categories.length;

      TaskCategory? created;
      final controller = Get.put(
        CreateCategoryController(onCreated: (cat) => created = cat),
      );

      expect(controller.canSubmit, isFalse);

      controller.nameController.text = '  Family  ';
      controller.selectIcon(TaskCategoryIcon.home);
      controller.selectColor(kCategoryColorPalette[2]);

      expect(controller.canSubmit, isTrue);
      controller.submit();

      expect(created, isNotNull);
      expect(created!.name, 'Family');
      expect(created!.icon, TaskCategoryIcon.home);
      expect(created!.colorValue, kCategoryColorPalette[2]);
      expect(homeController.categories.length, initialCount + 1);
    });
  });
}
