import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:chessmate/engine/native_engine.dart';
import 'package:chessmate/data/database.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chessmate/main.dart';
import 'package:multistockfish/multistockfish.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('Stockfish natif, NNUE, SQLite et redémarrage hors ligne', (
    tester,
  ) async {
    final engine = NativeEngine();
    router.go('/');
    final lines = <String>[];
    final output = Stockfish.instance.stdout.listen(lines.add);
    addTearDown(output.cancel);
    addTearDown(engine.dispose);
    await tester.pumpWidget(const ProviderScope(child: ChessMateApp()));
    var ticks = 0;
    final pulse = Timer.periodic(
      const Duration(milliseconds: 50),
      (_) => ticks++,
    );
    addTearDown(pulse.cancel);
    final result = await engine.analyze(Chess.initial.fen, milliseconds: 1000);
    expect(result.depth, greaterThan(0));
    expect(result.cp, isNotNull);
    expect(lines.any((line) => line.contains('Stockfish 18')), isTrue);
    expect(Chess.initial.isLegal(Move.parse(result.bestMove)!), isTrue);
    expect(ticks, greaterThan(5));
    final db = AppDatabase();
    await db.save(result, 1000);
    await db.close();
    final reopened = AppDatabase();
    expect(
      (await reopened.recent()).any(
        (r) => r.fen == result.fen && r.depth == result.depth,
      ),
      isTrue,
    );
    await reopened.close();
    final pending = engine.analyze(Chess.initial.fen, milliseconds: 15000);
    await Future<void>.delayed(const Duration(milliseconds: 300));
    await tester.tap(find.byTooltip('Retourner l’échiquier'));
    await tester.pump();
    expect(tester.takeException(), isNull);
    engine.cancel();
    await expectLater(pending, throwsStateError);
    await engine.dispose();
    final again = await engine.analyze(Chess.initial.fen, milliseconds: 500);
    expect(again.depth, greaterThan(0));
    final mate = await engine.analyze(
      '7k/5Q2/6K1/8/8/8/8/8 w - - 0 1',
      milliseconds: 500,
    );
    expect(mate.mate, 1);
    await engine.dispose();
    pulse.cancel();
    // ignore: avoid_print
    print(
      'DEVICE_PROOF depth=${result.depth} cp=${result.cp} best=${result.bestMove} elapsed=${result.elapsedMs}ms uiTicks=$ticks',
    );
  });
}
