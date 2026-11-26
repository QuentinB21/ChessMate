import '../domain/evaluation.dart';

abstract interface class ChessEngine {
  Future<Evaluation> analyze(
    String fen, {
    int milliseconds = 1500,
    int threads = 1,
    int hashMb = 32,
    String? searchMove,
  });
  void cancel();
  Future<void> dispose();
}
