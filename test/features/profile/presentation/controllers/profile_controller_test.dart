import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:uptodo/features/profile/presentation/controllers/profile_controller.dart';
import 'package:uptodo/features/tasks/presentation/controllers/home_controller.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  group('ProfileController', () {
    test('tracks live task counts, updates account name, password, avatar, and logout', () {
      var loggedOut = false;
      final home = Get.put(HomeController());
      final profile = Get.put(
        ProfileController(
          homeController: home,
          onLogout: () => loggedOut = true,
        ),
      );

      home.addTask(
        title: 'Task 1',
        dueDateTime: DateTime(2026, 2, 10, 9, 0),
        priority: 1,
      );
      home.addTask(
        title: 'Task 2',
        dueDateTime: DateTime(2026, 2, 10, 10, 0),
        priority: 2,
      );
      home.toggleTaskCompletion(home.tasks.first.id);

      expect(profile.tasksLeftCount, 1);
      expect(profile.tasksDoneCount, 1);

      expect(profile.updateAccountName('A'), isNotNull);
      expect(profile.updateAccountName('Rayane Black'), isNull);
      expect(profile.accountName.value, 'Rayane Black');
      expect(profile.initials, 'RB');

      expect(
        profile.updatePassword(oldPassword: '', newPassword: 'newpassword'),
        isNotNull,
      );
      expect(
        profile.updatePassword(oldPassword: 'old123', newPassword: '123'),
        isNotNull,
      );
      expect(
        profile.updatePassword(oldPassword: 'secret1', newPassword: 'secret1'),
        isNotNull,
      );
      expect(
        profile.updatePassword(oldPassword: 'secret1', newPassword: 'secret2'),
        isNull,
      );

      profile.selectAvatar(2);
      expect(profile.selectedAvatarIndex.value, 2);

      profile.logout();
      expect(loggedOut, isTrue);
    });
  });
}
