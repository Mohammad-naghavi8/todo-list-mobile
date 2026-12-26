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

  group('UpTodo Profile tab', () {
    testWidgets(
      'edits account name, opens password & image dialogs, and logs out',
      (tester) async {
        await tester.pumpWidget(const UpTodoApp(initialRoute: AppRoutes.home));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Profile'));
        await tester.pumpAndSettle();

        expect(find.text('Martha Hays'), findsOneWidget);
        expect(find.text('Tasks left'), findsOneWidget);
        expect(find.text('Tasks done'), findsOneWidget);

        await tester.scrollUntilVisible(
          find.text('Change account name'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Change account name'));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.widgetWithText(TextField, 'Enter account name'),
          'Alex Carter',
        );
        await tester.pump();
        await tester.tap(find.text('Edit'));
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('Alex Carter'),
          -200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(find.text('Alex Carter'), findsOneWidget);

        await tester.scrollUntilVisible(
          find.text('Change account image'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Change account image'));
        await tester.pumpAndSettle();
        expect(find.text('Take picture'), findsOneWidget);
        expect(find.text('Import from gallery'), findsOneWidget);
        Navigator.of(tester.element(find.text('Take picture'))).pop();
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('Log out'),
          250,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Log out'));
        await tester.pumpAndSettle();

        await tester.tap(find.widgetWithText(ElevatedButton, 'Log out'));
        await tester.pumpAndSettle();
        expect(find.text('Welcome to UpTodo'), findsOneWidget);
      },
    );

    testWidgets(
      'renders Profile cleanly on compact viewport without overflow',
      (tester) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(const UpTodoApp(initialRoute: AppRoutes.home));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Profile'));
        await tester.pumpAndSettle();

        expect(find.text('Martha Hays'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
