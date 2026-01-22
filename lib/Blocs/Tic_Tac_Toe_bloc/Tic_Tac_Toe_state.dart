class Tic_Tac_ToeState {
  final List<String> board;
  final bool oTurn;
  final int oScore;
  final int xScore;
  final String result;
  final bool isPlaying;

  Tic_Tac_ToeState({
    required this.board,
    required this.oTurn,
    required this.oScore,
    required this.xScore,
    required this.result,
    required this.isPlaying,
  });

  factory Tic_Tac_ToeState.initial() {
    return Tic_Tac_ToeState(
      board: List.filled(9, ''),
      oTurn: true,
      oScore: 0,
      xScore: 0,
      result: '',
      isPlaying: false,
    );
  }

  Tic_Tac_ToeState copywith({
    List<String>? board,
    bool? oTurn,
    int? oScore,
    int? xScore,
    String? result,
    bool? isPlaying,
  }) {
    return Tic_Tac_ToeState(
      board: board ?? this.board,
      oTurn: oTurn ?? this.oTurn,
      oScore: oScore ?? this.oScore,
      xScore: xScore ?? this.xScore,
      result: result ?? this.result,
      isPlaying: isPlaying ?? this.isPlaying,
    );
  }
}
