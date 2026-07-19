import 'dart:math';
import 'package:flutter/material.dart';

class LuckyWheel extends StatelessWidget {
  const LuckyWheel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xffF7E8BE),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xffB8860B),
          width: 3,
        ),
      ),
      child: Row(
        children: [

          //---------------------------------------
          // WHEEL
          //---------------------------------------

          Expanded(
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [

                  CustomPaint(
                    size: const Size(360, 360),
                    painter: LuckyWheelPainter(),
                  ),

                  Container(
                    width: 125,
                    height: 125,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xffB91C1C),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      "Q ♥",
                      style: TextStyle(
                        fontSize: 42,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 8,
                    child: Icon(
                      Icons.arrow_drop_down,
                      color: Colors.blue,
                      size: 45,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 25),

          //---------------------------------------
          // BUTTONS
          //---------------------------------------

          SizedBox(
            width: 140,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                actionButton("DOUBLE UP"),

                const SizedBox(height: 12),

                actionButton("CLEAR"),

                const SizedBox(height: 12),

                actionButton("REPEAT"),

                const SizedBox(height: 12),

                actionButton(
                  "BET",
                  color: Colors.brown,
                ),

                const SizedBox(height: 35),

                const TimerCircle(seconds: 10),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget actionButton(
      String text, {
        Color color = Colors.grey,
      }) {
    return SizedBox(
      width: 130,
      height: 48,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
        ),
        onPressed: () {},
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class TimerCircle extends StatelessWidget {
  final int seconds;

  const TimerCircle({
    super.key,
    required this.seconds,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 95,
      height: 95,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.green,
          width: 8,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        "$seconds",
        style: const TextStyle(
          fontSize: 34,
          fontWeight: FontWeight.bold,
          color: Colors.teal,
        ),
      ),
    );
  }
}

class LuckyWheelPainter extends CustomPainter {

  final List<String> values = [
    "J",
    "Q",
    "K",
    "J",
    "Q",
    "K",
    "J",
    "Q",
    "K",
    "J",
    "Q",
    "K"
  ];

  @override
  void paint(Canvas canvas, Size size) {

    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final radius = size.width / 2;

    final paint = Paint()
      ..style = PaintingStyle.fill;

    final border = Paint()
      ..color = const Color(0xffC59D38)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10;

    canvas.drawCircle(
      center,
      radius,
      border,
    );

    double start = -pi / 2;

    final sweep = 2 * pi / 12;

    for (int i = 0; i < 12; i++) {

      paint.color = i.isEven
          ? const Color(0xffC62828)
          : const Color(0xffF5D06B);

      canvas.drawArc(
        Rect.fromCircle(
          center: center,
          radius: radius - 8,
        ),
        start,
        sweep,
        true,
        paint,
      );

      final angle = start + sweep / 2;

      final textPainter = TextPainter(
        text: TextSpan(
          text: values[i],
          style: const TextStyle(
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();

      final dx =
          center.dx + cos(angle) * 125 - textPainter.width / 2;

      final dy =
          center.dy + sin(angle) * 125 - textPainter.height / 2;

      textPainter.paint(
        canvas,
        Offset(dx, dy),
      );

      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}