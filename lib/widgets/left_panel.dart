import 'package:flutter/material.dart';
import 'menu_button.dart';

class LeftPanel extends StatelessWidget {
  const LeftPanel({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      width: 250,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xff171B27),
        border: Border(
          right: BorderSide(
            color: Colors.white.withOpacity(.05),
          ),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "Quick Menu",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),

          const MenuButton(
            title: "Dashboard",
            icon: Icons.dashboard,
          ),

          const MenuButton(
            title: "Game",
            icon: Icons.casino,
          ),

          const MenuButton(
            title: "Reports",
            icon: Icons.bar_chart,
          ),

          const MenuButton(
            title: "History",
            icon: Icons.history,
          ),

          const MenuButton(
            title: "Unclaimed",
            icon: Icons.receipt_long,
          ),

          const Spacer(),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [

                Icon(
                  Icons.workspace_premium,
                  color: Colors.orange,
                  size: 50,
                ),

                SizedBox(height: 12),

                Text(
                  "Lucky Card Desktop",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  "Modern Flutter UI",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}