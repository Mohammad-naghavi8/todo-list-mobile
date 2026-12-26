import 'package:get/get.dart';

import '../../features/auth/presentation/bindings/login_binding.dart';
import '../../features/auth/presentation/bindings/register_binding.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/onboarding/presentation/bindings/intro_binding.dart';
import '../../features/onboarding/presentation/bindings/onboarding_binding.dart';
import '../../features/onboarding/presentation/bindings/welcome_binding.dart';
import '../../features/onboarding/presentation/pages/intro_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/onboarding/presentation/pages/welcome_page.dart';
import '../../features/settings/presentation/bindings/settings_binding.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/tasks/domain/entities/task_category.dart';
import '../../features/tasks/presentation/bindings/create_category_binding.dart';
import '../../features/tasks/presentation/bindings/home_binding.dart';
import '../../features/tasks/presentation/bindings/task_detail_binding.dart';
import '../../features/tasks/presentation/pages/create_category_page.dart';
import '../../features/tasks/presentation/pages/home_page.dart';
import '../../features/tasks/presentation/pages/task_detail_page.dart';
import 'app_routes.dart';

abstract final class AppPages {
  static const String initial = AppRoutes.intro;

  static final List<GetPage<dynamic>> routes = [
    GetPage<void>(
      name: AppRoutes.intro,
      page: () => const IntroPage(),
      binding: IntroBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage<void>(
      name: AppRoutes.onboarding,
      page: () => const OnboardingPage(),
      binding: OnboardingBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 280),
    ),
    GetPage<void>(
      name: AppRoutes.welcome,
      page: () => const WelcomePage(),
      binding: WelcomeBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 260),
    ),
    GetPage<void>(
      name: AppRoutes.login,
      page: () => const LoginPage(),
      binding: LoginBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 240),
    ),
    GetPage<void>(
      name: AppRoutes.register,
      page: () => const RegisterPage(),
      binding: RegisterBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 240),
    ),
    GetPage<void>(
      name: AppRoutes.home,
      page: () => const HomePage(),
      binding: HomeBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 260),
    ),
    GetPage<TaskCategory?>(
      name: AppRoutes.createCategory,
      page: () => const CreateCategoryPage(),
      binding: CreateCategoryBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 240),
    ),
    GetPage<void>(
      name: AppRoutes.taskDetail,
      page: () => const TaskDetailPage(),
      binding: TaskDetailBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 240),
    ),
    GetPage<void>(
      name: AppRoutes.settings,
      page: () => const SettingsPage(),
      binding: SettingsBinding(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: const Duration(milliseconds: 240),
    ),
  ];
}
