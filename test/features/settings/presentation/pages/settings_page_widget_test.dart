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

  group('UpTodo Settings screen', () {
    testWidgets(
      'opens Settings from Profile and updates color, typography, language, and calendar sync',
      (tester) async {
        await tester.pumpWidget(const UpTodoApp(initialRoute: AppRoutes.home));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Profile'));
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('App Settings'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('App Settings'));
        await tester.pumpAndSettle();

        expect(find.text('Settings'), findsOneWidget);

        await tester.tap(find.text('Change app color'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Emerald'));
        await tester.pumpAndSettle();
        expect(find.text('Emerald'), findsOneWidget);

        await tester.tap(find.text('Change app typography'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Comfortable'));
        await tester.pumpAndSettle();
        expect(find.text('Comfortable'), findsOneWidget);

        await tester.tap(find.text('Change app language'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('فارسی'));
        await tester.pumpAndSettle();
        expect(find.text('فارسی'), findsOneWidget);

        await tester.scrollUntilVisible(
          find.text('Import from Google Calendar'),
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Import from Google Calendar'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Connect & Import'));
        await tester.pumpAndSettle();
        expect(find.text('Connected'), findsOneWidget);
      },
    );

    testWidgets(
      'renders Settings cleanly on compact viewport without overflow',
      (tester) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          const UpTodoApp(initialRoute: AppRoutes.settings),
        );
        await tester.pumpAndSettle();

        expect(find.text('Settings'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
