import 'package:get/get.dart';

import '../../../calendar/presentation/controllers/calendar_controller.dart';
import '../../../focus/presentation/controllers/focus_controller.dart';
import '../../../profile/presentation/controllers/profile_controller.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(HomeController.new);
    Get.lazyPut<CalendarController>(CalendarController.new);
    Get.lazyPut<FocusController>(FocusController.new);
    Get.lazyPut<ProfileController>(ProfileController.new);
  }
}
