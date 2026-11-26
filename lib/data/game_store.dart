import 'package:drift/drift.dart';

import '../sync/archive_parser.dart';
import 'database.dart';
import 'sync_tables.dart';

class GameFilter {
  const GameFilter(this.username, {this.timeClass, this.opponent = ''});
  final String username, opponent;
  final String? timeClass;
  @override
  bool operator ==(Object other) =>
      other is GameFilter &&
      username == other.username &&
      timeClass == other.timeClass &&
      opponent == other.opponent;
  @override
  int get hashCode => Object.hash(username, timeClass, opponent);
}

class GameSummary {
  const GameSummary(this.total, this.wins, this.draws, this.losses);
  final int total, wins, draws, losses;
}

class GameStore {
  GameStore(this.db);
  final AppDatabase db;
  Stream<List<Player>> watchPlayers() => (db.select(
    db.players,
  )..orderBy([(t) => OrderingTerm.asc(t.username)])).watch();
  Future<void> savePlayer(
    String username,
    String displayName,
    String profile,
    String stats,
  ) => db
      .into(db.players)
      .insertOnConflictUpdate(
        PlayersCompanion.insert(
          username: username,
          displayName: displayName,
          profileJson: profile,
          statsJson: stats,
        ),
      )
      .then((_) {});
  Future<SyncState?> checkpoint(String name, String url) =>
      (db.select(db.syncStates)
            ..where((t) => t.username.equals(name) & t.archiveUrl.equals(url)))
          .getSingleOrNull();
  Future<void> markChecked(String name, String url) =>
      (db.update(db.syncStates)
            ..where((t) => t.username.equals(name) & t.archiveUrl.equals(url)))
          .write(SyncStatesCompanion(checkedAt: Value(DateTime.now())))
          .then((_) {});
  Future<void> saveArchive(
    String name,
    String url,
    ParsedArchive archive,
    String? etag,
    String? modified,
  ) => db.transaction(() async {
    await db.batch((batch) {
      for (final g in archive.games) {
        final row = GamesCompanion.insert(
          url: g.url,
          pgn: g.pgn,
          white: g.white,
          black: g.black,
          whiteRating: g.whiteRating,
          blackRating: g.blackRating,
          result: g.result,
          endTime: DateTime.fromMillisecondsSinceEpoch(
            g.endTime * 1000,
            isUtc: true,
          ),
          timeClass: g.timeClass,
          timeControl: g.timeControl,
          opening: g.opening,
          plyCount: g.plyCount,
        );
        batch.insert(
          db.games,
          row,
          onConflict: DoUpdate((_) => row, target: [db.games.url]),
        );
      }
      batch.insert(
        db.syncStates,
        SyncStatesCompanion.insert(
          username: name,
          archiveUrl: url,
          etag: Value(etag),
          modified: Value(modified),
          skipped: Value(archive.skipped),
          checkedAt: DateTime.now(),
        ),
        onConflict: DoUpdate(
          (_) => SyncStatesCompanion(
            etag: Value(etag),
            modified: Value(modified),
            skipped: Value(archive.skipped),
            checkedAt: Value(DateTime.now()),
          ),
        ),
      );
    });
  });
  Future<void> finish(String name) =>
      (db.update(db.players)..where((t) => t.username.equals(name)))
          .write(PlayersCompanion(lastSync: Value(DateTime.now())))
          .then((_) {});
  Expression<bool> _where(Games t, GameFilter f) =>
      (t.white.equals(f.username) | t.black.equals(f.username)) &
      (f.timeClass == null
          ? const Constant(true)
          : t.timeClass.equals(f.timeClass!)) &
      (f.opponent.isEmpty
          ? const Constant(true)
          : ((t.white.equals(f.username) &
                    t.black.contains(f.opponent.toLowerCase())) |
                (t.black.equals(f.username) &
                    t.white.contains(f.opponent.toLowerCase()))));
  Future<List<Game>> page(GameFilter filter, int offset) =>
      (db.select(db.games)
            ..where((t) => _where(t, filter))
            ..orderBy([
              (t) => OrderingTerm.desc(t.endTime),
              (t) => OrderingTerm.desc(t.id),
            ])
            ..limit(50, offset: offset))
          .get();
  Future<Game?> game(int id) =>
      (db.select(db.games)..where((t) => t.id.equals(id))).getSingleOrNull();
  Stream<GameSummary> watchSummary(String name) => db
      .customSelect(
        '''
    SELECT COUNT(*) AS total,
      COALESCE(SUM(CASE WHEN (white = ? AND result = '1-0') OR (black = ? AND result = '0-1') THEN 1 ELSE 0 END),0) AS wins,
      COALESCE(SUM(CASE WHEN result = '1/2-1/2' THEN 1 ELSE 0 END),0) AS draws
    FROM games WHERE white = ? OR black = ?
  ''',
        variables: [
          Variable(name),
          Variable(name),
          Variable(name),
          Variable(name),
        ],
        readsFrom: {db.games},
      )
      .watchSingle()
      .map((r) {
        final total = r.read<int>('total'),
            wins = r.read<int>('wins'),
            draws = r.read<int>('draws');
        return GameSummary(total, wins, draws, total - wins - draws);
      });
}
