import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:chessmate/data/database.dart';
import 'package:chessmate/data/game_store.dart';
import 'package:chessmate/sync/archive_parser.dart';
import 'package:chessmate/sync/chesscom_api.dart';
import 'package:chessmate/sync/sync_service.dart';

const jan = 'https://api.chess.com/pub/player/tester/games/2026/01';
const feb = 'https://api.chess.com/pub/player/tester/games/2026/02';
Map<String, dynamic> fixture(
  String url, {
  String result = '1-0',
  String rules = 'chess',
}) => {
  'url': url,
  'rules': rules,
  'end_time': 1769904000,
  'pgn':
      '[White "tester"]\n[Black "other"]\n[Result "$result"]\n\n1. e4 e5 2. Nf3 Nc6 $result',
  'white': {'username': 'Tester', 'rating': 1200},
  'black': {'username': 'other', 'rating': 1250},
  'time_class': 'rapid',
  'time_control': '600',
};
ApiResponse jsonResponse(
  Object value, [
  Map<String, String> headers = const {},
]) => ApiResponse(200, jsonEncode(value), headers);

class FakeTransport implements ApiTransport {
  FakeTransport(this.respond);
  final ApiResponse Function(Uri, Map<String, String>) respond;
  final calls = <(Uri, Map<String, String>)>[];
  @override
  Future<ApiResponse> get(Uri uri, Map<String, String> headers) async {
    calls.add((uri, headers));
    return respond(uri, headers);
  }

  @override
  void close() {}
}

ApiResponse? metadata(Uri uri) {
  if (uri.path.endsWith('/stats')) return jsonResponse({});
  if (uri.path.endsWith('/archives')) {
    return jsonResponse({
      'archives': [jan, feb],
    });
  }
  if (uri.path.endsWith('/tester')) return jsonResponse({'username': 'tester'});
  return null;
}

void main() {
  test('Validation pseudonyme et restriction du domaine API', () {
    expect(ChessComApi.normalizeUsername(' ImFIXAR '), 'imfixar');
    expect(
      () => ChessComApi.normalizeUsername('https://chess.com/x'),
      throwsA(isA<ApiException>()),
    );
    expect(
      () => ChessComApi.validateUri(
        Uri.parse('https://example.com/pub/player/a'),
      ),
      throwsA(isA<ApiException>()),
    );
  });
  test('Parsing : exclut parties en cours, variantes et PGN illégaux', () {
    final broken = fixture('bad')..['pgn'] = '[Result "1-0"]\n\n1. e5 1-0';
    final archive = parseArchive((
      jsonEncode({
        'games': [
          fixture('valid'),
          fixture('live', result: '*'),
          fixture('960', rules: 'chess960'),
          broken,
        ],
      }),
      'tester',
    ));
    expect(archive.games.single.plyCount, 4);
    expect(archive.skipped, 3);
  });
  test('Import, déduplication, cache 304, filtres et statistiques', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final store = GameStore(db);
    final transport = FakeTransport(
      (uri, headers) =>
          metadata(uri) ??
          (headers['If-None-Match'] == 'v1'
              ? const ApiResponse(304, '', {})
              : jsonResponse(
                  {
                    'games': [fixture(uri.toString())],
                  },
                  {'etag': 'v1'},
                )),
    );
    final service = SyncService(ChessComApi(transport), store);
    await service.run('Tester', SyncToken(), (_) {});
    await service.run('tester', SyncToken(), (_) {});
    expect((await store.page(const GameFilter('tester'), 0)).length, 2);
    expect(
      transport.calls.where((c) => c.$2['If-None-Match'] == 'v1').length,
      2,
    );
    final summary = await store.watchSummary('tester').first;
    expect(summary.total, 2);
    expect(summary.wins, 2);
    expect(summary.losses, 0);
    expect(
      await store.page(const GameFilter('tester', timeClass: 'blitz'), 0),
      isEmpty,
    );
    expect(
      (await store.page(const GameFilter('tester', opponent: 'oth'), 0)).length,
      2,
    );
    // Même archive renvoyée en 200 : aucune duplication.
    await store.saveArchive(
      'tester',
      feb,
      parseArchive((
        jsonEncode({
          'games': [fixture(feb)],
        }),
        'tester',
      )),
      'v2',
      null,
    );
    expect((await store.page(const GameFilter('tester'), 0)).length, 2);
  });
  test('Interruption après une archive puis reprise', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final store = GameStore(db);
    var fail = true;
    final transport = FakeTransport((uri, headers) {
      final meta = metadata(uri);
      if (meta != null) return meta;
      if (uri.toString() == jan && fail) throw const SocketException('offline');
      return headers.containsKey('If-None-Match')
          ? const ApiResponse(304, '', {})
          : jsonResponse(
              {
                'games': [fixture(uri.toString())],
              },
              {'etag': 'v1'},
            );
    });
    final service = SyncService(ChessComApi(transport), store);
    await expectLater(
      service.run('tester', SyncToken(), (_) {}),
      throwsA(isA<ApiException>()),
    );
    expect((await store.page(const GameFilter('tester'), 0)).length, 1);
    expect((await store.watchPlayers().first).single.lastSync, isNull);
    fail = false;
    await service.run('tester', SyncToken(), (_) {});
    expect((await store.page(const GameFilter('tester'), 0)).length, 2);
    expect((await store.watchPlayers().first).single.lastSync, isNotNull);
  });
  test(
    'Annulation conserve le checkpoint et ne commence pas le mois suivant',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final token = SyncToken();
      final store = GameStore(db);
      final transport = FakeTransport(
        (uri, headers) =>
            metadata(uri) ??
            jsonResponse({
              'games': [fixture(uri.toString())],
            }),
      );
      await expectLater(
        SyncService(ChessComApi(transport), store).run('tester', token, (p) {
          if (p.completed == 1) token.cancelled = true;
        }),
        throwsA(isA<SyncCancelled>()),
      );
      expect((await store.page(const GameFilter('tester'), 0)).length, 1);
      expect(transport.calls.any((c) => c.$1.toString() == jan), isFalse);
    },
  );
  test('HTTP 429 respecte Retry-After et limite les tentatives', () async {
    var attempts = 0;
    final transport = FakeTransport(
      (uri, headers) => ++attempts == 1
          ? const ApiResponse(429, '', {'retry-after': '0'})
          : jsonResponse({}),
    );
    await ChessComApi(transport)
        .get(ChessComApi.endpoint('tester'), SyncToken());
    expect(attempts, 2);
    final denied = FakeTransport(
      (_, _) => const ApiResponse(429, '', {'retry-after': '120'}),
    );
    await expectLater(
      ChessComApi(denied).get(ChessComApi.endpoint('tester'), SyncToken()),
      throwsA(isA<ApiException>()),
    );
    expect(denied.calls.length, 1);
  });
  test('Migration v1 vers v2 conserve les analyses existantes', () async {
    final db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute('''CREATE TABLE position_evaluations (
        id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, fen TEXT NOT NULL,
        engine TEXT NOT NULL DEFAULT 'Stockfish 18', budget_ms INTEGER NOT NULL,
        depth INTEGER NOT NULL, cp INTEGER, mate INTEGER, best_move TEXT NOT NULL,
        pv TEXT NOT NULL, elapsed_ms INTEGER NOT NULL, created_at INTEGER NOT NULL DEFAULT (strftime('%s',CURRENT_TIMESTAMP)),
        UNIQUE(fen,engine,budget_ms))''');
          raw.execute(
            "INSERT INTO position_evaluations (fen,budget_ms,depth,cp,best_move,pv,elapsed_ms) VALUES ('initial',1000,13,47,'e2e4','e2e4',1000)",
          );
          raw.execute('PRAGMA user_version = 1');
        },
      ),
    );
    addTearDown(db.close);
    expect((await db.recent()).single.cp, 47);
    await GameStore(db).savePlayer('tester', 'Tester', '{}', '{}');
    expect(
      (await GameStore(db).watchPlayers().first).single.username,
      'tester',
    );
    final indexes = await db
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type='index' AND name LIKE 'games_%_date'",
        )
        .get();
    expect(indexes.length, 2);
  });
}
