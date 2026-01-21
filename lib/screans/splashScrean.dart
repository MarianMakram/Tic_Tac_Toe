import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:tic_tac_toe/main.dart';

class Splashscrean extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
        duration: 3000,
        splash: Image.asset('assets/images/splash_Tic_Tac_Toe.png'),
        splashIconSize: 888,
        nextScreen: StartScrean(),
        splashTransition: SplashTransition.fadeTransition,
        backgroundColor: Colors.white,
      );
  }
}
