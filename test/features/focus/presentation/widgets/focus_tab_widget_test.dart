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

  group('UpTodo Focus Mode tab', () {
    testWidgets(
      'switches to Focus tab, selects preset, starts and stops focus',
      (tester) async {
        await tester.pumpWidget(const UpTodoApp(initialRoute: AppRoutes.home));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Focus'));
        await tester.pumpAndSettle();

        expect(find.text('Focus Mode'), findsOneWidget);
        expect(find.text('25:00'), findsOneWidget);

        await tester.tap(find.text('45m'));
        await tester.pumpAndSettle();
        expect(find.text('45:00'), findsOneWidget);

        await tester.tap(find.text('Start Focusing'));
        await tester.pump();
        expect(find.text('Stop Focusing'), findsOneWidget);

        await tester.tap(find.text('Stop Focusing'));
        await tester.pump();
        expect(find.text('Start Focusing'), findsOneWidget);
      },
    );

    testWidgets(
      'renders Overview chart and Applications cleanly on compact viewport',
      (tester) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(const UpTodoApp(initialRoute: AppRoutes.home));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Focus'));
        await tester.pumpAndSettle();

        await tester.scrollUntilVisible(
          find.text('Instagram'),
          250,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.pumpAndSettle();

        expect(find.text('Instagram'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
