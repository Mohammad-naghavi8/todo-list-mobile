import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../domain/entities/onboarding_slide.dart';

class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({
    super.key,
    required this.type,
    this.maxDimension = 240,
  });

  final OnboardingIllustrationType type;
  final double maxDimension;

  @override
  Widget build(BuildContext context) {
    final painter = switch (type) {
      OnboardingIllustrationType.manageTasks => const _ManageTasksPainter(),
      OnboardingIllustrationType.dailyRoutine => const _DailyRoutinePainter(),
      OnboardingIllustrationType.organizeTasks => const _OrganizeTasksPainter(),
    };

    return Semantics(
      excludeSemantics: true,
      child: SizedBox(
        width: maxDimension,
        height: maxDimension,
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [
                AppColors.primary.withValues(alpha: 0.16),
                AppColors.surface.withValues(alpha: 0.45),
                Colors.transparent,
              ],
              stops: const [0.0, 0.62, 1.0],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: RepaintBoundary(child: CustomPaint(painter: painter)),
          ),
        ),
      ),
    );
  }
}

class _ManageTasksPainter extends CustomPainter {
  const _ManageTasksPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    canvas.drawCircle(
      Offset(w * 0.5, h * 0.54),
      w * 0.28,
      Paint()..color = AppColors.accentPeach.withValues(alpha: 0.22),
    );

    _drawAlarmClock(
      canvas,
      center: Offset(w * 0.24, h * 0.30),
      radius: w * 0.105,
      rimColor: AppColors.primarySoft,
      accentColor: AppColors.accentCoral,
      hourAngle: -math.pi / 3,
      minuteAngle: math.pi / 5,
    );
    _drawAlarmClock(
      canvas,
      center: Offset(w * 0.50, h * 0.18),
      radius: w * 0.115,
      rimColor: AppColors.accentCoral,
      accentColor: AppColors.primary,
      hourAngle: -math.pi * 0.75,
      minuteAngle: -math.pi / 4,
    );
    _drawAlarmClock(
      canvas,
      center: Offset(w * 0.76, h * 0.30),
      radius: w * 0.105,
      rimColor: AppColors.accentSky,
      accentColor: AppColors.primary,
      hourAngle: math.pi / 4,
      minuteAngle: -math.pi / 2,
    );

    final deskRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.14, h * 0.72, w * 0.72, h * 0.055),
      const Radius.circular(AppRadius.sm),
    );
    canvas.drawRRect(deskRect, Paint()..color = AppColors.accentIndigo);

    final legPaint = Paint()
      ..color = AppColors.borderSubtle
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.22, h * 0.775),
      Offset(w * 0.22, h * 0.90),
      legPaint,
    );
    canvas.drawLine(
      Offset(w * 0.78, h * 0.775),
      Offset(w * 0.78, h * 0.90),
      legPaint,
    );

    final cardRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.31, h * 0.44, w * 0.38, h * 0.28),
      const Radius.circular(AppRadius.md),
    );
    canvas.drawRRect(cardRect, Paint()..color = AppColors.surfaceElevated);
    canvas.drawRRect(
      cardRect,
      Paint()
        ..color = AppColors.primaryOutline.withValues(alpha: 0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    for (var i = 0; i < 3; i++) {
      final y = h * (0.505 + i * 0.072);
      canvas.drawCircle(
        Offset(w * 0.375, y),
        w * 0.022,
        Paint()..color = i == 0 ? AppColors.primary : AppColors.accentCoral,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.42, y - 3, w * (0.21 - i * 0.03), 6),
          const Radius.circular(3),
        ),
        Paint()..color = AppColors.textSecondary.withValues(alpha: 0.5),
      );
    }

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.18, h * 0.635, w * 0.075, h * 0.085),
        const Radius.circular(4),
      ),
      Paint()..color = AppColors.accentCoral,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.72, h * 0.63, w * 0.11, h * 0.09),
        const Radius.circular(4),
      ),
      Paint()..color = AppColors.accentSky,
    );
  }

  void _drawAlarmClock(
    Canvas canvas, {
    required Offset center,
    required double radius,
    required Color rimColor,
    required Color accentColor,
    required double hourAngle,
    required double minuteAngle,
  }) {
    final bellPaint = Paint()..color = rimColor;
    canvas.drawCircle(
      center + Offset(-radius * 0.72, -radius * 0.82),
      radius * 0.34,
      bellPaint,
    );
    canvas.drawCircle(
      center + Offset(radius * 0.72, -radius * 0.82),
      radius * 0.34,
      bellPaint,
    );

    canvas.drawCircle(center, radius, Paint()..color = rimColor);
    canvas.drawCircle(
      center,
      radius * 0.76,
      Paint()..color = AppColors.textPure,
    );

    final handPaint = Paint()
      ..color = AppColors.background
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      center,
      center + Offset(math.cos(hourAngle), math.sin(hourAngle)) * radius * 0.42,
      handPaint,
    );
    canvas.drawLine(
      center,
      center +
          Offset(math.cos(minuteAngle), math.sin(minuteAngle)) * radius * 0.56,
      handPaint..color = accentColor,
    );
    canvas.drawCircle(center, 2.2, Paint()..color = AppColors.background);
  }

  @override
  bool shouldRepaint(covariant _ManageTasksPainter oldDelegate) => false;
}

class _DailyRoutinePainter extends CustomPainter {
  const _DailyRoutinePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final standPaint = Paint()
      ..color = AppColors.accentSky.withValues(alpha: 0.55)
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.42, h * 0.68),
      Offset(w * 0.32, h * 0.90),
      standPaint,
    );
    canvas.drawLine(
      Offset(w * 0.58, h * 0.68),
      Offset(w * 0.68, h * 0.90),
      standPaint,
    );
    canvas.drawLine(
      Offset(w * 0.50, h * 0.68),
      Offset(w * 0.50, h * 0.87),
      standPaint,
    );

    final sparklePaint = Paint()
      ..color = AppColors.accentPeach
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.50, h * 0.08),
      Offset(w * 0.50, h * 0.14),
      sparklePaint,
    );
    canvas.drawLine(
      Offset(w * 0.38, h * 0.12),
      Offset(w * 0.42, h * 0.17),
      sparklePaint,
    );
    canvas.drawLine(
      Offset(w * 0.62, h * 0.12),
      Offset(w * 0.58, h * 0.17),
      sparklePaint,
    );

    final boardRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.13, h * 0.24, w * 0.74, h * 0.48),
      const Radius.circular(AppRadius.lg),
    );
    canvas.drawRRect(boardRect, Paint()..color = AppColors.surfaceElevated);
    canvas.drawRRect(
      boardRect,
      Paint()
        ..color = AppColors.primaryOutline.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );

    final headerRect = RRect.fromRectAndCorners(
      Rect.fromLTWH(w * 0.13, h * 0.24, w * 0.74, h * 0.10),
      topLeft: const Radius.circular(AppRadius.lg),
      topRight: const Radius.circular(AppRadius.lg),
    );
    canvas.drawRRect(headerRect, Paint()..color = AppColors.primary);

    const cols = 4;
    const rows = 3;
    final cellW = w * 0.125;
    final cellH = h * 0.085;
    final startX = w * 0.195;
    final startY = h * 0.385;
    final gapX = w * 0.036;
    final gapY = h * 0.032;

    const checkedCells = {1, 4, 6, 9};
    for (var r = 0; r < rows; r++) {
      for (var c = 0; c < cols; c++) {
        final idx = r * cols + c;
        final rect = Rect.fromLTWH(
          startX + c * (cellW + gapX),
          startY + r * (cellH + gapY),
          cellW,
          cellH,
        );
        final isChecked = checkedCells.contains(idx);
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, const Radius.circular(6)),
          Paint()
            ..color = isChecked
                ? AppColors.primary.withValues(alpha: 0.28)
                : AppColors.accentPeach.withValues(alpha: 0.22),
        );

        if (isChecked) {
          final check = Path()
            ..moveTo(rect.left + rect.width * 0.25, rect.center.dy)
            ..lineTo(
              rect.left + rect.width * 0.44,
              rect.bottom - rect.height * 0.26,
            )
            ..lineTo(
              rect.right - rect.width * 0.22,
              rect.top + rect.height * 0.26,
            );
          canvas.drawPath(
            check,
            Paint()
              ..color = AppColors.primary
              ..style = PaintingStyle.stroke
              ..strokeWidth = 2.4
              ..strokeCap = StrokeCap.round
              ..strokeJoin = StrokeJoin.round,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DailyRoutinePainter oldDelegate) => false;
}

class _OrganizeTasksPainter extends CustomPainter {
  const _OrganizeTasksPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.18, h * 0.56),
        width: w * 0.16,
        height: h * 0.22,
      ),
      Paint()..color = AppColors.accentPeach.withValues(alpha: 0.26),
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w * 0.83, h * 0.46),
        width: w * 0.14,
        height: h * 0.20,
      ),
      Paint()..color = AppColors.primarySoft.withValues(alpha: 0.22),
    );

    final boardRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.20, h * 0.17, w * 0.60, h * 0.64),
      const Radius.circular(AppRadius.lg),
    );
    canvas.drawRRect(boardRect, Paint()..color = AppColors.surfaceElevated);
    canvas.drawRRect(
      boardRect,
      Paint()
        ..color = AppColors.primaryOutline.withValues(alpha: 0.72)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );

    for (final xFactor in [0.32, 0.50, 0.68]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(w * xFactor, h * 0.17),
            width: w * 0.055,
            height: h * 0.09,
          ),
          const Radius.circular(AppRadius.sm),
        ),
        Paint()..color = AppColors.primary,
      );
    }

    final rowColors = [
      AppColors.accentCoral,
      AppColors.primary,
      AppColors.accentSky,
      AppColors.accentPeach,
    ];
    for (var i = 0; i < rowColors.length; i++) {
      final y = h * (0.29 + i * 0.125);
      final isDone = i < 3;

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.26, y, w * 0.12, h * 0.055),
          const Radius.circular(6),
        ),
        Paint()..color = rowColors[i].withValues(alpha: 0.85),
      );

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.41, y + h * 0.015, w * 0.22, h * 0.028),
          const Radius.circular(4),
        ),
        Paint()..color = AppColors.textSecondary.withValues(alpha: 0.55),
      );

      final box = Rect.fromLTWH(w * 0.67, y + h * 0.004, w * 0.07, w * 0.07);
      canvas.drawRRect(
        RRect.fromRectAndRadius(box, const Radius.circular(4)),
        Paint()..color = isDone ? AppColors.primary : AppColors.borderSubtle,
      );

      if (isDone) {
        final check = Path()
          ..moveTo(box.left + box.width * 0.24, box.center.dy)
          ..lineTo(box.left + box.width * 0.44, box.bottom - box.height * 0.25)
          ..lineTo(box.right - box.width * 0.22, box.top + box.height * 0.25);
        canvas.drawPath(
          check,
          Paint()
            ..color = AppColors.textPure
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _OrganizeTasksPainter oldDelegate) => false;
}
