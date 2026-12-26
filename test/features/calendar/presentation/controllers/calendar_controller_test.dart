import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:uptodo/features/calendar/presentation/controllers/calendar_controller.dart';
import 'package:uptodo/features/tasks/presentation/controllers/home_controller.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  group('CalendarController', () {
    test(
      'builds 7-day Sunday-to-Saturday week and filters tasks per selected day',
      () {
        final fixedNow = DateTime(2026, 2, 11, 9, 30);
        final home = Get.put(HomeController(clock: () => fixedNow));
        final calendar = Get.put(CalendarController(homeController: home));

        expect(calendar.currentWeekDays.length, 7);
        expect(calendar.currentWeekDays.first.weekday, DateTime.sunday);
        expect(calendar.isSelectedToday, isTrue);

        home.addTask(
          title: 'Do math homework',
          dueDateTime: DateTime(2026, 2, 11, 16, 45),
          priority: 1,
        );
        home.addTask(
          title: 'Buy groceries',
          dueDateTime: DateTime(2026, 2, 12, 11, 0),
          priority: 2,
        );

        expect(calendar.hasTasksOn(DateTime(2026, 2, 11)), isTrue);
        expect(calendar.hasTasksOn(DateTime(2026, 2, 13)), isFalse);
        expect(calendar.visibleTasks.length, 1);
        expect(calendar.visibleTasks.first.title, 'Do math homework');

        home.toggleTaskCompletion(home.tasks.last.id);
        expect(calendar.activeTasksForSelectedDate, isEmpty);
        expect(calendar.completedTasksForSelectedDate.length, 1);

        calendar.selectSegment(CalendarTaskSegment.completed);
        expect(calendar.visibleTasks.length, 1);

        calendar.selectDate(DateTime(2026, 2, 12));
        calendar.selectSegment(CalendarTaskSegment.active);
        expect(calendar.isSelectedToday, isFalse);
        expect(calendar.visibleTasks.length, 1);
        expect(calendar.visibleTasks.first.title, 'Buy groceries');

        calendar.shiftWeek(1);
        expect(calendar.selectedDate.value, DateTime(2026, 2, 19));

        calendar.jumpToToday();
        expect(calendar.isSelectedToday, isTrue);
      },
    );
  });
}
