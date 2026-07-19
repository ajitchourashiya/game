import 'package:flutter/material.dart';

class ChipWidget extends StatelessWidget {

  final int value;

  const ChipWidget({
    super.key,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: 70,

      height: 70,

      decoration: BoxDecoration(

        shape: BoxShape.circle,

        gradient: const LinearGradient(

          colors: [

            Color(0xffFFD54F),

            Color(0xffFF9800),

          ],

        ),

        boxShadow: [

          BoxShadow(

            color: Colors.orange.withOpacity(.45),

            blurRadius: 15,

          )

        ],

      ),

      child: Center(

        child: Text(

          "₹$value",

          style: const TextStyle(

            fontWeight: FontWeight.bold,

            fontSize: 20,

            color: Colors.black,

          ),

        ),

      ),

    );

  }

}