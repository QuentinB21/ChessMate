import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';

import '../domain/evaluation.dart';
import 'sync_tables.dart';
part 'database.g.dart';

class PositionEvaluations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fen => text()();
  TextColumn get engine => text().withDefault(const Constant('Stockfish 18'))();
  IntColumn get budgetMs => integer()();
  IntColumn get depth => integer()();
  IntColumn get cp => integer().nullable()();
  IntColumn get mate => integer().nullable()();
  TextColumn get bestMove => text()();
  TextColumn get pv => text()();
  IntColumn get elapsedMs => integer()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  @override
  List<Set<Column>> get uniqueKeys => [
    {fen, engine, budgetMs},
  ];
}

@DriftDatabase(tables: [PositionEvaluations, Players, Games, SyncStates])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            LazyDatabase(() async {
              final dir = await getApplicationSupportDirectory();
              return NativeDatabase.createInBackground(
                File('${dir.path}/chessmate.sqlite'),
              );
            }),
      );
  @override
  int get schemaVersion => 2;
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(players);
        await m.createTable(games);
        await m.createTable(syncStates);
        await m.createIndex(gamesWhiteDate);
        await m.createIndex(gamesBlackDate);
      }
    },
    beforeOpen: (_) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
  Future<void> save(Evaluation e, int budget) async {
    final row = PositionEvaluationsCompanion.insert(
      fen: e.fen,
      budgetMs: budget,
      depth: e.depth,
      cp: Value(e.cp),
      mate: Value(e.mate),
      bestMove: e.bestMove,
      pv: e.pv,
      elapsedMs: e.elapsedMs,
      createdAt: Value(DateTime.now()),
    );
    await into(positionEvaluations).insert(
      row,
      onConflict: DoUpdate(
        (_) => row,
        target: [
          positionEvaluations.fen,
          positionEvaluations.engine,
          positionEvaluations.budgetMs,
        ],
      ),
    );
  }

  Future<List<PositionEvaluation>> recent() =>
      (select(positionEvaluations)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
            ..limit(30))
          .get();
}
