import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class FocusTimerRing extends StatelessWidget {
  const FocusTimerRing({
    super.key,
    required this.progress,
    required this.timeText,
    required this.isFocusing,
    this.size = 204,
  });

  final double progress;
  final String timeText;
  final bool isFocusing;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          RepaintBoundary(
            child: CustomPaint(
              size: Size.square(size),
              painter: _FocusRingPainter(
                progress: progress,
                isFocusing: isFocusing,
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                timeText,
                style: AppTypography.brandWordmark.copyWith(
                  fontSize: 38,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                isFocusing ? 'Focusing...' : 'Ready to focus',
                style: AppTypography.body.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isFocusing
                      ? AppColors.primarySoft
                      : AppColors.textMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FocusRingPainter extends CustomPainter {
  const _FocusRingPainter({required this.progress, required this.isFocusing});

  final double progress;
  final bool isFocusing;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 11.0;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    if (isFocusing) {
      canvas.drawCircle(
        center,
        radius * 0.88,
        Paint()
          ..shader = const RadialGradient(
            colors: [AppColors.primaryGlow, Colors.transparent],
          ).createShader(Rect.fromCircle(center: center, radius: radius)),
      );
    }

    final trackPaint = Paint()
      ..color = AppColors.borderSubtle.withValues(alpha: 0.75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    final sweepAngle =
        2 * math.pi * (isFocusing ? math.max(progress, 0.03) : 0);
    if (sweepAngle <= 0) return;

    final rect = Rect.fromCircle(center: center, radius: radius);
    final activePaint = Paint()
      ..shader = const SweepGradient(
        startAngle: -math.pi / 2,
        endAngle: 3 * math.pi / 2,
        colors: [AppColors.primary, AppColors.primarySoft, AppColors.primary],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, -math.pi / 2, sweepAngle, false, activePaint);
  }

  @override
  bool shouldRepaint(covariant _FocusRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.isFocusing != isFocusing;
  }
}
