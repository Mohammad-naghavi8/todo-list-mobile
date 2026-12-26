import 'package:get/get.dart';

import '../../../tasks/domain/entities/task_item.dart';
import '../../../tasks/presentation/controllers/home_controller.dart';

enum CalendarTaskSegment { active, completed }

class CalendarController extends GetxController {
  CalendarController({this._homeController});

  final HomeController? _homeController;

  late final Rx<DateTime> selectedDate;
  final Rx<CalendarTaskSegment> selectedSegment =
      CalendarTaskSegment.active.obs;

  HomeController get _home => _homeController ?? Get.find<HomeController>();

  @override
  void onInit() {
    super.onInit();
    final now = _home.now;
    selectedDate = DateTime(now.year, now.month, now.day).obs;
  }

  DateTime get today {
    final now = _home.now;
    return DateTime(now.year, now.month, now.day);
  }

  bool get isSelectedToday => _isSameDay(selectedDate.value, today);

  List<DateTime> get currentWeekDays {
    final date = selectedDate.value;
    final daysFromSunday = date.weekday % 7;
    final sunday = DateTime(date.year, date.month, date.day - daysFromSunday);
    return List<DateTime>.generate(
      7,
      (index) => DateTime(sunday.year, sunday.month, sunday.day + index),
    );
  }

  void selectDate(DateTime date) {
    selectedDate.value = DateTime(date.year, date.month, date.day);
  }

  void shiftWeek(int weekDelta) {
    final date = selectedDate.value;
    selectedDate.value = DateTime(
      date.year,
      date.month,
      date.day + (7 * weekDelta),
    );
  }

  void jumpToToday() {
    selectedDate.value = today;
  }

  void selectSegment(CalendarTaskSegment segment) {
    selectedSegment.value = segment;
  }

  bool hasTasksOn(DateTime day) {
    return _home.tasks.any((item) => _isSameDay(item.dueDateTime, day));
  }

  List<TaskItem> get activeTasksForSelectedDate {
    final target = selectedDate.value;
    return _home.tasks
        .where(
          (item) => !item.isCompleted && _isSameDay(item.dueDateTime, target),
        )
        .toList();
  }

  List<TaskItem> get completedTasksForSelectedDate {
    final target = selectedDate.value;
    return _home.tasks
        .where(
          (item) => item.isCompleted && _isSameDay(item.dueDateTime, target),
        )
        .toList();
  }

  List<TaskItem> get visibleTasks =>
      selectedSegment.value == CalendarTaskSegment.active
      ? activeTasksForSelectedDate
      : completedTasksForSelectedDate;

  DateTime defaultNewTaskDateTime() {
    final now = _home.now;
    final date = selectedDate.value;
    return DateTime(date.year, date.month, date.day, now.hour, now.minute);
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
