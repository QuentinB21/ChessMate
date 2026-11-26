import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database.dart';
import '../domain/evaluation.dart';
import '../engine/chess_engine.dart';
import '../engine/native_engine.dart';

final databaseProvider = Provider((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
final engineProvider = Provider<ChessEngine>((ref) {
  final engine = NativeEngine();
  ref.onDispose(engine.dispose);
  return engine;
});
final historyProvider = FutureProvider(
  (ref) => ref.watch(databaseProvider).recent(),
);
final analysisProvider =
    NotifierProvider<AnalysisController, AsyncValue<Evaluation?>>(
      AnalysisController.new,
    );

class AnalysisController extends Notifier<AsyncValue<Evaluation?>> {
  @override
  AsyncValue<Evaluation?> build() => const AsyncData(null);
  Future<void> run(String fen, int budget) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final result = await ref
          .read(engineProvider)
          .analyze(fen, milliseconds: budget);
      await ref.read(databaseProvider).save(result, budget);
      ref.invalidate(historyProvider);
      return result;
    });
  }

  void cancel() => ref.read(engineProvider).cancel();
  void clear() {
    if (!state.isLoading) state = const AsyncData(null);
  }
}
