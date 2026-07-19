import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../widgets/betting_panel.dart';
import '../widgets/control_buttons.dart';
import '../widgets/header/top_header.dart';
import '../widgets/jackpot_wheel.dart';
import '../widgets/timer_widget.dart';

// class JackpotScreen extends StatelessWidget {
//   const JackpotScreen({super.key});
class JackpotScreen extends StatefulWidget {
  const JackpotScreen({super.key});

  @override
  State<JackpotScreen> createState() => _JackpotScreenState();
}

class _JackpotScreenState extends State<JackpotScreen> {

final GlobalKey<JackpotWheelState> wheelKey =
GlobalKey<JackpotWheelState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const TopHeader(),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Row(
                  children: [
                    /// LEFT PANEL
                    const Expanded(
                      flex: 5,
                      child: BettingPanel(),
                    ),

                    const SizedBox(width: 15),

                    /// RIGHT PANEL
                    Expanded(
                      flex: 5,
                      child: Column(
                        children: [
                          /// WHEEL
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xffFBE17D),
                                    Color(0xffF59B57),
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.brown,
                                  width: 3,
                                ),
                              ),
                              child:
                              // const JackpotWheel(),
                              JackpotWheel(
                                key: wheelKey,
                              ),
                            ),
                          ),

                          const SizedBox(height: 15),

                          /// BOTTOM SECTION
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// Buttons & Chips
                              // const Expanded(
                              //   child: ControlButtons(),
                              // ),
                              Expanded(
                                child: ControlButtons(
                                  onBet: (amount) {

                                    print("Bet Amount : $amount");

                                    wheelKey.currentState?.spinWheel();

                                  },
                                ),
                              ),
                              const SizedBox(width: 15),

                              /// Timer
                              Container(
                                width: 100,
                                height: 170,
                                decoration: BoxDecoration(
                                  color: const Color(0xff5B2C06),
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(
                                    color: Colors.amber,
                                    width: 2,
                                  ),
                                ),
                                // child: const Center(
                                //   child: TimerWidget(
                                //     seconds: 15,
                                //   ),
                                // ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}