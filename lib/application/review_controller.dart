import 'dart:async';

import 'package:dartchess/dartchess.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/evaluation.dart';
import '../domain/move_comparison.dart';
import 'providers.dart';

class ReviewState {
  const ReviewState({
    this.fen = '',
    this.enabled = false,
    this.busy = false,
    this.best,
    this.comparison,
    this.error,
    this.budget = 1200,
  });
  final String fen;
  final bool enabled, busy;
  final Evaluation? best;
  final MoveComparison? comparison;
  final String? error;
  final int budget;
}

final reviewProvider = NotifierProvider<ReviewController, ReviewState>(
  ReviewController.new,
);

class ReviewController extends Notifier<ReviewState> {
  int _version = 0;
  bool _working = false;
  (String, String?)? _pending;
  final _cache = <(String, String?, int), ReviewState>{};
  @override
  ReviewState build() => const ReviewState();
  void cancelWork() {
    _version++;
    _pending = null;
    if (_working) ref.read(engineProvider).cancel();
  }

  void stop() {
    cancelWork();
    state = ReviewState(
      fen: state.fen,
      best: state.best,
      comparison: state.comparison,
      budget: state.budget,
    );
  }

  void reset() {
    stop();
    state = ReviewState(budget: state.budget);
  }

  void setBudget(int budget) {
    stop();
    state = ReviewState(budget: budget);
  }

  void select(String fen, String? played, {bool start = false}) {
    final enabled = state.enabled || start;
    cancelWork();
    state = ReviewState(
      fen: fen,
      enabled: enabled,
      busy: enabled,
      budget: state.budget,
    );
    if (!enabled) return;
    _pending = (fen, played);
    if (!_working) unawaited(_loop());
  }

  Future<void> _loop() async {
    _working = true;
    try {
      while (_pending != null) {
        final request = _pending!;
        _pending = null;
        final version = _version;
        final budget = state.budget;
        final key = (request.$1, request.$2, budget);
        try {
          if (_cache[key] case final cached?) {
            state = cached;
            continue;
          }
          final position = Chess.fromSetup(Setup.parseFen(request.$1));
          if (position.isGameOver) {
            final terminal = Evaluation(
              fen: request.$1,
              bestMove: '',
              depth: 0,
              cp: position.isCheckmate ? null : 0,
              mate: position.isCheckmate ? 0 : null,
              pv: '',
              elapsedMs: 0,
            );
            state = ReviewState(
              fen: request.$1,
              enabled: true,
              best: terminal,
              budget: budget,
            );
            continue;
          }
          final engine = ref.read(engineProvider);
          final best = await engine.analyze(request.$1, milliseconds: budget);
          if (version != _version) continue;
          MoveComparison? comparison;
          if (request.$2 case final move?) {
            final played = move == best.bestMove
                ? best
                : await engine.analyze(
                    request.$1,
                    milliseconds: budget,
                    searchMove: move,
                  );
            if (version != _version) continue;
            comparison = MoveComparison(
              best,
              played,
              move,
              position.turn == Side.white,
            );
          }
          await ref.read(databaseProvider).save(best, budget);
          if (version != _version) continue;
          ref.invalidate(historyProvider);
          final result = ReviewState(
            fen: request.$1,
            enabled: true,
            best: best,
            comparison: comparison,
            budget: budget,
          );
          if (_cache.length >= 200) _cache.remove(_cache.keys.first);
          _cache[key] = result;
          state = result;
        } catch (e) {
          if (version == _version) {
            state = ReviewState(
              fen: request.$1,
              budget: budget,
              error: 'Analyse interrompue. Réessayez.',
            );
          }
        }
      }
    } finally {
      _working = false;
    }
  }
}
