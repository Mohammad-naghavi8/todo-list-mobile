// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class UpTodoLogoMark extends StatelessWidget {
  const UpTodoLogoMark({super.key, this.size = 96, this.showGlow = true});

  final double size;
  final bool showGlow;

  @override
  Widget build(BuildContext context) {
    final mark = SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: const _UpTodoLogoPainter()),
    );

    if (!showGlow) {
      return mark;
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryGlow,
            blurRadius: size * 0.55,
            spreadRadius: size * 0.04,
          ),
        ],
      ),
      child: mark,
    );
  }
}

class _UpTodoLogoPainter extends CustomPainter {
  const _UpTodoLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = size.width * 0.095;
    final inset = strokeWidth * 0.85;
    final boxRect = Rect.fromLTWH(
      inset,
      inset,
      size.width - inset * 2,
      size.height - inset * 2,
    );
    final cornerRadius = Radius.circular(size.width * 0.22);

    final boxPaint = Paint()
      ..color = AppColors.primarySoft
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final rrect = RRect.fromRectAndRadius(boxRect, cornerRadius);
    canvas.save();
    final clipPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addRect(
        Rect.fromLTWH(
          size.width * 0.68,
          0,
          size.width * 0.35,
          size.height * 0.38,
        ),
      )
      ..fillType = PathFillType.evenOdd;
    canvas.clipPath(clipPath);
    canvas.drawRRect(rrect, boxPaint);
    canvas.restore();

    final checkPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth * 1.1
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final checkPath = Path()
      ..moveTo(size.width * 0.29, size.height * 0.51)
      ..lineTo(size.width * 0.46, size.height * 0.67)
      ..lineTo(size.width * 0.86, size.height * 0.22);

    canvas.drawPath(checkPath, checkPaint);
  }

  @override
  bool shouldRepaint(covariant _UpTodoLogoPainter oldDelegate) => false;
}
