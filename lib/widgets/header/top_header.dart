import 'package:flutter/material.dart';

class TopHeader extends StatelessWidget {
  const TopHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 78,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xff2E1C0F),
            Color(0xff17110C),
          ],
        ),
      ),
      child: Row(
        children: [

          _menuButton(),

          const SizedBox(width: 12),

          _claimButton(),

          const Spacer(),

          const Text(
            "Welcome, Raj009",
            style: TextStyle(
              color: Color(0xffF8C45A),
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),

          const SizedBox(width: 30),

          _balanceWidget(),

          const SizedBox(width: 20),

          _iconButton(Icons.volume_up),

          const SizedBox(width: 8),

          _iconButton(Icons.remove),

          const SizedBox(width: 8),

          _iconButton(Icons.close),
        ],
      ),
    );
  }

  Widget _menuButton() {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xff6E4B22),
            Color(0xff3D2813),
          ],
        ),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xffD8B15A),
          width: 2,
        ),
      ),
      child: const Icon(
        Icons.menu,
        color: Colors.white,
        size: 34,
      ),
    );
  }

  Widget _claimButton() {
    return Container(
      width: 145,
      height: 56,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xff32B436),
            Color(0xff0D7A18),
          ],
        ),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xffE8D26F),
          width: 2,
        ),
      ),
      child: const Center(
        child: Text(
          "CLAIM",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  Widget _balanceWidget() {
    return Container(
      width: 240,
      height: 52,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: const Color(0xffD5A848),
          width: 2,
        ),
      ),
      child: Row(
        children: [

          Container(
            width: 105,
            decoration: const BoxDecoration(
              color: Color(0xff1A140F),
            ),
            child: const Center(
              child: Text(
                "BALANCE",
                style: TextStyle(
                  color: Color(0xffF7C44A),
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),

          Expanded(
            child: Container(
              color: const Color(0xffF5D77A),
              child: const Center(
                child: Text(
                  "19699.00",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconButton(IconData icon) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: const Color(0xff134A84),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        icon,
        color: Colors.white,
      ),
    );
  }
}
// import 'package:flutter/material.dart';
//
// import '../../core/app_colors.dart';
//
// class TopHeader extends StatelessWidget {
//   const TopHeader({super.key});
//
//   Widget topButton(
//       String text,
//       Color color,
//       IconData icon,
//       ) {
//     return Container(
//       height: 42,
//       padding: const EdgeInsets.symmetric(horizontal: 14),
//       decoration: BoxDecoration(
//         color: color,
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(
//           color: Colors.black54,
//           width: 1.5,
//         ),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black26,
//             blurRadius: 4,
//             offset: Offset(1, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: Colors.white, size: 18),
//           const SizedBox(width: 6),
//           Text(
//             text,
//             style: const TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget smallIcon(IconData icon) {
//     return Container(
//       width: 42,
//       height: 42,
//       decoration: BoxDecoration(
//         color: const Color(0xff124F91),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Icon(icon, color: Colors.white),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 60,
//       padding: const EdgeInsets.symmetric(horizontal: 15),
//       color: AppColors.black,
//       child: Row(
//         children: [
//           topButton(
//             "CLAIM",
//             AppColors.green,
//             Icons.check,
//           ),
//
//           const SizedBox(width: 25),
//
//           const Text(
//             "Welcome, Raj009",
//             style: TextStyle(
//               color: Colors.orange,
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//
//           const Spacer(),
//
//           Container(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 18,
//               vertical: 8,
//             ),
//             decoration: BoxDecoration(
//               color: AppColors.gold,
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: const Row(
//               children: [
//                 Text(
//                   "BALANCE",
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 SizedBox(width: 12),
//                 Text(
//                   "19699.00",
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 18,
//                   ),
//                 )
//               ],
//             ),
//           ),
//
//           const SizedBox(width: 15),
//
//           smallIcon(Icons.volume_up),
//
//           const SizedBox(width: 8),
//
//           smallIcon(Icons.remove),
//
//           const SizedBox(width: 8),
//
//           smallIcon(Icons.close),
//         ],
//       ),
//     );
//   }
// }