import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {

  const ActionButtons({super.key});

  Widget button(String title, Color color){

    return Expanded(

      child: Padding(

        padding: const EdgeInsets.symmetric(horizontal:10),

        child: SizedBox(

          height:60,

          child: ElevatedButton(

            style: ElevatedButton.styleFrom(

              backgroundColor: color,

              shape: RoundedRectangleBorder(

                borderRadius: BorderRadius.circular(16),

              ),

            ),

            onPressed: (){},

            child: Text(

              title,

              style: const TextStyle(

                fontWeight: FontWeight.bold,

                fontSize:18,

              ),

            ),

          ),

        ),

      ),

    );

  }

  @override
  Widget build(BuildContext context) {

    return Row(

      children: [

        button("BET", Colors.green),

        button("CLEAR", Colors.red),

        button("REPEAT", Colors.blue),

        button("DOUBLE", Colors.orange),

      ],

    );

  }

}