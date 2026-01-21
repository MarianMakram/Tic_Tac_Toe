import 'package:flutter/material.dart';
import 'package:tic_tac_toe/utiils/colors.dart';
import 'package:audioplayers/audioplayers.dart';

class Home extends StatefulWidget {
  Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool oturn = true;
  List<String> xo = ['', '', '', '', '', '', '', '', ''];
  String result = '';
  int xScore = 0;
  int oScore = 0;
  int filledBox = 0;
  final player = AudioPlayer();
  bool isPlaying = false;

  void toggleSound() async {
    if (isPlaying) {
      await player.stop();
    } else {
      await player.play(AssetSource('audio/italian-summer.mp3'));
    }
    setState(() {
      isPlaying = !isPlaying;
    });
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          toggleSound();
          print('pressed');
        },
        child: Icon(
          isPlaying? Icons.volume_up:Icons.volume_off
            , size: 35, color: Colors.white),
        splashColor: Colors.white,
        backgroundColor: AppColor.secColor,
      ),
      appBar: AppBar(automaticallyImplyLeading: false),
      body: Column(
        children: [
          SizedBox(height: 8,),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                child: Row(
                  children: [
                    Column(
                      children: [
                        Text(
                          'Player O',
                          style: TextStyle(
                            color: Color(0xffCFB57C),
                            fontSize: 33,
                            fontWeight: FontWeight.w900,
                            fontFamily: 'Lobster',
                          ),
                        ),
                        Text(
                          oScore.toString(),
                          style: TextStyle(
                            color: Color(0xffCFB57C),
                            fontSize: 33,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 111),
                    Column(
                      children: [
                        Text(
                          'Player X',
                          style: TextStyle(
                            color: Color(0xffCFB57C),
                            fontSize: 33,
                            fontWeight: FontWeight.w900,
                            fontFamily: 'Lobster',
                          ),
                        ),
                        Text(
                          xScore.toString(),
                          style: TextStyle(
                            color: Color(0xffCFB57C),
                            fontSize: 33,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),SizedBox(height: 40,),
          Expanded(
            flex: 4,
            child: GridView.builder(
              itemCount: 9,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
              ),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    _tapped(index);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColor.secColor,
                      border: Border.all(width: 3, color: Colors.white),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black,
                          blurRadius: 2,
                          offset: Offset.zero,
                          spreadRadius: .1,
                        ),
                      ],
                    ),

                    child: Center(
                      child: Text(
                        xo[index],
                        style: TextStyle(
                          color: Color(0xffCFB57C),
                          fontSize: 95,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),SizedBox(height: 48,),
          Expanded(
            flex: 2,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  '$result',
                  style: TextStyle(
                    fontFamily: 'Lobster',
                    fontSize: 33,
                    color: Color(0xffCFB57C),
                    fontWeight: FontWeight.w900,
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.secColor,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 18, vertical: 5),
                  ),
                  onPressed: () {
                    setState(() {
                      xo = List.filled(9, '');
                      oturn = true;
                      result = '';
                      filledBox=0;
                    });
                  },
                  child: Text(
                    'Play Again!',
                    style: TextStyle(fontFamily: 'lobster', fontSize: 24),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _tapped(int index) {
    if (xo[index] != '' || result.isNotEmpty) return;
    setState(() {
      if (oturn == true && xo[index] == '') {
        xo[index] = 'O';
        filledBox++;
      } else if (oturn == false && xo[index] == '') {
        xo[index] = 'X';
        filledBox++;
      }
      oturn = !oturn;
      _checkWinner();
    });
  }

  void _checkWinner() {
    //check first row
    if (xo[0] == xo[1] && xo[0] == xo[2] && xo[0] != '') {
      result = 'player ${xo[0]} wins! 🎉 ';
      _updateScore(xo[0]);
      return;
    }
    //check 2nd row
    if (xo[3] == xo[4] && xo[3] == xo[5] && xo[3] != '') {
      result = 'player ${xo[3]} wins! 🎉 ';
      _updateScore(xo[3]);
      return;
    }
    //check 3rd row
    if (xo[6] == xo[7] && xo[6] == xo[8] && xo[6] != '') {
      result = 'player ${xo[6]} wins! 🎉 ';
      _updateScore(xo[6]);
      return;
    }
    //check first col
    if (xo[0] == xo[3] && xo[0] == xo[6] && xo[0] != '') {
      result = 'player ${xo[0]} wins! 🎉 ';
      _updateScore(xo[0]);
      return;
    }
    //check 2nd col
    if (xo[1] == xo[4] && xo[1] == xo[7] && xo[1] != '') {
      result = 'player ${xo[1]} wins! 🎉 ';
      _updateScore(xo[1]);
      return;
    }
    //check 3rd col
    if (xo[2] == xo[5] && xo[2] == xo[8] && xo[2] != '') {
      result = 'player ${xo[2]} wins! 🎉 ';
      _updateScore(xo[2]);
      return;
    }
    //check diagonal
    if (xo[0] == xo[4] && xo[0] == xo[8] && xo[0] != '') {
      result = 'player ${xo[0]} wins! 🎉 ';
      _updateScore(xo[0]);
      return;
    }
    //check diagonal
    if (xo[6] == xo[4] && xo[6] == xo[2] && xo[6] != '') {
      result = 'player ${xo[6]} wins! 🎉 ';
      _updateScore(xo[6]);
      return;
    }
    if (filledBox == 9) {
      result = 'Nobody wins ';
    }
  }

  void _updateScore(String winner) {
    if (winner == 'O') {
      oScore++;
    } else if (winner == 'X') {
      xScore++;
    }
  }
}
