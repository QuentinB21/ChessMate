import 'package:dartchess/dartchess.dart';

const samplePgn =
    '[Event "Partie pédagogique"]\n[White "Blancs"]\n[Black "Noirs"]\n[Result "1-0"]\n\n1. e4 e5 2. Nf3 Nc6 3. Bc4 Nf6 4. Ng5 d5 5. exd5 Nxd5 6. Nxf7 Kxf7 7. Qf3+ Ke6 8. Nc3 1-0';

class Replay {
  Replay(this.positions, this.moves);
  final List<Position> positions;
  final List<String> moves;
  factory Replay.parse(String text) {
    final game = PgnGame.parsePgn(text);
    Position position = game.headers['FEN'] == null
        ? Chess.initial
        : Chess.fromSetup(Setup.parseFen(game.headers['FEN']!));
    final positions = <Position>[position];
    final moves = <String>[];
    for (final node in game.moves.mainline()) {
      final move = position.parseSan(node.san);
      if (move == null) {
        throw FormatException('Coup PGN invalide : ${node.san}');
      }
      position = position.play(move);
      positions.add(position);
      moves.add(node.san);
    }
    return Replay(positions, moves);
  }
}
