import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_constants.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        color: const Color(0xff2B2B2B),
        border: Border(
          bottom: BorderSide(
            color: Colors.amber.shade700,
            width: 2,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [

          //----------------------------------
          // LEFT
          //----------------------------------

          Container(
            width: 85,
            height: 34,
            decoration: BoxDecoration(
              color: Colors.green.shade700,
              borderRadius: BorderRadius.circular(4),
            ),
            alignment: Alignment.center,
            child: const Text(
              "CLAIM",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 15),

          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white54),
              color: Colors.white,
            ),
            child: const Icon(
              Icons.check,
              size: 18,
            ),
          ),

          const SizedBox(width: 8),

          const Text(
            "P",
            style: TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(width: 25),

          const Text(
            "AC",
            style: TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Spacer(),

          //----------------------------------
          // CENTER
          //----------------------------------

          Text(
            "Welcome, ${AppConstants.userName}",
            style: const TextStyle(
              color: Colors.orangeAccent,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(width: 20),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.black,
              border: Border.all(
                color: Colors.amber,
              ),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [

                const Text(
                  "BALANCE",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(width: 15),

                Text(
                  AppConstants.balance,
                  style: const TextStyle(
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          //----------------------------------
          // RIGHT
          //----------------------------------

          _circleButton(
            Icons.volume_up,
            Colors.green,
          ),

          const SizedBox(width: 8),

          _circleButton(
            Icons.remove,
            Colors.green,
          ),

          const SizedBox(width: 8),

          _circleButton(
            Icons.close,
            Colors.red,
          ),
        ],
      ),
    );
  }

  Widget _circleButton(
      IconData icon,
      Color color,
      ) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Icon(
        icon,
        color: Colors.white,
        size: 18,
      ),
    );
  }
}