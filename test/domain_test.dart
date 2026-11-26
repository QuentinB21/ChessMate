import 'package:flutter_test/flutter_test.dart' hide Evaluation;
import 'package:drift/native.dart';
import 'package:chessmate/domain/evaluation.dart';
import 'package:chessmate/domain/replay.dart';
import 'package:chessmate/data/database.dart';
import 'package:dartchess/dartchess.dart';

void main() {
  test('PGN légal et positions successives', () {
    final replay = Replay.parse(samplePgn);
    expect(replay.positions.length, 16);
    expect(replay.positions[1].turn, Side.black);
    expect(() => Replay.parse('1. e5 *'), throwsFormatException);
  });
  test('Mat et légalité', () {
    final p = Chess.fromSetup(
      Setup.parseFen(
        'r1bqkbnr/ppp2Qpp/2np4/4p3/2B1P3/8/PPPP1PPP/RNB1K1NR b KQkq - 0 4',
      ),
    );
    expect(p.isCheckmate, isTrue);
    expect(Chess.initial.parseSan('e5'), isNull);
  });
  test('UCI normalisé du côté blanc', () {
    final score = UciScore.parse(
      'info depth 15 score cp 42 nodes 100 pv e7e5',
      whiteToMove: false,
    )!;
    expect(score.cp, -42);
    expect(score.depth, 15);
    expect(
      UciScore.parse(
        'info depth 6 score mate -2 pv a1a2',
        whiteToMove: false,
      )!.mate,
      2,
    );
    expect(
      UciScore.parse('info depth 6 score cp 12 lowerbound', whiteToMove: true),
      isNull,
    );
  });
  test('SQLite migration initiale, déduplication et relecture', () async {
    final db = AppDatabase(NativeDatabase.memory());
    const e = Evaluation(
      fen: 'fen',
      bestMove: 'e2e4',
      depth: 12,
      cp: 30,
      mate: null,
      pv: 'e2e4',
      elapsedMs: 100,
    );
    await db.save(e, 1500);
    await db.save(e, 1500);
    final rows = await db.recent();
    expect(rows.length, 1);
    expect(rows.single.cp, 30);
    await db.close();
  });
}
