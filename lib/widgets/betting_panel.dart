import 'package:flutter/material.dart';
import 'package:game/widgets/pocker_card.dart';


class BettingPanel extends StatelessWidget {
  const BettingPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xffF4D98A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xff8B5A2B),
          width: 3,
        ),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(3, 3),
          ),
        ],
      ),
      child: Column(
        children: [

          /// HEADER
          Row(
            children: [
              _drawTimeCard(),

              const SizedBox(width: 10),

              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    SuitHeader(
                      title: "All Hearts",
                      suit: "♥",
                      color: Colors.red,
                    ),
                    SuitHeader(
                      title: "All Spades",
                      suit: "♠",
                      color: Colors.black,
                    ),
                    SuitHeader(
                      title: "All Diamonds",
                      suit: "♦",
                      color: Colors.red,
                    ),
                    SuitHeader(
                      title: "All Clubs",
                      suit: "♣",
                      color: Colors.black,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          _buildRow(
            title: "All Jacks",
            value: "J",
          ),

          const SizedBox(height: 18),

          _buildRow(
            title: "All Queens",
            value: "Q",
          ),

          const SizedBox(height: 18),

          _buildRow(
            title: "All Kings",
            value: "K",
          ),
        ],
      ),
    );
  }

  Widget _buildRow({
    required String title,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        SideCategoryCard(
          title: title,
          value: value,
        ),

        const SizedBox(width: 18),

        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              PokerCard(
                value: value,
                suit: "♥",
                color: Colors.red,
              ),

              PokerCard(
                value: value,
                suit: "♠",
                color: Colors.black,
              ),

              PokerCard(
                value: value,
                suit: "♦",
                color: Colors.red,
              ),

              PokerCard(
                value: value,
                suit: "♣",
                color: Colors.black,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _drawTimeCard() {
    return Container(
      width: 110,
      height: 70,
      decoration: BoxDecoration(
        color: const Color(0xffF7E4AE),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xff9B6B35),
        ),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "DRAW TIME",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          SizedBox(height: 6),
          Text(
            "01:38 PM",
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class SuitHeader extends StatelessWidget {
  final String title;
  final String suit;
  final Color color;

  const SuitHeader({
    super.key,
    required this.title,
    required this.suit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 105,
      height: 70,
      decoration: BoxDecoration(
        color: const Color(0xffF7E4AE),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xff9B6B35),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Text(
                suit,
                style: TextStyle(
                  fontSize: 28,
                  color: color,
                ),
              ),

              const SizedBox(width: 8),

              const Text(
                "Play",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SideCategoryCard extends StatelessWidget {
  final String title;
  final String value;

  const SideCategoryCard({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      height: 130,
      decoration: BoxDecoration(
        color: const Color(0xffF7E4AE),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xff9B6B35),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            value,
            style: const TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Text(
            "Play",
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:game/widgets/pocker_card.dart';
//
// class BettingPanel extends StatelessWidget {
//   const BettingPanel({super.key});
//
//   Widget section(
//       String title,
//       String suit,
//       Color color,
//       ) {
//
//     List<String> cards = [
//       "A",
//       "K",
//       "Q",
//       "J",
//       "10",
//     ];
//
//     return Expanded(
//       child: Column(
//         children: [
//
//           Container(
//             height: 55,
//             decoration: BoxDecoration(
//               color: const Color(0xffF3C85A),
//               borderRadius: BorderRadius.circular(10),
//               border: Border.all(color: Colors.brown),
//             ),
//             child: Row(
//               mainAxisAlignment:
//               MainAxisAlignment.spaceAround,
//               children: [
//
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//
//                 Text(
//                   suit,
//                   style: TextStyle(
//                     color: color,
//                     fontSize: 28,
//                   ),
//                 ),
//
//                 const Text(
//                   "Play",
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           const SizedBox(height: 10),
//
//           Expanded(
//             child: ListView.builder(
//               itemCount: cards.length,
//               itemBuilder: (_, i) {
//                 return Padding(
//                   padding: const EdgeInsets.only(
//                     bottom: 12,
//                   ),
//                   child: PokerCard(
//                     value: cards[i],
//                     suit: suit,
//                     color: color,
//                   ),
//                 );
//               },
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//
//         section(
//           "All Spades",
//           "♠",
//           Colors.black,
//         ),
//
//         const SizedBox(width: 10),
//
//         section(
//           "All Diamonds",
//           "♦",
//           Colors.red,
//         ),
//
//         const SizedBox(width: 10),
//
//         section(
//           "All Clubs",
//           "♣",
//           Colors.black,
//         ),
//
//         const SizedBox(width: 10),
//
//         section(
//           "All Hearts",
//           "♥",
//           Colors.red,
//         ),
//       ],
//     );
//   }
// }