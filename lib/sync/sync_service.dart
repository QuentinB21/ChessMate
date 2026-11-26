import 'dart:isolate';

import '../data/game_store.dart';
import 'archive_parser.dart';
import 'chesscom_api.dart';

class SyncProgress {
  const SyncProgress({
    this.username = '',
    this.completed = 0,
    this.total = 0,
    this.processed = 0,
    this.skipped = 0,
    this.message = '',
    this.running = false,
    this.failed = false,
  });
  final String username, message;
  final int completed, total, processed, skipped;
  final bool running, failed;
}

class SyncService {
  SyncService(this.api, this.store);
  final ChessComApi api;
  final GameStore store;
  Future<void> run(
    String input,
    SyncToken token,
    void Function(SyncProgress) progress, {
    int? archiveLimit,
  }) async {
    final name = ChessComApi.normalizeUsername(input);
    progress(
      SyncProgress(
        username: name,
        running: true,
        message: 'Vérification du joueur…',
      ),
    );
    final profile = await api.get(ChessComApi.endpoint(name), token);
    final profileObject = ChessComApi.object(profile.body);
    if (profileObject['username'] is! String) {
      throw ApiException('Profil Chess.com incomplet.');
    }
    final stats = await api.get(ChessComApi.endpoint(name, '/stats'), token);
    ChessComApi.object(stats.body);
    await store.savePlayer(
      name,
      profileObject['username'] as String,
      profile.body,
      stats.body,
    );
    final response = await api.get(
      ChessComApi.endpoint(name, '/games/archives'),
      token,
    );
    final list = ChessComApi.object(response.body)['archives'];
    if (list is! List || list.any((v) => v is! String)) {
      throw ApiException('Liste des archives invalide.');
    }
    var archives = list.cast<String>().toSet().toList()
      ..sort((a, b) => b.compareTo(a));
    // Limite réservée au test instrumenté. L’interface importe l’historique complet.
    if (archiveLimit != null) archives = archives.take(archiveLimit).toList();
    var completed = 0, processed = 0, skipped = 0;
    for (final url in archives) {
      token.check();
      final uri = Uri.parse(url);
      ChessComApi.validateUri(uri);
      if (!RegExp(
        '^/pub/player/${RegExp.escape(name)}/games/[0-9]{4}/(0[1-9]|1[0-2])\$',
      ).hasMatch(uri.path)) {
        throw ApiException('Archive ne correspondant pas au joueur demandé.');
      }
      progress(
        SyncProgress(
          username: name,
          running: true,
          completed: completed,
          total: archives.length,
          processed: processed,
          skipped: skipped,
          message: 'Archive ${uri.pathSegments.takeLast(2).join('/')}',
        ),
      );
      final old = await store.checkpoint(name, url);
      final result = await api.get(
        uri,
        token,
        etag: old?.etag,
        modified: old?.modified,
      );
      if (result.status == 304) {
        if (old == null) {
          throw ApiException('Cache d’archive manquant. Réessayez.');
        }
        skipped += old.skipped;
        await store.markChecked(name, url);
      } else {
        final body = result.body;
        final parsed = await Isolate.run(() => parseArchive((body, name)));
        token.check();
        await store.saveArchive(
          name,
          url,
          parsed,
          result.headers['etag'],
          result.headers['last-modified'],
        );
        processed += parsed.games.length;
        skipped += parsed.skipped;
      }
      completed++;
      progress(
        SyncProgress(
          username: name,
          running: true,
          completed: completed,
          total: archives.length,
          processed: processed,
          skipped: skipped,
          message: '$completed / ${archives.length} archives vérifiées',
        ),
      );
    }
    token.check();
    await store.finish(name);
    progress(
      SyncProgress(
        username: name,
        completed: completed,
        total: archives.length,
        processed: processed,
        skipped: skipped,
        message: archives.isEmpty
            ? 'Ce joueur n’a pas encore de parties archivées.'
            : 'Synchronisation terminée',
      ),
    );
  }
}

extension on List<String> {
  Iterable<String> takeLast(int count) => skip(length - count);
}
