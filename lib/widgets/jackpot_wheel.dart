import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

class JackpotWheel extends StatefulWidget {
  const JackpotWheel({super.key});

  @override
  State<JackpotWheel> createState() => JackpotWheelState();
}

class JackpotWheelState extends State<JackpotWheel>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _rotation;

  final Random random = Random();

  static const List<String> wheelItems = [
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
    "K",
  ];

  static const int totalSlices = 12;

  static const Duration roundDuration = Duration(minutes: 2);

  Timer? timer;

  Duration remaining = roundDuration;

  bool bettingOpen = true;

  bool spinning = false;

  double currentTurns = 0.0;

  String winnerLetter = "--";

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    );

    _rotation = Tween<double>(
      begin: 0,
      end: 0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutQuart,
      ),
    );

    startRound();
  }

  void startRound() {
    remaining = roundDuration;
    bettingOpen = true;

    timer?.cancel();

    timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (remaining.inSeconds > 0) {
          setState(() {
            remaining -= const Duration(seconds: 1);

            if (remaining.inSeconds <= 10) {
              bettingOpen = false;
            }
          });
        } else {
          timer.cancel();

          spinWheel();
        }
      },
    );
  }

  void spinWheel() {
    if (spinning) return;

    spinning = true;

    final int winnerIndex = random.nextInt(totalSlices);

    // final double slice = 1.0 / totalSlices;
    //
    // // Offset because painter starts at -90° (12 o'clock)
    // const double painterOffset = 0.25; // 90° = 1/4 turn
    //
    // final double targetTurns =
    //     currentTurns +
    //         8 +
    //         (1 - (winnerIndex * slice) - (slice / 2));

    final double slice = 1.0 / totalSlices;

// Painter starts at -90° - 15°
    const double startOffsetTurns = 1 / 24; // 15°

// Center of the winning slice
    final double targetTurns =
        currentTurns +
            8 +
            1 -
            ((winnerIndex + 0.5) * slice) +
            startOffsetTurns;
    _rotation = Tween<double>(
      begin: currentTurns,
      end: targetTurns,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutQuart,
      ),
    );

    currentTurns = targetTurns;

    _controller.clearStatusListeners();

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          spinning = false;
          winnerLetter = wheelItems[winnerIndex];
        });

        print("------------------------");
        print("Winner Index : $winnerIndex");
        print("Winner Letter: ${wheelItems[winnerIndex]}");
        print("------------------------");

        Future.delayed(
          const Duration(seconds: 3),
              () {
            if (mounted) {
              setState(() {
                winnerLetter = "--";
              });

              startRound();
            }
          },
        );
      }
    });

    _controller
      ..reset()
      ..forward();
  }
  @override
  void dispose() {
    timer?.cancel();

    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final minutes =
    remaining.inMinutes.remainder(60).toString().padLeft(2, '0');

    final seconds =
    remaining.inSeconds.remainder(60).toString().padLeft(2, '0');

    return LayoutBuilder(
      builder: (context, constraints) {
        // Space used by button, timer and spacing
        const double topSectionHeight = 110;

        final double wheelSize = min(
          constraints.maxWidth,
          constraints.maxHeight - topSectionHeight,
        ).clamp(220.0, 320.0);

        return Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: bettingOpen ? Colors.green : Colors.red,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                bettingOpen ? "BET OPEN" : "BET CLOSED",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "$minutes : $seconds",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    RotationTransition(
                      turns: _rotation,
                      child: CustomPaint(
                        size: Size(wheelSize, wheelSize),
                        painter: CasinoWheelPainter(),
                      ),
                    ),

                    Container(
                      width: wheelSize * 0.30,
                      height: wheelSize * 0.30,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black,
                        border: Border.all(
                          color: Colors.amber,
                          width: 5,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          winnerLetter,
                          style: TextStyle(
                            color: Colors.amber,
                            fontSize: wheelSize * 0.12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      top: 0,
                      child: CustomPaint(
                        size: const Size(30, 40),
                        painter: PointerPainter(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

}
class CasinoWheelPainter extends CustomPainter {

  static const List<String> labels = [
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
    "K",
  ];

  @override
  void paint(Canvas canvas, Size size) {

    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final radius = size.width / 2;

    const totalSlices = 12;

    final sliceAngle =
        (2 * pi) / totalSlices;

    final fillPaint = Paint()
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = Colors.amber
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = const Color(0xffd4af37)
        ..style = PaintingStyle.fill,
    );

    final wheelRadius = radius - 8;

    for (int i = 0; i < totalSlices; i++) {

      fillPaint.color =
      i.isEven
          ? const Color(0xffd32f2f)
          : const Color(0xff212121);
      // const double startOffset = -pi / 2;

      const double startOffset = -pi / 2 - (pi / 12);

      final startAngle =
          startOffset + (i * sliceAngle);
      // final startAngle =
      //     (-pi / 2) + (i * sliceAngle);

      canvas.drawArc(

        Rect.fromCircle(
          center: center,
          radius: wheelRadius,
        ),

        startAngle,

        sliceAngle,

        true,

        fillPaint,

      );

      canvas.drawArc(

        Rect.fromCircle(
          center: center,
          radius: wheelRadius,
        ),

        startAngle,

        sliceAngle,

        true,

        borderPaint,

      );

      final textAngle =
          startAngle + (sliceAngle / 2);

      final textRadius =
          wheelRadius * 0.72;

      final textOffset = Offset(

        center.dx +
            cos(textAngle) * textRadius,

        center.dy +
            sin(textAngle) * textRadius,

      );

      final tp = TextPainter(

        text: TextSpan(

          text: labels[i],

          style: const TextStyle(

            color: Colors.white,

            fontSize: 26,

            fontWeight: FontWeight.bold,

          ),

        ),

        textDirection: TextDirection.ltr,

      );

      tp.layout();

      canvas.save();

      canvas.translate(
        textOffset.dx,
        textOffset.dy,
      );

      canvas.rotate(
        textAngle + pi / 2,
      );

      tp.paint(
        canvas,
        Offset(
          -tp.width / 2,
          -tp.height / 2,
        ),
      );

      canvas.restore();
    }

    canvas.drawCircle(
      center,
      wheelRadius,
      borderPaint,
    );

    canvas.drawCircle(
      center,
      wheelRadius - 4,
      borderPaint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
class PointerPainter extends CustomPainter {

  @override
  void paint(Canvas canvas, Size size) {

    final paint = Paint()
      ..color = Colors.amber;

    final path = Path();

    path.moveTo(size.width / 2, size.height);

    path.lineTo(0, 0);

    path.lineTo(size.width, 0);

    path.close();

    canvas.drawShadow(
      path,
      Colors.black,
      4,
      true,
    );

    canvas.drawPath(path, paint);

    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
