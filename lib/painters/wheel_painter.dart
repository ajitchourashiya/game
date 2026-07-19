import 'dart:math';
import 'package:flutter/material.dart';

class WheelPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final outerRadius = size.width * .48;
    final innerRadius = size.width * .40;

    //-----------------------------------------
    // GOLD OUTER CIRCLE
    //-----------------------------------------

    final goldPaint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xffFFF3A0),
          Color(0xffF4C542),
          Color(0xffC98918),
        ],
      ).createShader(
        Rect.fromCircle(center: center, radius: outerRadius),
      );

    canvas.drawCircle(center, outerRadius, goldPaint);

    //-----------------------------------------
    // INNER GOLD RING
    //-----------------------------------------

    final ringPaint = Paint()
      ..color = const Color(0xffF8D46B);

    canvas.drawCircle(center, outerRadius - 12, ringPaint);

    //-----------------------------------------
    // RED DISC
    //-----------------------------------------

    final redPaint = Paint()
      ..color = const Color(0xffC61E24);

    canvas.drawCircle(center, innerRadius, redPaint);

    //-----------------------------------------
    // 12 SEGMENTS
    //-----------------------------------------

    final slicePaint = Paint();

    final rect = Rect.fromCircle(
      center: center,
      radius: innerRadius,
    );

    const slices = 12;

    final sweep = 2 * pi / slices;

    for (int i = 0; i < slices; i++) {
      slicePaint.color = i.isEven
          ? const Color(0xffA50F18)
          : const Color(0xffD72A2F);

      canvas.drawArc(
        rect,
        -pi / 2 + sweep * i,
        sweep,
        true,
        slicePaint,
      );
    }

    //-----------------------------------------
    // CENTER CIRCLE
    //-----------------------------------------

    final centerPaint = Paint()
      ..shader = const RadialGradient(
        colors: [
          Color(0xffF1464A),
          Color(0xffA70C15),
        ],
      ).createShader(
        Rect.fromCircle(
          center: center,
          radius: 70,
        ),
      );

    canvas.drawCircle(
      center,
      70,
      centerPaint,
    );

    //-----------------------------------------
    // GOLD BORDER
    //-----------------------------------------

    final border = Paint()
      ..color = const Color(0xff8A5B00)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;

    canvas.drawCircle(center, outerRadius, border);

    //-----------------------------------------
    // DECORATIVE DOTS
    //-----------------------------------------

    final dotPaint = Paint()
      ..color = const Color(0xffE8C65A);

    for (int i = 0; i < 72; i++) {
      final angle = i * (2 * pi / 72);

      final x = center.dx + cos(angle) * (outerRadius - 6);
      final y = center.dy + sin(angle) * (outerRadius - 6);

      canvas.drawCircle(
        Offset(x, y),
        2,
        dotPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}