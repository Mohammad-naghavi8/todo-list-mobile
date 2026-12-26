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

  group('UpTodo Index (Home) flow', () {
    testWidgets(
      'shows empty state, adds task via sheet + dialogs, and completes it',
      (tester) async {
        await tester.pumpWidget(const UpTodoApp(initialRoute: AppRoutes.home));
        await tester.pumpAndSettle();

        expect(find.text('What do you want to do today?'), findsOneWidget);
        expect(find.text('Tap + to add your tasks'), findsOneWidget);

        await tester.tap(find.byTooltip('Add Task'));
        await tester.pumpAndSettle();

        expect(find.text('Add Task'), findsOneWidget);

        await tester.enterText(
          find.widgetWithText(TextField, 'Do math homework'),
          'Do math homework',
        );
        await tester.enterText(
          find.widgetWithText(TextField, 'Description'),
          'Do chapter 2 to 5 for next week',
        );

        await tester.tap(find.byTooltip('Task Priority'));
        await tester.pumpAndSettle();
        expect(find.text('Task Priority'), findsOneWidget);
        await tester.tap(find.text('3'));
        await tester.tap(find.text('Save'));
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Choose Category'));
        await tester.pumpAndSettle();
        expect(find.text('Choose Category'), findsOneWidget);
        await tester.tap(find.text('University'));
        await tester.pump();
        await tester.tap(find.text('Add Category'));
        await tester.pumpAndSettle();

        await tester.tap(find.byTooltip('Save Task'));
        await tester.pumpAndSettle();

        expect(find.text('Do math homework'), findsOneWidget);
        expect(find.text('University'), findsOneWidget);
        expect(find.text('Today'), findsOneWidget);

        await tester.tap(find.byTooltip('Mark as completed'));
        await tester.pumpAndSettle();
        expect(find.text('Completed (1)'), findsOneWidget);

        await tester.tap(find.text('Do math homework'));
        await tester.pumpAndSettle();
        expect(find.text('Task Time'), findsOneWidget);
        expect(find.text('Sub-Tasks (0)'), findsOneWidget);

        await tester.tap(find.byTooltip('Edit Task Title'));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.widgetWithText(TextField, 'Task title'),
          'Updated math homework',
        );
        await tester.tap(find.text('Edit'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Edit Task'));
        await tester.pumpAndSettle();
        expect(find.text('Updated math homework'), findsOneWidget);
      },
    );

    testWidgets('opens date picker then time picker cleanly', (tester) async {
      await tester.pumpWidget(const UpTodoApp(initialRoute: AppRoutes.home));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Add Task'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Choose Date and Time'));
      await tester.pumpAndSettle();
      expect(find.text('Choose Time'), findsOneWidget);

      await tester.tap(find.text('Choose Time'));
      await tester.pumpAndSettle();
      expect(find.text('Choose Time'), findsOneWidget);

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Add Task'), findsOneWidget);
    });

    testWidgets('creates a custom category from Choose Category sheet', (
      tester,
    ) async {
      await tester.pumpWidget(const UpTodoApp(initialRoute: AppRoutes.home));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Add Task'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Choose Category'));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Create New'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Create New'));
      await tester.pumpAndSettle();

      expect(find.text('Create new category'), findsOneWidget);

      await tester.enterText(
        find.widgetWithText(TextField, 'e.g. Family, Reading, Finance'),
        'Family',
      );
      await tester.pump();

      await tester.tap(find.text('Create Category'));
      await tester.pumpAndSettle();

      expect(find.text('Choose Category'), findsOneWidget);
      expect(find.text('Family'), findsOneWidget);
    });

    testWidgets('renders Home cleanly on compact viewport without overflow', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const UpTodoApp(initialRoute: AppRoutes.home));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}
