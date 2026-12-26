// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:uptodo/app/app.dart';
import 'package:uptodo/app/router/app_routes.dart';

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(Get.reset);

  group('UpTodo Calendar tab', () {
    testWidgets(
      'switches to Calendar tab, adds task, and toggles Completed segment',
      (tester) async {
        await tester.pumpWidget(const UpTodoApp(initialRoute: AppRoutes.home));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Calendar'));
        await tester.pumpAndSettle();

        expect(find.text('No tasks scheduled for this day'), findsOneWidget);

        await tester.tap(find.byTooltip('Add Task'));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.widgetWithText(TextField, 'Do math homework'),
          'Team standup',
        );
        await tester.pump();
        await tester.tap(find.byTooltip('Save Task'));
        await tester.pumpAndSettle();

        expect(find.text('Team standup'), findsOneWidget);
        expect(find.text('Today (1)'), findsOneWidget);

        await tester.tap(find.byTooltip('Mark as completed'));
        await tester.pumpAndSettle();

        expect(find.text('Completed (1)'), findsOneWidget);
        await tester.tap(find.text('Completed (1)'));
        await tester.pumpAndSettle();
        expect(find.text('Team standup'), findsOneWidget);
      },
    );

    testWidgets('navigates weeks and renders cleanly on compact viewport', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const UpTodoApp(initialRoute: AppRoutes.home));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Calendar'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Next week'));
      await tester.pumpAndSettle();

      expect(find.text('Today'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
