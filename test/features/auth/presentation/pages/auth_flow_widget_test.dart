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

  group('UpTodo Login, Register & Fingerprint UI', () {
    testWidgets('navigates from Welcome to Login and switches to Register', (
      tester,
    ) async {
      await tester.pumpWidget(const UpTodoApp(initialRoute: AppRoutes.welcome));
      await tester.pumpAndSettle();

      await tester.tap(find.text('LOGIN'));
      await tester.pumpAndSettle();

      expect(find.text('Login'), findsNWidgets(2));
      expect(find.text('Google'), findsOneWidget);
      expect(find.text('Apple'), findsOneWidget);

      await tester.ensureVisible(find.text('Register'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Register'));
      await tester.pumpAndSettle();

      expect(find.text('Confirm Password'), findsOneWidget);
      expect(find.text('Google'), findsOneWidget);
    });

    testWidgets('opens Fingerprint sheet and shows error on failed scan', (
      tester,
    ) async {
      await tester.pumpWidget(const UpTodoApp(initialRoute: AppRoutes.login));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Fingerprint Login'));
      await tester.pumpAndSettle();

      expect(
        find.text(
          'Please hold your finger at the fingerprint scanner to verify your identity',
        ),
        findsOneWidget,
      );

      final sheetFingerprint = find
          .descendant(
            of: find.byType(BottomSheet),
            matching: find.byIcon(Icons.fingerprint),
          )
          .first;
      await tester.tap(sheetFingerprint);
      await tester.pumpAndSettle();

      expect(
        find.text('Your fingerprint did not match. Please try again.'),
        findsOneWidget,
      );

      await tester.tap(find.text('Use Password'));
      await tester.pumpAndSettle();
      expect(find.byType(BottomSheet), findsNothing);
    });

    testWidgets('renders Login and Register cleanly on compact viewport', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const UpTodoApp(initialRoute: AppRoutes.login));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(
        const UpTodoApp(initialRoute: AppRoutes.register),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}
