// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

class EmptyTasksView extends StatelessWidget {
  const EmptyTasksView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.pageHorizontal,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 210,
              height: 210,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: 0.16),
                      AppColors.surface.withValues(alpha: 0.4),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: const Padding(
                  padding: EdgeInsets.all(20),
                  child: RepaintBoundary(
                    child: CustomPaint(painter: _EmptyChecklistPainter()),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'What do you want to do today?',
              textAlign: TextAlign.center,
              style: AppTypography.screenTitle.copyWith(fontSize: 21),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Tap + to add your tasks',
              textAlign: TextAlign.center,
              style: AppTypography.body.copyWith(
                fontSize: 15,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyChecklistPainter extends CustomPainter {
  const _EmptyChecklistPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final backCard = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.16, h * 0.18, w * 0.56, h * 0.66),
      const Radius.circular(AppRadius.lg),
    );
    canvas.save();
    canvas.translate(w * 0.04, h * 0.02);
    canvas.rotate(-0.08);
    canvas.drawRRect(
      backCard,
      Paint()..color = AppColors.primary.withValues(alpha: 0.22),
    );
    canvas.restore();

    final frontCard = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.22, h * 0.14, w * 0.58, h * 0.70),
      const Radius.circular(AppRadius.lg),
    );
    canvas.drawRRect(frontCard, Paint()..color = AppColors.surfaceElevated);
    canvas.drawRRect(
      frontCard,
      Paint()
        ..color = AppColors.primaryOutline.withValues(alpha: 0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(w * 0.51, h * 0.14),
          width: w * 0.22,
          height: h * 0.08,
        ),
        const Radius.circular(AppRadius.sm),
      ),
      Paint()..color = AppColors.primary,
    );

    for (var i = 0; i < 3; i++) {
      final y = h * (0.31 + i * 0.16);
      final box = Rect.fromLTWH(w * 0.30, y, w * 0.11, w * 0.11);
      final isChecked = i < 2;

      canvas.drawRRect(
        RRect.fromRectAndRadius(box, const Radius.circular(5)),
        Paint()
          ..color = isChecked
              ? AppColors.primary
              : AppColors.borderSubtle.withValues(alpha: 0.9),
      );

      if (isChecked) {
        final check = Path()
          ..moveTo(box.left + box.width * 0.22, box.center.dy)
          ..lineTo(box.left + box.width * 0.44, box.bottom - box.height * 0.24)
          ..lineTo(box.right - box.width * 0.20, box.top + box.height * 0.24);
        canvas.drawPath(
          check,
          Paint()
            ..color = AppColors.textPure
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.2
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round,
        );
      }

      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.46, y + 4, w * (0.26 - i * 0.03), 7),
          const Radius.circular(4),
        ),
        Paint()..color = AppColors.textSecondary.withValues(alpha: 0.5),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.46, y + 16, w * 0.16, 5),
          const Radius.circular(3),
        ),
        Paint()..color = AppColors.textMuted.withValues(alpha: 0.35),
      );
    }

    canvas.drawCircle(
      Offset(w * 0.80, h * 0.72),
      w * 0.09,
      Paint()..color = AppColors.accentCoral,
    );
    final plusPaint = Paint()
      ..color = AppColors.textPure
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.76, h * 0.72),
      Offset(w * 0.84, h * 0.72),
      plusPaint,
    );
    canvas.drawLine(
      Offset(w * 0.80, h * 0.68),
      Offset(w * 0.80, h * 0.76),
      plusPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _EmptyChecklistPainter oldDelegate) => false;
}
