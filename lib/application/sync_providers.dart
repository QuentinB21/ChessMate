import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/game_store.dart';
import '../sync/chesscom_api.dart';
import '../sync/sync_service.dart';
import 'providers.dart';

final gameStoreProvider = Provider(
  (ref) => GameStore(ref.watch(databaseProvider)),
);
final playersProvider = StreamProvider(
  (ref) => ref.watch(gameStoreProvider).watchPlayers(),
);
final summaryProvider = StreamProvider.family<GameSummary, String>(
  (ref, name) => ref.watch(gameStoreProvider).watchSummary(name),
);
final gamesPageProvider = FutureProvider.autoDispose.family(
  (Ref ref, (GameFilter, int) request) =>
      ref.watch(gameStoreProvider).page(request.$1, request.$2),
);
final storedGameProvider = FutureProvider.autoDispose.family(
  (Ref ref, int id) => ref.watch(gameStoreProvider).game(id),
);
final syncProvider = NotifierProvider<SyncController, SyncProgress>(
  SyncController.new,
);

class SyncController extends Notifier<SyncProgress> {
  SyncToken? _token;
  @override
  SyncProgress build() {
    ref.onDispose(() {
      _token?.cancelled = true;
    });
    return const SyncProgress();
  }

  Future<void> start(String name) async {
    if (state.running) return;
    final token = SyncToken();
    _token = token;
    final transport = HttpApiTransport();
    try {
      await SyncService(
        ChessComApi(transport),
        ref.read(gameStoreProvider),
      ).run(name, token, (progress) {
        state = progress;
        ref.invalidate(gamesPageProvider);
      });
    } catch (e) {
      final previous = state;
      state = SyncProgress(
        username: previous.username,
        completed: previous.completed,
        total: previous.total,
        processed: previous.processed,
        skipped: previous.skipped,
        failed: e is! SyncCancelled,
        message: e is SyncCancelled
            ? 'Synchronisation interrompue. Les archives importées sont conservées.'
            : e is ApiException
            ? e.message
            : 'Import interrompu : données illisibles ou stockage indisponible. Réessayez pour reprendre.',
      );
    } finally {
      transport.close();
      _token = null;
    }
  }

  void cancel() {
    _token?.cancelled = true;
  }
}
