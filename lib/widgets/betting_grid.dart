import 'package:flutter/material.dart';

import 'betting_card.dart';

class BettingGrid extends StatelessWidget {

  const BettingGrid({super.key});

  @override
  Widget build(BuildContext context) {

    final items = [

      ["J","♥",2],
      ["Q","♥",3],
      ["K","♥",5],

      ["J","♠",2],
      ["Q","♠",3],
      ["K","♠",5],

      ["J","♦",2],
      ["Q","♦",3],
      ["K","♦",5],

      ["J","♣",2],
      ["Q","♣",3],
      ["K","♣",5],

    ];

    return GridView.builder(

      physics: const NeverScrollableScrollPhysics(),

      itemCount: items.length,

      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(

        crossAxisCount: 4,

        crossAxisSpacing: 18,

        mainAxisSpacing: 18,

      ),

      itemBuilder: (_, index) {

        final item = items[index];

        return BettingCard(

          title: item[0].toString(),

          suit: item[1].toString(),

          multiplier: item[2] as int,

        );

      },

    );

  }

}