import 'package:flutter/material.dart';
import 'info_card.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: const Color(0xff171B27),
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withOpacity(.05),
          ),
        ),
      ),
      child: Row(
        children: [

          const Icon(
            Icons.casino,
            color: Color(0xffF7B731),
            size: 42,
          ),

          const SizedBox(width: 12),

          const Text(
            "Lucky Card",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Spacer(),

          const InfoCard(
            title: "Balance",
            value: "₹19,650",
            icon: Icons.account_balance_wallet,
            color: Colors.amber,
          ),

          const SizedBox(width: 18),

          const InfoCard(
            title: "Draw Time",
            value: "01:38 PM",
            icon: Icons.timer,
            color: Colors.green,
          ),

          const SizedBox(width: 18),

          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.orange,
            child: const Icon(Icons.person),
          ),

          const SizedBox(width: 10),

          const Text(
            "Raj009",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(width: 20),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
    );
  }
}