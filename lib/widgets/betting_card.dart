import 'package:flutter/material.dart';

class BettingCard extends StatefulWidget {

  final String title;
  final String suit;
  final int multiplier;

  const BettingCard({
    super.key,
    required this.title,
    required this.suit,
    required this.multiplier,
  });

  @override
  State<BettingCard> createState() => _BettingCardState();
}

class _BettingCardState extends State<BettingCard> {

  bool hover = false;

  @override
  Widget build(BuildContext context) {

    return MouseRegion(

      onEnter: (_) {

        setState(() {

          hover = true;

        });

      },

      onExit: (_) {

        setState(() {

          hover = false;

        });

      },

      child: AnimatedContainer(

        duration: const Duration(milliseconds: 180),

        transform: Matrix4.identity()
          ..scale(hover ? 1.05 : 1.0),

        decoration: BoxDecoration(

          color: hover
              ? Colors.orange.shade700
              : const Color(0xff232838),

          borderRadius: BorderRadius.circular(18),

          border: Border.all(

            color: hover
                ? Colors.orange
                : Colors.white12,

          ),

          boxShadow: [

            if (hover)

              BoxShadow(

                color: Colors.orange.withOpacity(.35),

                blurRadius: 20,

              )

          ],

        ),

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Text(

              widget.suit,

              style: const TextStyle(

                fontSize: 34,

              ),

            ),

            const SizedBox(height: 10),

            Text(

              widget.title,

              style: const TextStyle(

                fontSize: 26,

                fontWeight: FontWeight.bold,

              ),

            ),

            const SizedBox(height: 10),

            Container(

              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 5,
              ),

              decoration: BoxDecoration(

                color: Colors.black26,

                borderRadius: BorderRadius.circular(30),

              ),

              child: Text(

                "${widget.multiplier}x",

                style: const TextStyle(

                  fontWeight: FontWeight.bold,

                ),

              ),

            )

          ],

        ),

      ),

    );

  }

}