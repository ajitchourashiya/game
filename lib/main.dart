import 'package:flutter/material.dart';
import 'screens/jackpot_screen.dart';

void main() {
  runApp(const CasinoApp());
}

class CasinoApp extends StatelessWidget {
  const CasinoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Casino UI',
      theme: ThemeData(
        fontFamily: 'Arial',
        useMaterial3: false,
      ),
      home: const JackpotScreen(),
    );
  }
}