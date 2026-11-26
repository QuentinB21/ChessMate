import 'package:dartchess/dartchess.dart';

import 'evaluation.dart';

// UCI classique attend la destination du roi, dartchess normalise le roque vers la tour.
String standardUci(Position position, String san) {
  final move = position.parseSan(san);
  if (move == null) throw FormatException('Coup illégal : $san');
  if (san.startsWith('O-O')) {
    final rank = position.turn == Side.white ? '1' : '8';
    return 'e$rank${san.startsWith('O-O-O') ? 'c' : 'g'}$rank';
  }
  return move.uci;
}

String sanOf(Position position, String uci) {
  final move = Move.parse(uci);
  if (move == null || !position.isLegal(move)) return uci;
  return frenchSan(position.makeSan(move).$2);
}

String frenchSan(String san) => san
    .replaceAll('N', 'C')
    .replaceAll('B', 'F')
    .replaceAll('R', 'T')
    .replaceAll('Q', 'D')
    .replaceAll('K', 'R');
String variationSan(Position position, String pv) {
  final out = <String>[];
  for (final uci in pv.split(' ').take(8)) {
    final move = Move.parse(uci);
    if (move == null || !position.isLegal(move)) break;
    final (next, san) = position.makeSan(move);
    out.add(
      '${position.turn == Side.white
          ? '${position.fullmoves}. '
          : out.isEmpty
          ? '${position.fullmoves}… '
          : ''}${frenchSan(san)}',
    );
    position = next;
  }
  return out.join(' ');
}

class MoveComparison {
  const MoveComparison(
    this.best,
    this.played,
    this.playedUci,
    this.whiteToMove,
  );
  final Evaluation best, played;
  final String playedUci;
  final bool whiteToMove;
  int _rank(Evaluation e) {
    final sign = whiteToMove ? 1 : -1;
    if (e.mate case final mate?) {
      final relative = mate * sign;
      return relative > 0 ? 100000 - relative : -100000 - relative;
    }
    return (e.cp ?? 0) * sign;
  }

  bool get isBetter =>
      best.bestMove != playedUci &&
      ((best.mate != null || played.mate != null)
          ? _rank(best) > _rank(played)
          : _rank(best) - _rank(played) >= 15);
}
