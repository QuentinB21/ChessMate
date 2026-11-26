import 'dart:async';
import 'dart:io';

import 'package:dartchess/dartchess.dart' hide File;
import 'package:flutter/services.dart';
import 'package:multistockfish/multistockfish.dart';
import 'package:path_provider/path_provider.dart';

import '../domain/evaluation.dart';
import 'chess_engine.dart';

class NativeEngine implements ChessEngine {
  final _engine = Stockfish.instance;
  bool _busy = false, _cancelled = false;
  Future<void> _start() async {
    if (_engine.state.value == StockfishState.ready) return;
    final dir = await getApplicationSupportDirectory();
    for (final name in [Stockfish.latestBigNNUE, Stockfish.latestSmallNNUE]) {
      final file = File('${dir.path}/$name');
      if (!await file.exists()) {
        final bytes = await rootBundle.load('assets/nnue/$name');
        final temporary = File('${file.path}.tmp');
        await temporary.writeAsBytes(
          bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes),
          flush: true,
        );
        await temporary.rename(file.path);
      }
    }
    await _engine.start(
      flavor: StockfishFlavor.latestNoNNUE,
      bigNetPath: '${dir.path}/${Stockfish.latestBigNNUE}',
      smallNetPath: '${dir.path}/${Stockfish.latestSmallNNUE}',
    );
  }

  @override
  Future<Evaluation> analyze(
    String fen, {
    int milliseconds = 1500,
    int threads = 1,
    int hashMb = 32,
    String? searchMove,
  }) async {
    if (_busy) throw StateError('Une analyse est déjà en cours.');
    final position = Chess.fromSetup(Setup.parseFen(fen));
    if (searchMove != null) {
      final move = Move.parse(searchMove);
      if (move == null || !position.isLegal(move)) {
        throw ArgumentError('Coup de comparaison illégal.');
      }
    }
    if (position.isGameOver) {
      throw StateError('Cette position est déjà terminée.');
    }
    _busy = true;
    _cancelled = false;
    StreamSubscription<String>? subscription;
    final timer = Stopwatch()..start();
    try {
      await _start();
      if (_cancelled) throw StateError('Analyse interrompue.');
      _engine.stdin = 'setoption name Threads value ${threads.clamp(1, 4)}';
      _engine.stdin = 'setoption name Hash value ${hashMb.clamp(16, 128)}';
      final ready = _engine.stdout
          .firstWhere((line) => line == 'readyok')
          .timeout(const Duration(seconds: 10));
      _engine.stdin = 'isready';
      await ready;
      if (_cancelled) throw StateError('Analyse interrompue.');
      UciScore? last;
      final done = Completer<String>();
      subscription = _engine.stdout.listen((line) {
        last =
            UciScore.parse(line, whiteToMove: position.turn == Side.white) ??
            last;
        if (line.startsWith('bestmove ') && !done.isCompleted) {
          done.complete(line.split(' ')[1]);
        }
      });
      _engine.stdin = 'position fen $fen';
      _engine.stdin =
          'go movetime ${milliseconds.clamp(100, 30000)}${searchMove == null ? '' : ' searchmoves $searchMove'}';
      final move = await done.future.timeout(
        Duration(milliseconds: milliseconds + 15000),
      );
      if (_cancelled) throw StateError('Analyse interrompue.');
      if (last == null) {
        throw StateError('Le moteur n’a pas retourné d’évaluation.');
      }
      return Evaluation(
        fen: fen,
        bestMove: move,
        depth: last!.depth,
        cp: last!.cp,
        mate: last!.mate,
        pv: last!.pv,
        elapsedMs: timer.elapsedMilliseconds,
      );
    } on TimeoutException {
      await _engine.quit().timeout(const Duration(seconds: 5));
      rethrow;
    } finally {
      await subscription?.cancel();
      if (_engine.state.value == StockfishState.ready) _engine.stdin = 'stop';
      _busy = false;
    }
  }

  @override
  void cancel() {
    _cancelled = true;
    if (_engine.state.value == StockfishState.ready) _engine.stdin = 'stop';
  }

  @override
  Future<void> dispose() async {
    cancel();
    await _engine.quit();
  }
}
