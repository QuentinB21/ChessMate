import 'package:drift/drift.dart';

class Players extends Table {
  TextColumn get username => text()();
  TextColumn get displayName => text()();
  TextColumn get profileJson => text()();
  TextColumn get statsJson => text()();
  DateTimeColumn get lastSync => dateTime().nullable()();
  @override
  Set<Column> get primaryKey => {username};
}

@TableIndex(name: 'games_white_date', columns: {#white, #endTime})
@TableIndex(name: 'games_black_date', columns: {#black, #endTime})
class Games extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get url => text().unique()();
  TextColumn get pgn => text()();
  TextColumn get white => text()();
  TextColumn get black => text()();
  IntColumn get whiteRating => integer()();
  IntColumn get blackRating => integer()();
  TextColumn get result => text()();
  DateTimeColumn get endTime => dateTime()();
  TextColumn get timeClass => text()();
  TextColumn get timeControl => text()();
  TextColumn get opening => text()();
  IntColumn get plyCount => integer()();
}

class SyncStates extends Table {
  TextColumn get username => text().references(Players, #username)();
  TextColumn get archiveUrl => text()();
  TextColumn get etag => text().nullable()();
  TextColumn get modified => text().nullable()();
  IntColumn get skipped => integer().withDefault(const Constant(0))();
  DateTimeColumn get checkedAt => dateTime()();
  @override
  Set<Column> get primaryKey => {username, archiveUrl};
}
