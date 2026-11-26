class Evaluation {
  const Evaluation({
    required this.fen,
    required this.bestMove,
    required this.depth,
    required this.cp,
    required this.mate,
    required this.pv,
    required this.elapsedMs,
  });
  final String fen, bestMove, pv;
  final int depth, elapsedMs;
  final int? cp, mate;
  String get label => mate != null
      ? 'Mat ${mate! > 0 ? '+' : ''}$mate'
      : '${(cp! / 100) >= 0 ? '+' : ''}${(cp! / 100).toStringAsFixed(2)}';
}

class UciScore {
  const UciScore(this.depth, this.cp, this.mate, this.pv);
  final int depth;
  final int? cp, mate;
  final String pv;
  static UciScore? parse(String line, {required bool whiteToMove}) {
    if (!line.startsWith('info ') || line.contains('bound')) return null;
    final score = RegExp(r'\bscore (cp|mate) (-?\d+)').firstMatch(line);
    final depth = RegExp(r'\bdepth (\d+)').firstMatch(line);
    if (score == null || depth == null) return null;
    final value = int.parse(score[2]!) * (whiteToMove ? 1 : -1);
    return UciScore(
      int.parse(depth[1]!),
      score[1] == 'cp' ? value : null,
      score[1] == 'mate' ? value : null,
      line.split(' pv ').skip(1).join(' pv '),
    );
  }
}
