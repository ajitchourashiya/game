import 'package:flutter/material.dart';

class PokerCard extends StatelessWidget {
  final String value;
  final String suit;
  final Color color;

  const PokerCard({
    super.key,
    required this.value,
    required this.suit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Container(
          width: 70,
          height: 90,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.black26),
            boxShadow: const [
              BoxShadow(
                blurRadius: 4,
                color: Colors.black26,
              )
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  value,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                Text(
                  suit,
                  style: TextStyle(
                    color: color,
                    fontSize: 16,
                  ),
                ),

                const Spacer(),

                Center(
                  child: Text(
                    suit,
                    style: TextStyle(
                      color: color,
                      fontSize: 32,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 5),

        Container(
          width: 70,
          height: 28,
          decoration: BoxDecoration(
            color: const Color(0xffC51E24),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Center(
            child: Text(
              "PLAY",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}