import 'package:flutter/material.dart';

import 'chip_widget.dart';

class ChipsBar extends StatelessWidget {

  const ChipsBar({super.key});

  @override
  Widget build(BuildContext context) {

    return SizedBox(

      height: 90,

      child: Row(

        mainAxisAlignment: MainAxisAlignment.spaceEvenly,

        children: const [

          ChipWidget(value:2),

          ChipWidget(value:5),

          ChipWidget(value:10),

          ChipWidget(value:50),

          ChipWidget(value:100),

          ChipWidget(value:500),

        ],

      ),

    );

  }

}