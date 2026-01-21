import 'package:flutter/material.dart';
import 'package:tic_tac_toe/screans/home.dart';
import 'package:tic_tac_toe/screans/splashScrean.dart';
import 'package:tic_tac_toe/utiils/colors.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        routes: {
          'home': (context) => Home(),
        },
      debugShowCheckedModeBanner: false,
      home: Splashscrean()
    );
  }
}


class StartScrean extends StatelessWidget {
  const StartScrean({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.secColor,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Tic_Tac_Toe',
              style: TextStyle(fontFamily: 'Lobster', fontSize: 80,color: Color(0xffCFB57C)),
            ),

            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, 'home');
              },
              child: Text(
                'Start',
                style: TextStyle(fontFamily: 'Lobster', fontSize: 55,color: Color(0xffCFB57C)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
