import 'package:flutter/material.dart';

class ControlButtons extends StatefulWidget {
  final Function(int amount)? onBet;

  const ControlButtons({super.key, this.onBet});

  @override
  State<ControlButtons> createState() => _ControlButtonsState();
}

class _ControlButtonsState extends State<ControlButtons> {
  final List<int> chips = [10, 20, 50, 100, 200, 500];

  int selectedChip = 10;

  Widget chipWidget(int value, Color color) {
    bool selected = value == selectedChip;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedChip = value;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        width: 68,
        height: 68,

        decoration: BoxDecoration(
          shape: BoxShape.circle,

          gradient: RadialGradient(colors: [Colors.white, color]),

          border: Border.all(
            color: selected ? Colors.amber : Colors.white,

            width: selected ? 5 : 3,
          ),

          boxShadow: [
            BoxShadow(
              color: selected ? Colors.amber : Colors.black26,

              blurRadius: selected ? 15 : 5,

              spreadRadius: selected ? 2 : 0,
            ),
          ],
        ),

        child: Stack(
          alignment: Alignment.center,

          children: [
            Container(
              width: 42,
              height: 42,

              decoration: const BoxDecoration(
                color: Colors.white,

                shape: BoxShape.circle,
              ),
            ),

            Text(
              "$value",

              style: const TextStyle(
                fontSize: 16,

                fontWeight: FontWeight.bold,

                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget actionButton({
    required String title,

    required Color color,

    required IconData icon,

    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,

      child: Container(
        width: 150,

        height: 48,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),

          gradient: LinearGradient(colors: [color.withOpacity(.9), color]),

          border: Border.all(color: Colors.white, width: 2),

          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 5)],
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(icon, color: Colors.white, size: 18),

            const SizedBox(width: 8),

            Text(
              title,

              style: const TextStyle(
                color: Colors.white,

                fontWeight: FontWeight.bold,

                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xffC36D1A), Color(0xff8A4A0D)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.amber, width: 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// ================= CHIPS =================
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              chipWidget(10, Colors.blue),

              chipWidget(20, Colors.orange),

              chipWidget(50, Colors.red),

              chipWidget(100, Colors.black),

              chipWidget(200, Colors.green),

              chipWidget(500, Colors.purple),
            ],
          ),

          /// ================= BUTTONS =================
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                actionButton(
                  title: "DOUBLE UP",
                  color: Colors.deepOrange,
                  icon: Icons.exposure_plus_2,
                  onTap: () {
                    if (selectedChip != 0) {
                      setState(() {
                        selectedChip *= 2;
                      });
                    }
                  },
                ),

                // const SizedBox(width: 10),
                //
                // actionButton(
                //   title: "CLEAR",
                //   color: Colors.red,
                //   icon: Icons.delete,
                //   onTap: () {
                //     setState(() {
                //       selectedChip = 0;
                //     });
                //   },
                // ),

                const SizedBox(width: 10),

                actionButton(
                  title: "REPEAT",
                  color: Colors.orange,
                  icon: Icons.refresh,
                  onTap: () {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text("Repeat Bet")));
                  },
                ),

                const SizedBox(width: 10),

                actionButton(
                  title: "BET",
                  color: Colors.green,
                  icon: Icons.play_arrow,
                  onTap: () {
                    if (selectedChip == 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Please Select a Chip")),
                      );

                      return;
                    }

                    // widget.onBet?.call(selectedChip);
                    widget.onBet?.call(selectedChip);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Bet Placed : ₹$selectedChip")),
                    );
                  },
                ),
              ],
            ),
          ),

          /// ================= SELECTED CHIP =================
          Container(
            width: double.infinity,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                selectedChip == 0
                    ? "No Chip Selected"
                    : "Selected Bet : ₹$selectedChip",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
//
// class ControlButtons extends StatelessWidget {
//   const ControlButtons({super.key});
//
//   Widget gameButton({
//     required String title,
//     required Color color,
//     required IconData icon,
//     double width = 120,
//   }) {
//     return Container(
//       width: width,
//       height: 55,
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             color.withOpacity(.9),
//             color,
//           ],
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//         ),
//         borderRadius: BorderRadius.circular(30),
//         border: Border.all(
//           color: Colors.white,
//           width: 2,
//         ),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black26,
//             blurRadius: 5,
//             offset: Offset(2, 3),
//           )
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, color: Colors.white, size: 20),
//           const SizedBox(width: 6),
//           Text(
//             title,
//             style: const TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget chip(String value, Color color) {
//     return Container(
//       width: 55,
//       height: 55,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         gradient: RadialGradient(
//           colors: [
//             Colors.white,
//             color,
//           ],
//         ),
//         border: Border.all(
//           color: Colors.white,
//           width: 3,
//         ),
//       ),
//       child: Center(
//         child: Text(
//           value,
//           style: const TextStyle(
//             color: Colors.black,
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 170,
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: const Color(0xff8D4A0F),
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: Column(
//         children: [
//           // Betting Chips
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               chip("5", Colors.green),
//               chip("10", Colors.blue),
//               chip("25", Colors.red),
//               chip("50", Colors.purple),
//               chip("100", Colors.orange),
//             ],
//           ),
//
//           const SizedBox(height: 18),
//
//           // Action Buttons
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               gameButton(
//                 title: "DOUBLE",
//                 color: Colors.deepPurple,
//                 icon: Icons.exposure_plus_2,
//               ),
//               gameButton(
//                 title: "CLEAR",
//                 color: Colors.red,
//                 icon: Icons.delete,
//               ),
//               gameButton(
//                 title: "REPEAT",
//                 color: Colors.orange,
//                 icon: Icons.refresh,
//               ),
//               gameButton(
//                 title: "BET",
//                 color: Colors.green,
//                 icon: Icons.play_arrow,
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
