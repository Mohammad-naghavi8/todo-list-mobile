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

  group('UpTodo Intro, Onboarding & Welcome flow', () {
    testWidgets('renders Intro screen and transitions to Onboarding', (
      tester,
    ) async {
      await tester.pumpWidget(const UpTodoApp());

      expect(find.text('UpTodo'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 1700));
      await tester.pumpAndSettle();

      expect(find.text('Manage your tasks'), findsOneWidget);
      expect(
        find.text(
          'You can easily manage all of your daily tasks in UpTodo for free',
        ),
        findsOneWidget,
      );
    });

    testWidgets(
      'navigates through all 3 onboarding slides with corrected copy to Welcome',
      (tester) async {
        await tester.pumpWidget(
          const UpTodoApp(initialRoute: AppRoutes.onboarding),
        );
        await tester.pumpAndSettle();

        expect(find.text('Manage your tasks'), findsOneWidget);
        expect(find.text('NEXT'), findsOneWidget);

        await tester.tap(find.text('NEXT'));
        await tester.pumpAndSettle();
        expect(find.text('Create daily routine'), findsOneWidget);

        await tester.tap(find.text('NEXT'));
        await tester.pumpAndSettle();
        expect(find.text('Organize your tasks'), findsOneWidget);
        expect(find.text('GET STARTED'), findsOneWidget);

        await tester.tap(find.text('BACK'));
        await tester.pumpAndSettle();
        expect(find.text('Create daily routine'), findsOneWidget);

        await tester.tap(find.text('NEXT'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('GET STARTED'));
        await tester.pumpAndSettle();

        expect(find.text('Welcome to UpTodo'), findsOneWidget);
        expect(find.text('LOGIN'), findsOneWidget);
        expect(find.text('CREATE ACCOUNT'), findsOneWidget);
      },
    );

    testWidgets(
      'SKIP jumps directly to Welcome and back returns to Onboarding',
      (tester) async {
        await tester.pumpWidget(
          const UpTodoApp(initialRoute: AppRoutes.onboarding),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('SKIP'));
        await tester.pumpAndSettle();

        expect(find.text('Welcome to UpTodo'), findsOneWidget);

        await tester.tap(find.byTooltip('Back'));
        await tester.pumpAndSettle();

        expect(find.text('Manage your tasks'), findsOneWidget);
      },
    );

    testWidgets(
      'renders cleanly without overflow on compact screens and large text scale',
      (tester) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          const MediaQuery(
            data: MediaQueryData(
              size: Size(320, 568),
              textScaler: TextScaler.linear(1.6),
            ),
            child: UpTodoApp(initialRoute: AppRoutes.onboarding),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);

        await tester.tap(find.text('SKIP'));
        await tester.pumpAndSettle();

        expect(find.text('Welcome to UpTodo'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
