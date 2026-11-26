// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $PositionEvaluationsTable extends PositionEvaluations
    with TableInfo<$PositionEvaluationsTable, PositionEvaluation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PositionEvaluationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _fenMeta = const VerificationMeta('fen');
  @override
  late final GeneratedColumn<String> fen = GeneratedColumn<String>(
    'fen',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _engineMeta = const VerificationMeta('engine');
  @override
  late final GeneratedColumn<String> engine = GeneratedColumn<String>(
    'engine',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Stockfish 18'),
  );
  static const VerificationMeta _budgetMsMeta = const VerificationMeta(
    'budgetMs',
  );
  @override
  late final GeneratedColumn<int> budgetMs = GeneratedColumn<int>(
    'budget_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _depthMeta = const VerificationMeta('depth');
  @override
  late final GeneratedColumn<int> depth = GeneratedColumn<int>(
    'depth',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cpMeta = const VerificationMeta('cp');
  @override
  late final GeneratedColumn<int> cp = GeneratedColumn<int>(
    'cp',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mateMeta = const VerificationMeta('mate');
  @override
  late final GeneratedColumn<int> mate = GeneratedColumn<int>(
    'mate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bestMoveMeta = const VerificationMeta(
    'bestMove',
  );
  @override
  late final GeneratedColumn<String> bestMove = GeneratedColumn<String>(
    'best_move',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pvMeta = const VerificationMeta('pv');
  @override
  late final GeneratedColumn<String> pv = GeneratedColumn<String>(
    'pv',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _elapsedMsMeta = const VerificationMeta(
    'elapsedMs',
  );
  @override
  late final GeneratedColumn<int> elapsedMs = GeneratedColumn<int>(
    'elapsed_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    fen,
    engine,
    budgetMs,
    depth,
    cp,
    mate,
    bestMove,
    pv,
    elapsedMs,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'position_evaluations';
  @override
  VerificationContext validateIntegrity(
    Insertable<PositionEvaluation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('fen')) {
      context.handle(
        _fenMeta,
        fen.isAcceptableOrUnknown(data['fen']!, _fenMeta),
      );
    } else if (isInserting) {
      context.missing(_fenMeta);
    }
    if (data.containsKey('engine')) {
      context.handle(
        _engineMeta,
        engine.isAcceptableOrUnknown(data['engine']!, _engineMeta),
      );
    }
    if (data.containsKey('budget_ms')) {
      context.handle(
        _budgetMsMeta,
        budgetMs.isAcceptableOrUnknown(data['budget_ms']!, _budgetMsMeta),
      );
    } else if (isInserting) {
      context.missing(_budgetMsMeta);
    }
    if (data.containsKey('depth')) {
      context.handle(
        _depthMeta,
        depth.isAcceptableOrUnknown(data['depth']!, _depthMeta),
      );
    } else if (isInserting) {
      context.missing(_depthMeta);
    }
    if (data.containsKey('cp')) {
      context.handle(_cpMeta, cp.isAcceptableOrUnknown(data['cp']!, _cpMeta));
    }
    if (data.containsKey('mate')) {
      context.handle(
        _mateMeta,
        mate.isAcceptableOrUnknown(data['mate']!, _mateMeta),
      );
    }
    if (data.containsKey('best_move')) {
      context.handle(
        _bestMoveMeta,
        bestMove.isAcceptableOrUnknown(data['best_move']!, _bestMoveMeta),
      );
    } else if (isInserting) {
      context.missing(_bestMoveMeta);
    }
    if (data.containsKey('pv')) {
      context.handle(_pvMeta, pv.isAcceptableOrUnknown(data['pv']!, _pvMeta));
    } else if (isInserting) {
      context.missing(_pvMeta);
    }
    if (data.containsKey('elapsed_ms')) {
      context.handle(
        _elapsedMsMeta,
        elapsedMs.isAcceptableOrUnknown(data['elapsed_ms']!, _elapsedMsMeta),
      );
    } else if (isInserting) {
      context.missing(_elapsedMsMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {fen, engine, budgetMs},
  ];
  @override
  PositionEvaluation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PositionEvaluation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      fen: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fen'],
      )!,
      engine: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}engine'],
      )!,
      budgetMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}budget_ms'],
      )!,
      depth: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}depth'],
      )!,
      cp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cp'],
      ),
      mate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mate'],
      ),
      bestMove: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}best_move'],
      )!,
      pv: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pv'],
      )!,
      elapsedMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}elapsed_ms'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PositionEvaluationsTable createAlias(String alias) {
    return $PositionEvaluationsTable(attachedDatabase, alias);
  }
}

class PositionEvaluation extends DataClass
    implements Insertable<PositionEvaluation> {
  final int id;
  final String fen;
  final String engine;
  final int budgetMs;
  final int depth;
  final int? cp;
  final int? mate;
  final String bestMove;
  final String pv;
  final int elapsedMs;
  final DateTime createdAt;
  const PositionEvaluation({
    required this.id,
    required this.fen,
    required this.engine,
    required this.budgetMs,
    required this.depth,
    this.cp,
    this.mate,
    required this.bestMove,
    required this.pv,
    required this.elapsedMs,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['fen'] = Variable<String>(fen);
    map['engine'] = Variable<String>(engine);
    map['budget_ms'] = Variable<int>(budgetMs);
    map['depth'] = Variable<int>(depth);
    if (!nullToAbsent || cp != null) {
      map['cp'] = Variable<int>(cp);
    }
    if (!nullToAbsent || mate != null) {
      map['mate'] = Variable<int>(mate);
    }
    map['best_move'] = Variable<String>(bestMove);
    map['pv'] = Variable<String>(pv);
    map['elapsed_ms'] = Variable<int>(elapsedMs);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PositionEvaluationsCompanion toCompanion(bool nullToAbsent) {
    return PositionEvaluationsCompanion(
      id: Value(id),
      fen: Value(fen),
      engine: Value(engine),
      budgetMs: Value(budgetMs),
      depth: Value(depth),
      cp: cp == null && nullToAbsent ? const Value.absent() : Value(cp),
      mate: mate == null && nullToAbsent ? const Value.absent() : Value(mate),
      bestMove: Value(bestMove),
      pv: Value(pv),
      elapsedMs: Value(elapsedMs),
      createdAt: Value(createdAt),
    );
  }

  factory PositionEvaluation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PositionEvaluation(
      id: serializer.fromJson<int>(json['id']),
      fen: serializer.fromJson<String>(json['fen']),
      engine: serializer.fromJson<String>(json['engine']),
      budgetMs: serializer.fromJson<int>(json['budgetMs']),
      depth: serializer.fromJson<int>(json['depth']),
      cp: serializer.fromJson<int?>(json['cp']),
      mate: serializer.fromJson<int?>(json['mate']),
      bestMove: serializer.fromJson<String>(json['bestMove']),
      pv: serializer.fromJson<String>(json['pv']),
      elapsedMs: serializer.fromJson<int>(json['elapsedMs']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fen': serializer.toJson<String>(fen),
      'engine': serializer.toJson<String>(engine),
      'budgetMs': serializer.toJson<int>(budgetMs),
      'depth': serializer.toJson<int>(depth),
      'cp': serializer.toJson<int?>(cp),
      'mate': serializer.toJson<int?>(mate),
      'bestMove': serializer.toJson<String>(bestMove),
      'pv': serializer.toJson<String>(pv),
      'elapsedMs': serializer.toJson<int>(elapsedMs),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PositionEvaluation copyWith({
    int? id,
    String? fen,
    String? engine,
    int? budgetMs,
    int? depth,
    Value<int?> cp = const Value.absent(),
    Value<int?> mate = const Value.absent(),
    String? bestMove,
    String? pv,
    int? elapsedMs,
    DateTime? createdAt,
  }) => PositionEvaluation(
    id: id ?? this.id,
    fen: fen ?? this.fen,
    engine: engine ?? this.engine,
    budgetMs: budgetMs ?? this.budgetMs,
    depth: depth ?? this.depth,
    cp: cp.present ? cp.value : this.cp,
    mate: mate.present ? mate.value : this.mate,
    bestMove: bestMove ?? this.bestMove,
    pv: pv ?? this.pv,
    elapsedMs: elapsedMs ?? this.elapsedMs,
    createdAt: createdAt ?? this.createdAt,
  );
  PositionEvaluation copyWithCompanion(PositionEvaluationsCompanion data) {
    return PositionEvaluation(
      id: data.id.present ? data.id.value : this.id,
      fen: data.fen.present ? data.fen.value : this.fen,
      engine: data.engine.present ? data.engine.value : this.engine,
      budgetMs: data.budgetMs.present ? data.budgetMs.value : this.budgetMs,
      depth: data.depth.present ? data.depth.value : this.depth,
      cp: data.cp.present ? data.cp.value : this.cp,
      mate: data.mate.present ? data.mate.value : this.mate,
      bestMove: data.bestMove.present ? data.bestMove.value : this.bestMove,
      pv: data.pv.present ? data.pv.value : this.pv,
      elapsedMs: data.elapsedMs.present ? data.elapsedMs.value : this.elapsedMs,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PositionEvaluation(')
          ..write('id: $id, ')
          ..write('fen: $fen, ')
          ..write('engine: $engine, ')
          ..write('budgetMs: $budgetMs, ')
          ..write('depth: $depth, ')
          ..write('cp: $cp, ')
          ..write('mate: $mate, ')
          ..write('bestMove: $bestMove, ')
          ..write('pv: $pv, ')
          ..write('elapsedMs: $elapsedMs, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    fen,
    engine,
    budgetMs,
    depth,
    cp,
    mate,
    bestMove,
    pv,
    elapsedMs,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PositionEvaluation &&
          other.id == this.id &&
          other.fen == this.fen &&
          other.engine == this.engine &&
          other.budgetMs == this.budgetMs &&
          other.depth == this.depth &&
          other.cp == this.cp &&
          other.mate == this.mate &&
          other.bestMove == this.bestMove &&
          other.pv == this.pv &&
          other.elapsedMs == this.elapsedMs &&
          other.createdAt == this.createdAt);
}

class PositionEvaluationsCompanion extends UpdateCompanion<PositionEvaluation> {
  final Value<int> id;
  final Value<String> fen;
  final Value<String> engine;
  final Value<int> budgetMs;
  final Value<int> depth;
  final Value<int?> cp;
  final Value<int?> mate;
  final Value<String> bestMove;
  final Value<String> pv;
  final Value<int> elapsedMs;
  final Value<DateTime> createdAt;
  const PositionEvaluationsCompanion({
    this.id = const Value.absent(),
    this.fen = const Value.absent(),
    this.engine = const Value.absent(),
    this.budgetMs = const Value.absent(),
    this.depth = const Value.absent(),
    this.cp = const Value.absent(),
    this.mate = const Value.absent(),
    this.bestMove = const Value.absent(),
    this.pv = const Value.absent(),
    this.elapsedMs = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PositionEvaluationsCompanion.insert({
    this.id = const Value.absent(),
    required String fen,
    this.engine = const Value.absent(),
    required int budgetMs,
    required int depth,
    this.cp = const Value.absent(),
    this.mate = const Value.absent(),
    required String bestMove,
    required String pv,
    required int elapsedMs,
    this.createdAt = const Value.absent(),
  }) : fen = Value(fen),
       budgetMs = Value(budgetMs),
       depth = Value(depth),
       bestMove = Value(bestMove),
       pv = Value(pv),
       elapsedMs = Value(elapsedMs);
  static Insertable<PositionEvaluation> custom({
    Expression<int>? id,
    Expression<String>? fen,
    Expression<String>? engine,
    Expression<int>? budgetMs,
    Expression<int>? depth,
    Expression<int>? cp,
    Expression<int>? mate,
    Expression<String>? bestMove,
    Expression<String>? pv,
    Expression<int>? elapsedMs,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fen != null) 'fen': fen,
      if (engine != null) 'engine': engine,
      if (budgetMs != null) 'budget_ms': budgetMs,
      if (depth != null) 'depth': depth,
      if (cp != null) 'cp': cp,
      if (mate != null) 'mate': mate,
      if (bestMove != null) 'best_move': bestMove,
      if (pv != null) 'pv': pv,
      if (elapsedMs != null) 'elapsed_ms': elapsedMs,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PositionEvaluationsCompanion copyWith({
    Value<int>? id,
    Value<String>? fen,
    Value<String>? engine,
    Value<int>? budgetMs,
    Value<int>? depth,
    Value<int?>? cp,
    Value<int?>? mate,
    Value<String>? bestMove,
    Value<String>? pv,
    Value<int>? elapsedMs,
    Value<DateTime>? createdAt,
  }) {
    return PositionEvaluationsCompanion(
      id: id ?? this.id,
      fen: fen ?? this.fen,
      engine: engine ?? this.engine,
      budgetMs: budgetMs ?? this.budgetMs,
      depth: depth ?? this.depth,
      cp: cp ?? this.cp,
      mate: mate ?? this.mate,
      bestMove: bestMove ?? this.bestMove,
      pv: pv ?? this.pv,
      elapsedMs: elapsedMs ?? this.elapsedMs,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fen.present) {
      map['fen'] = Variable<String>(fen.value);
    }
    if (engine.present) {
      map['engine'] = Variable<String>(engine.value);
    }
    if (budgetMs.present) {
      map['budget_ms'] = Variable<int>(budgetMs.value);
    }
    if (depth.present) {
      map['depth'] = Variable<int>(depth.value);
    }
    if (cp.present) {
      map['cp'] = Variable<int>(cp.value);
    }
    if (mate.present) {
      map['mate'] = Variable<int>(mate.value);
    }
    if (bestMove.present) {
      map['best_move'] = Variable<String>(bestMove.value);
    }
    if (pv.present) {
      map['pv'] = Variable<String>(pv.value);
    }
    if (elapsedMs.present) {
      map['elapsed_ms'] = Variable<int>(elapsedMs.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PositionEvaluationsCompanion(')
          ..write('id: $id, ')
          ..write('fen: $fen, ')
          ..write('engine: $engine, ')
          ..write('budgetMs: $budgetMs, ')
          ..write('depth: $depth, ')
          ..write('cp: $cp, ')
          ..write('mate: $mate, ')
          ..write('bestMove: $bestMove, ')
          ..write('pv: $pv, ')
          ..write('elapsedMs: $elapsedMs, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PlayersTable extends Players with TableInfo<$PlayersTable, Player> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlayersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileJsonMeta = const VerificationMeta(
    'profileJson',
  );
  @override
  late final GeneratedColumn<String> profileJson = GeneratedColumn<String>(
    'profile_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statsJsonMeta = const VerificationMeta(
    'statsJson',
  );
  @override
  late final GeneratedColumn<String> statsJson = GeneratedColumn<String>(
    'stats_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastSyncMeta = const VerificationMeta(
    'lastSync',
  );
  @override
  late final GeneratedColumn<DateTime> lastSync = GeneratedColumn<DateTime>(
    'last_sync',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    username,
    displayName,
    profileJson,
    statsJson,
    lastSync,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'players';
  @override
  VerificationContext validateIntegrity(
    Insertable<Player> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('profile_json')) {
      context.handle(
        _profileJsonMeta,
        profileJson.isAcceptableOrUnknown(
          data['profile_json']!,
          _profileJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_profileJsonMeta);
    }
    if (data.containsKey('stats_json')) {
      context.handle(
        _statsJsonMeta,
        statsJson.isAcceptableOrUnknown(data['stats_json']!, _statsJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_statsJsonMeta);
    }
    if (data.containsKey('last_sync')) {
      context.handle(
        _lastSyncMeta,
        lastSync.isAcceptableOrUnknown(data['last_sync']!, _lastSyncMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {username};
  @override
  Player map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Player(
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      profileJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_json'],
      )!,
      statsJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}stats_json'],
      )!,
      lastSync: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_sync'],
      ),
    );
  }

  @override
  $PlayersTable createAlias(String alias) {
    return $PlayersTable(attachedDatabase, alias);
  }
}

class Player extends DataClass implements Insertable<Player> {
  final String username;
  final String displayName;
  final String profileJson;
  final String statsJson;
  final DateTime? lastSync;
  const Player({
    required this.username,
    required this.displayName,
    required this.profileJson,
    required this.statsJson,
    this.lastSync,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['username'] = Variable<String>(username);
    map['display_name'] = Variable<String>(displayName);
    map['profile_json'] = Variable<String>(profileJson);
    map['stats_json'] = Variable<String>(statsJson);
    if (!nullToAbsent || lastSync != null) {
      map['last_sync'] = Variable<DateTime>(lastSync);
    }
    return map;
  }

  PlayersCompanion toCompanion(bool nullToAbsent) {
    return PlayersCompanion(
      username: Value(username),
      displayName: Value(displayName),
      profileJson: Value(profileJson),
      statsJson: Value(statsJson),
      lastSync: lastSync == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSync),
    );
  }

  factory Player.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Player(
      username: serializer.fromJson<String>(json['username']),
      displayName: serializer.fromJson<String>(json['displayName']),
      profileJson: serializer.fromJson<String>(json['profileJson']),
      statsJson: serializer.fromJson<String>(json['statsJson']),
      lastSync: serializer.fromJson<DateTime?>(json['lastSync']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'username': serializer.toJson<String>(username),
      'displayName': serializer.toJson<String>(displayName),
      'profileJson': serializer.toJson<String>(profileJson),
      'statsJson': serializer.toJson<String>(statsJson),
      'lastSync': serializer.toJson<DateTime?>(lastSync),
    };
  }

  Player copyWith({
    String? username,
    String? displayName,
    String? profileJson,
    String? statsJson,
    Value<DateTime?> lastSync = const Value.absent(),
  }) => Player(
    username: username ?? this.username,
    displayName: displayName ?? this.displayName,
    profileJson: profileJson ?? this.profileJson,
    statsJson: statsJson ?? this.statsJson,
    lastSync: lastSync.present ? lastSync.value : this.lastSync,
  );
  Player copyWithCompanion(PlayersCompanion data) {
    return Player(
      username: data.username.present ? data.username.value : this.username,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      profileJson: data.profileJson.present
          ? data.profileJson.value
          : this.profileJson,
      statsJson: data.statsJson.present ? data.statsJson.value : this.statsJson,
      lastSync: data.lastSync.present ? data.lastSync.value : this.lastSync,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Player(')
          ..write('username: $username, ')
          ..write('displayName: $displayName, ')
          ..write('profileJson: $profileJson, ')
          ..write('statsJson: $statsJson, ')
          ..write('lastSync: $lastSync')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(username, displayName, profileJson, statsJson, lastSync);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Player &&
          other.username == this.username &&
          other.displayName == this.displayName &&
          other.profileJson == this.profileJson &&
          other.statsJson == this.statsJson &&
          other.lastSync == this.lastSync);
}

class PlayersCompanion extends UpdateCompanion<Player> {
  final Value<String> username;
  final Value<String> displayName;
  final Value<String> profileJson;
  final Value<String> statsJson;
  final Value<DateTime?> lastSync;
  final Value<int> rowid;
  const PlayersCompanion({
    this.username = const Value.absent(),
    this.displayName = const Value.absent(),
    this.profileJson = const Value.absent(),
    this.statsJson = const Value.absent(),
    this.lastSync = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlayersCompanion.insert({
    required String username,
    required String displayName,
    required String profileJson,
    required String statsJson,
    this.lastSync = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : username = Value(username),
       displayName = Value(displayName),
       profileJson = Value(profileJson),
       statsJson = Value(statsJson);
  static Insertable<Player> custom({
    Expression<String>? username,
    Expression<String>? displayName,
    Expression<String>? profileJson,
    Expression<String>? statsJson,
    Expression<DateTime>? lastSync,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (username != null) 'username': username,
      if (displayName != null) 'display_name': displayName,
      if (profileJson != null) 'profile_json': profileJson,
      if (statsJson != null) 'stats_json': statsJson,
      if (lastSync != null) 'last_sync': lastSync,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlayersCompanion copyWith({
    Value<String>? username,
    Value<String>? displayName,
    Value<String>? profileJson,
    Value<String>? statsJson,
    Value<DateTime?>? lastSync,
    Value<int>? rowid,
  }) {
    return PlayersCompanion(
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      profileJson: profileJson ?? this.profileJson,
      statsJson: statsJson ?? this.statsJson,
      lastSync: lastSync ?? this.lastSync,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (profileJson.present) {
      map['profile_json'] = Variable<String>(profileJson.value);
    }
    if (statsJson.present) {
      map['stats_json'] = Variable<String>(statsJson.value);
    }
    if (lastSync.present) {
      map['last_sync'] = Variable<DateTime>(lastSync.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlayersCompanion(')
          ..write('username: $username, ')
          ..write('displayName: $displayName, ')
          ..write('profileJson: $profileJson, ')
          ..write('statsJson: $statsJson, ')
          ..write('lastSync: $lastSync, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GamesTable extends Games with TableInfo<$GamesTable, Game> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GamesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _pgnMeta = const VerificationMeta('pgn');
  @override
  late final GeneratedColumn<String> pgn = GeneratedColumn<String>(
    'pgn',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _whiteMeta = const VerificationMeta('white');
  @override
  late final GeneratedColumn<String> white = GeneratedColumn<String>(
    'white',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blackMeta = const VerificationMeta('black');
  @override
  late final GeneratedColumn<String> black = GeneratedColumn<String>(
    'black',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _whiteRatingMeta = const VerificationMeta(
    'whiteRating',
  );
  @override
  late final GeneratedColumn<int> whiteRating = GeneratedColumn<int>(
    'white_rating',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _blackRatingMeta = const VerificationMeta(
    'blackRating',
  );
  @override
  late final GeneratedColumn<int> blackRating = GeneratedColumn<int>(
    'black_rating',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _resultMeta = const VerificationMeta('result');
  @override
  late final GeneratedColumn<String> result = GeneratedColumn<String>(
    'result',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endTimeMeta = const VerificationMeta(
    'endTime',
  );
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
    'end_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timeClassMeta = const VerificationMeta(
    'timeClass',
  );
  @override
  late final GeneratedColumn<String> timeClass = GeneratedColumn<String>(
    'time_class',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timeControlMeta = const VerificationMeta(
    'timeControl',
  );
  @override
  late final GeneratedColumn<String> timeControl = GeneratedColumn<String>(
    'time_control',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _openingMeta = const VerificationMeta(
    'opening',
  );
  @override
  late final GeneratedColumn<String> opening = GeneratedColumn<String>(
    'opening',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plyCountMeta = const VerificationMeta(
    'plyCount',
  );
  @override
  late final GeneratedColumn<int> plyCount = GeneratedColumn<int>(
    'ply_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    url,
    pgn,
    white,
    black,
    whiteRating,
    blackRating,
    result,
    endTime,
    timeClass,
    timeControl,
    opening,
    plyCount,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'games';
  @override
  VerificationContext validateIntegrity(
    Insertable<Game> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('pgn')) {
      context.handle(
        _pgnMeta,
        pgn.isAcceptableOrUnknown(data['pgn']!, _pgnMeta),
      );
    } else if (isInserting) {
      context.missing(_pgnMeta);
    }
    if (data.containsKey('white')) {
      context.handle(
        _whiteMeta,
        white.isAcceptableOrUnknown(data['white']!, _whiteMeta),
      );
    } else if (isInserting) {
      context.missing(_whiteMeta);
    }
    if (data.containsKey('black')) {
      context.handle(
        _blackMeta,
        black.isAcceptableOrUnknown(data['black']!, _blackMeta),
      );
    } else if (isInserting) {
      context.missing(_blackMeta);
    }
    if (data.containsKey('white_rating')) {
      context.handle(
        _whiteRatingMeta,
        whiteRating.isAcceptableOrUnknown(
          data['white_rating']!,
          _whiteRatingMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_whiteRatingMeta);
    }
    if (data.containsKey('black_rating')) {
      context.handle(
        _blackRatingMeta,
        blackRating.isAcceptableOrUnknown(
          data['black_rating']!,
          _blackRatingMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_blackRatingMeta);
    }
    if (data.containsKey('result')) {
      context.handle(
        _resultMeta,
        result.isAcceptableOrUnknown(data['result']!, _resultMeta),
      );
    } else if (isInserting) {
      context.missing(_resultMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(
        _endTimeMeta,
        endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_endTimeMeta);
    }
    if (data.containsKey('time_class')) {
      context.handle(
        _timeClassMeta,
        timeClass.isAcceptableOrUnknown(data['time_class']!, _timeClassMeta),
      );
    } else if (isInserting) {
      context.missing(_timeClassMeta);
    }
    if (data.containsKey('time_control')) {
      context.handle(
        _timeControlMeta,
        timeControl.isAcceptableOrUnknown(
          data['time_control']!,
          _timeControlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timeControlMeta);
    }
    if (data.containsKey('opening')) {
      context.handle(
        _openingMeta,
        opening.isAcceptableOrUnknown(data['opening']!, _openingMeta),
      );
    } else if (isInserting) {
      context.missing(_openingMeta);
    }
    if (data.containsKey('ply_count')) {
      context.handle(
        _plyCountMeta,
        plyCount.isAcceptableOrUnknown(data['ply_count']!, _plyCountMeta),
      );
    } else if (isInserting) {
      context.missing(_plyCountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Game map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Game(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      pgn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pgn'],
      )!,
      white: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}white'],
      )!,
      black: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}black'],
      )!,
      whiteRating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}white_rating'],
      )!,
      blackRating: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}black_rating'],
      )!,
      result: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}result'],
      )!,
      endTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_time'],
      )!,
      timeClass: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time_class'],
      )!,
      timeControl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}time_control'],
      )!,
      opening: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}opening'],
      )!,
      plyCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ply_count'],
      )!,
    );
  }

  @override
  $GamesTable createAlias(String alias) {
    return $GamesTable(attachedDatabase, alias);
  }
}

class Game extends DataClass implements Insertable<Game> {
  final int id;
  final String url;
  final String pgn;
  final String white;
  final String black;
  final int whiteRating;
  final int blackRating;
  final String result;
  final DateTime endTime;
  final String timeClass;
  final String timeControl;
  final String opening;
  final int plyCount;
  const Game({
    required this.id,
    required this.url,
    required this.pgn,
    required this.white,
    required this.black,
    required this.whiteRating,
    required this.blackRating,
    required this.result,
    required this.endTime,
    required this.timeClass,
    required this.timeControl,
    required this.opening,
    required this.plyCount,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['url'] = Variable<String>(url);
    map['pgn'] = Variable<String>(pgn);
    map['white'] = Variable<String>(white);
    map['black'] = Variable<String>(black);
    map['white_rating'] = Variable<int>(whiteRating);
    map['black_rating'] = Variable<int>(blackRating);
    map['result'] = Variable<String>(result);
    map['end_time'] = Variable<DateTime>(endTime);
    map['time_class'] = Variable<String>(timeClass);
    map['time_control'] = Variable<String>(timeControl);
    map['opening'] = Variable<String>(opening);
    map['ply_count'] = Variable<int>(plyCount);
    return map;
  }

  GamesCompanion toCompanion(bool nullToAbsent) {
    return GamesCompanion(
      id: Value(id),
      url: Value(url),
      pgn: Value(pgn),
      white: Value(white),
      black: Value(black),
      whiteRating: Value(whiteRating),
      blackRating: Value(blackRating),
      result: Value(result),
      endTime: Value(endTime),
      timeClass: Value(timeClass),
      timeControl: Value(timeControl),
      opening: Value(opening),
      plyCount: Value(plyCount),
    );
  }

  factory Game.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Game(
      id: serializer.fromJson<int>(json['id']),
      url: serializer.fromJson<String>(json['url']),
      pgn: serializer.fromJson<String>(json['pgn']),
      white: serializer.fromJson<String>(json['white']),
      black: serializer.fromJson<String>(json['black']),
      whiteRating: serializer.fromJson<int>(json['whiteRating']),
      blackRating: serializer.fromJson<int>(json['blackRating']),
      result: serializer.fromJson<String>(json['result']),
      endTime: serializer.fromJson<DateTime>(json['endTime']),
      timeClass: serializer.fromJson<String>(json['timeClass']),
      timeControl: serializer.fromJson<String>(json['timeControl']),
      opening: serializer.fromJson<String>(json['opening']),
      plyCount: serializer.fromJson<int>(json['plyCount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'url': serializer.toJson<String>(url),
      'pgn': serializer.toJson<String>(pgn),
      'white': serializer.toJson<String>(white),
      'black': serializer.toJson<String>(black),
      'whiteRating': serializer.toJson<int>(whiteRating),
      'blackRating': serializer.toJson<int>(blackRating),
      'result': serializer.toJson<String>(result),
      'endTime': serializer.toJson<DateTime>(endTime),
      'timeClass': serializer.toJson<String>(timeClass),
      'timeControl': serializer.toJson<String>(timeControl),
      'opening': serializer.toJson<String>(opening),
      'plyCount': serializer.toJson<int>(plyCount),
    };
  }

  Game copyWith({
    int? id,
    String? url,
    String? pgn,
    String? white,
    String? black,
    int? whiteRating,
    int? blackRating,
    String? result,
    DateTime? endTime,
    String? timeClass,
    String? timeControl,
    String? opening,
    int? plyCount,
  }) => Game(
    id: id ?? this.id,
    url: url ?? this.url,
    pgn: pgn ?? this.pgn,
    white: white ?? this.white,
    black: black ?? this.black,
    whiteRating: whiteRating ?? this.whiteRating,
    blackRating: blackRating ?? this.blackRating,
    result: result ?? this.result,
    endTime: endTime ?? this.endTime,
    timeClass: timeClass ?? this.timeClass,
    timeControl: timeControl ?? this.timeControl,
    opening: opening ?? this.opening,
    plyCount: plyCount ?? this.plyCount,
  );
  Game copyWithCompanion(GamesCompanion data) {
    return Game(
      id: data.id.present ? data.id.value : this.id,
      url: data.url.present ? data.url.value : this.url,
      pgn: data.pgn.present ? data.pgn.value : this.pgn,
      white: data.white.present ? data.white.value : this.white,
      black: data.black.present ? data.black.value : this.black,
      whiteRating: data.whiteRating.present
          ? data.whiteRating.value
          : this.whiteRating,
      blackRating: data.blackRating.present
          ? data.blackRating.value
          : this.blackRating,
      result: data.result.present ? data.result.value : this.result,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      timeClass: data.timeClass.present ? data.timeClass.value : this.timeClass,
      timeControl: data.timeControl.present
          ? data.timeControl.value
          : this.timeControl,
      opening: data.opening.present ? data.opening.value : this.opening,
      plyCount: data.plyCount.present ? data.plyCount.value : this.plyCount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Game(')
          ..write('id: $id, ')
          ..write('url: $url, ')
          ..write('pgn: $pgn, ')
          ..write('white: $white, ')
          ..write('black: $black, ')
          ..write('whiteRating: $whiteRating, ')
          ..write('blackRating: $blackRating, ')
          ..write('result: $result, ')
          ..write('endTime: $endTime, ')
          ..write('timeClass: $timeClass, ')
          ..write('timeControl: $timeControl, ')
          ..write('opening: $opening, ')
          ..write('plyCount: $plyCount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    url,
    pgn,
    white,
    black,
    whiteRating,
    blackRating,
    result,
    endTime,
    timeClass,
    timeControl,
    opening,
    plyCount,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Game &&
          other.id == this.id &&
          other.url == this.url &&
          other.pgn == this.pgn &&
          other.white == this.white &&
          other.black == this.black &&
          other.whiteRating == this.whiteRating &&
          other.blackRating == this.blackRating &&
          other.result == this.result &&
          other.endTime == this.endTime &&
          other.timeClass == this.timeClass &&
          other.timeControl == this.timeControl &&
          other.opening == this.opening &&
          other.plyCount == this.plyCount);
}

class GamesCompanion extends UpdateCompanion<Game> {
  final Value<int> id;
  final Value<String> url;
  final Value<String> pgn;
  final Value<String> white;
  final Value<String> black;
  final Value<int> whiteRating;
  final Value<int> blackRating;
  final Value<String> result;
  final Value<DateTime> endTime;
  final Value<String> timeClass;
  final Value<String> timeControl;
  final Value<String> opening;
  final Value<int> plyCount;
  const GamesCompanion({
    this.id = const Value.absent(),
    this.url = const Value.absent(),
    this.pgn = const Value.absent(),
    this.white = const Value.absent(),
    this.black = const Value.absent(),
    this.whiteRating = const Value.absent(),
    this.blackRating = const Value.absent(),
    this.result = const Value.absent(),
    this.endTime = const Value.absent(),
    this.timeClass = const Value.absent(),
    this.timeControl = const Value.absent(),
    this.opening = const Value.absent(),
    this.plyCount = const Value.absent(),
  });
  GamesCompanion.insert({
    this.id = const Value.absent(),
    required String url,
    required String pgn,
    required String white,
    required String black,
    required int whiteRating,
    required int blackRating,
    required String result,
    required DateTime endTime,
    required String timeClass,
    required String timeControl,
    required String opening,
    required int plyCount,
  }) : url = Value(url),
       pgn = Value(pgn),
       white = Value(white),
       black = Value(black),
       whiteRating = Value(whiteRating),
       blackRating = Value(blackRating),
       result = Value(result),
       endTime = Value(endTime),
       timeClass = Value(timeClass),
       timeControl = Value(timeControl),
       opening = Value(opening),
       plyCount = Value(plyCount);
  static Insertable<Game> custom({
    Expression<int>? id,
    Expression<String>? url,
    Expression<String>? pgn,
    Expression<String>? white,
    Expression<String>? black,
    Expression<int>? whiteRating,
    Expression<int>? blackRating,
    Expression<String>? result,
    Expression<DateTime>? endTime,
    Expression<String>? timeClass,
    Expression<String>? timeControl,
    Expression<String>? opening,
    Expression<int>? plyCount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (url != null) 'url': url,
      if (pgn != null) 'pgn': pgn,
      if (white != null) 'white': white,
      if (black != null) 'black': black,
      if (whiteRating != null) 'white_rating': whiteRating,
      if (blackRating != null) 'black_rating': blackRating,
      if (result != null) 'result': result,
      if (endTime != null) 'end_time': endTime,
      if (timeClass != null) 'time_class': timeClass,
      if (timeControl != null) 'time_control': timeControl,
      if (opening != null) 'opening': opening,
      if (plyCount != null) 'ply_count': plyCount,
    });
  }

  GamesCompanion copyWith({
    Value<int>? id,
    Value<String>? url,
    Value<String>? pgn,
    Value<String>? white,
    Value<String>? black,
    Value<int>? whiteRating,
    Value<int>? blackRating,
    Value<String>? result,
    Value<DateTime>? endTime,
    Value<String>? timeClass,
    Value<String>? timeControl,
    Value<String>? opening,
    Value<int>? plyCount,
  }) {
    return GamesCompanion(
      id: id ?? this.id,
      url: url ?? this.url,
      pgn: pgn ?? this.pgn,
      white: white ?? this.white,
      black: black ?? this.black,
      whiteRating: whiteRating ?? this.whiteRating,
      blackRating: blackRating ?? this.blackRating,
      result: result ?? this.result,
      endTime: endTime ?? this.endTime,
      timeClass: timeClass ?? this.timeClass,
      timeControl: timeControl ?? this.timeControl,
      opening: opening ?? this.opening,
      plyCount: plyCount ?? this.plyCount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (pgn.present) {
      map['pgn'] = Variable<String>(pgn.value);
    }
    if (white.present) {
      map['white'] = Variable<String>(white.value);
    }
    if (black.present) {
      map['black'] = Variable<String>(black.value);
    }
    if (whiteRating.present) {
      map['white_rating'] = Variable<int>(whiteRating.value);
    }
    if (blackRating.present) {
      map['black_rating'] = Variable<int>(blackRating.value);
    }
    if (result.present) {
      map['result'] = Variable<String>(result.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (timeClass.present) {
      map['time_class'] = Variable<String>(timeClass.value);
    }
    if (timeControl.present) {
      map['time_control'] = Variable<String>(timeControl.value);
    }
    if (opening.present) {
      map['opening'] = Variable<String>(opening.value);
    }
    if (plyCount.present) {
      map['ply_count'] = Variable<int>(plyCount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GamesCompanion(')
          ..write('id: $id, ')
          ..write('url: $url, ')
          ..write('pgn: $pgn, ')
          ..write('white: $white, ')
          ..write('black: $black, ')
          ..write('whiteRating: $whiteRating, ')
          ..write('blackRating: $blackRating, ')
          ..write('result: $result, ')
          ..write('endTime: $endTime, ')
          ..write('timeClass: $timeClass, ')
          ..write('timeControl: $timeControl, ')
          ..write('opening: $opening, ')
          ..write('plyCount: $plyCount')
          ..write(')'))
        .toString();
  }
}

class $SyncStatesTable extends SyncStates
    with TableInfo<$SyncStatesTable, SyncState> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  @override
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES players (username)',
    ),
  );
  static const VerificationMeta _archiveUrlMeta = const VerificationMeta(
    'archiveUrl',
  );
  @override
  late final GeneratedColumn<String> archiveUrl = GeneratedColumn<String>(
    'archive_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _etagMeta = const VerificationMeta('etag');
  @override
  late final GeneratedColumn<String> etag = GeneratedColumn<String>(
    'etag',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _modifiedMeta = const VerificationMeta(
    'modified',
  );
  @override
  late final GeneratedColumn<String> modified = GeneratedColumn<String>(
    'modified',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _skippedMeta = const VerificationMeta(
    'skipped',
  );
  @override
  late final GeneratedColumn<int> skipped = GeneratedColumn<int>(
    'skipped',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _checkedAtMeta = const VerificationMeta(
    'checkedAt',
  );
  @override
  late final GeneratedColumn<DateTime> checkedAt = GeneratedColumn<DateTime>(
    'checked_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    username,
    archiveUrl,
    etag,
    modified,
    skipped,
    checkedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_states';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncState> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    } else if (isInserting) {
      context.missing(_usernameMeta);
    }
    if (data.containsKey('archive_url')) {
      context.handle(
        _archiveUrlMeta,
        archiveUrl.isAcceptableOrUnknown(data['archive_url']!, _archiveUrlMeta),
      );
    } else if (isInserting) {
      context.missing(_archiveUrlMeta);
    }
    if (data.containsKey('etag')) {
      context.handle(
        _etagMeta,
        etag.isAcceptableOrUnknown(data['etag']!, _etagMeta),
      );
    }
    if (data.containsKey('modified')) {
      context.handle(
        _modifiedMeta,
        modified.isAcceptableOrUnknown(data['modified']!, _modifiedMeta),
      );
    }
    if (data.containsKey('skipped')) {
      context.handle(
        _skippedMeta,
        skipped.isAcceptableOrUnknown(data['skipped']!, _skippedMeta),
      );
    }
    if (data.containsKey('checked_at')) {
      context.handle(
        _checkedAtMeta,
        checkedAt.isAcceptableOrUnknown(data['checked_at']!, _checkedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_checkedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {username, archiveUrl};
  @override
  SyncState map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncState(
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      )!,
      archiveUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}archive_url'],
      )!,
      etag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}etag'],
      ),
      modified: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}modified'],
      ),
      skipped: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}skipped'],
      )!,
      checkedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}checked_at'],
      )!,
    );
  }

  @override
  $SyncStatesTable createAlias(String alias) {
    return $SyncStatesTable(attachedDatabase, alias);
  }
}

class SyncState extends DataClass implements Insertable<SyncState> {
  final String username;
  final String archiveUrl;
  final String? etag;
  final String? modified;
  final int skipped;
  final DateTime checkedAt;
  const SyncState({
    required this.username,
    required this.archiveUrl,
    this.etag,
    this.modified,
    required this.skipped,
    required this.checkedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['username'] = Variable<String>(username);
    map['archive_url'] = Variable<String>(archiveUrl);
    if (!nullToAbsent || etag != null) {
      map['etag'] = Variable<String>(etag);
    }
    if (!nullToAbsent || modified != null) {
      map['modified'] = Variable<String>(modified);
    }
    map['skipped'] = Variable<int>(skipped);
    map['checked_at'] = Variable<DateTime>(checkedAt);
    return map;
  }

  SyncStatesCompanion toCompanion(bool nullToAbsent) {
    return SyncStatesCompanion(
      username: Value(username),
      archiveUrl: Value(archiveUrl),
      etag: etag == null && nullToAbsent ? const Value.absent() : Value(etag),
      modified: modified == null && nullToAbsent
          ? const Value.absent()
          : Value(modified),
      skipped: Value(skipped),
      checkedAt: Value(checkedAt),
    );
  }

  factory SyncState.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncState(
      username: serializer.fromJson<String>(json['username']),
      archiveUrl: serializer.fromJson<String>(json['archiveUrl']),
      etag: serializer.fromJson<String?>(json['etag']),
      modified: serializer.fromJson<String?>(json['modified']),
      skipped: serializer.fromJson<int>(json['skipped']),
      checkedAt: serializer.fromJson<DateTime>(json['checkedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'username': serializer.toJson<String>(username),
      'archiveUrl': serializer.toJson<String>(archiveUrl),
      'etag': serializer.toJson<String?>(etag),
      'modified': serializer.toJson<String?>(modified),
      'skipped': serializer.toJson<int>(skipped),
      'checkedAt': serializer.toJson<DateTime>(checkedAt),
    };
  }

  SyncState copyWith({
    String? username,
    String? archiveUrl,
    Value<String?> etag = const Value.absent(),
    Value<String?> modified = const Value.absent(),
    int? skipped,
    DateTime? checkedAt,
  }) => SyncState(
    username: username ?? this.username,
    archiveUrl: archiveUrl ?? this.archiveUrl,
    etag: etag.present ? etag.value : this.etag,
    modified: modified.present ? modified.value : this.modified,
    skipped: skipped ?? this.skipped,
    checkedAt: checkedAt ?? this.checkedAt,
  );
  SyncState copyWithCompanion(SyncStatesCompanion data) {
    return SyncState(
      username: data.username.present ? data.username.value : this.username,
      archiveUrl: data.archiveUrl.present
          ? data.archiveUrl.value
          : this.archiveUrl,
      etag: data.etag.present ? data.etag.value : this.etag,
      modified: data.modified.present ? data.modified.value : this.modified,
      skipped: data.skipped.present ? data.skipped.value : this.skipped,
      checkedAt: data.checkedAt.present ? data.checkedAt.value : this.checkedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncState(')
          ..write('username: $username, ')
          ..write('archiveUrl: $archiveUrl, ')
          ..write('etag: $etag, ')
          ..write('modified: $modified, ')
          ..write('skipped: $skipped, ')
          ..write('checkedAt: $checkedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(username, archiveUrl, etag, modified, skipped, checkedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncState &&
          other.username == this.username &&
          other.archiveUrl == this.archiveUrl &&
          other.etag == this.etag &&
          other.modified == this.modified &&
          other.skipped == this.skipped &&
          other.checkedAt == this.checkedAt);
}

class SyncStatesCompanion extends UpdateCompanion<SyncState> {
  final Value<String> username;
  final Value<String> archiveUrl;
  final Value<String?> etag;
  final Value<String?> modified;
  final Value<int> skipped;
  final Value<DateTime> checkedAt;
  final Value<int> rowid;
  const SyncStatesCompanion({
    this.username = const Value.absent(),
    this.archiveUrl = const Value.absent(),
    this.etag = const Value.absent(),
    this.modified = const Value.absent(),
    this.skipped = const Value.absent(),
    this.checkedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncStatesCompanion.insert({
    required String username,
    required String archiveUrl,
    this.etag = const Value.absent(),
    this.modified = const Value.absent(),
    this.skipped = const Value.absent(),
    required DateTime checkedAt,
    this.rowid = const Value.absent(),
  }) : username = Value(username),
       archiveUrl = Value(archiveUrl),
       checkedAt = Value(checkedAt);
  static Insertable<SyncState> custom({
    Expression<String>? username,
    Expression<String>? archiveUrl,
    Expression<String>? etag,
    Expression<String>? modified,
    Expression<int>? skipped,
    Expression<DateTime>? checkedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (username != null) 'username': username,
      if (archiveUrl != null) 'archive_url': archiveUrl,
      if (etag != null) 'etag': etag,
      if (modified != null) 'modified': modified,
      if (skipped != null) 'skipped': skipped,
      if (checkedAt != null) 'checked_at': checkedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncStatesCompanion copyWith({
    Value<String>? username,
    Value<String>? archiveUrl,
    Value<String?>? etag,
    Value<String?>? modified,
    Value<int>? skipped,
    Value<DateTime>? checkedAt,
    Value<int>? rowid,
  }) {
    return SyncStatesCompanion(
      username: username ?? this.username,
      archiveUrl: archiveUrl ?? this.archiveUrl,
      etag: etag ?? this.etag,
      modified: modified ?? this.modified,
      skipped: skipped ?? this.skipped,
      checkedAt: checkedAt ?? this.checkedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (archiveUrl.present) {
      map['archive_url'] = Variable<String>(archiveUrl.value);
    }
    if (etag.present) {
      map['etag'] = Variable<String>(etag.value);
    }
    if (modified.present) {
      map['modified'] = Variable<String>(modified.value);
    }
    if (skipped.present) {
      map['skipped'] = Variable<int>(skipped.value);
    }
    if (checkedAt.present) {
      map['checked_at'] = Variable<DateTime>(checkedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncStatesCompanion(')
          ..write('username: $username, ')
          ..write('archiveUrl: $archiveUrl, ')
          ..write('etag: $etag, ')
          ..write('modified: $modified, ')
          ..write('skipped: $skipped, ')
          ..write('checkedAt: $checkedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PositionEvaluationsTable positionEvaluations =
      $PositionEvaluationsTable(this);
  late final $PlayersTable players = $PlayersTable(this);
  late final $GamesTable games = $GamesTable(this);
  late final $SyncStatesTable syncStates = $SyncStatesTable(this);
  late final Index gamesWhiteDate = Index(
    'games_white_date',
    'CREATE INDEX games_white_date ON games (white, end_time)',
  );
  late final Index gamesBlackDate = Index(
    'games_black_date',
    'CREATE INDEX games_black_date ON games (black, end_time)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    positionEvaluations,
    players,
    games,
    syncStates,
    gamesWhiteDate,
    gamesBlackDate,
  ];
}

typedef $$PositionEvaluationsTableCreateCompanionBuilder =
    PositionEvaluationsCompanion Function({
      Value<int> id,
      required String fen,
      Value<String> engine,
      required int budgetMs,
      required int depth,
      Value<int?> cp,
      Value<int?> mate,
      required String bestMove,
      required String pv,
      required int elapsedMs,
      Value<DateTime> createdAt,
    });
typedef $$PositionEvaluationsTableUpdateCompanionBuilder =
    PositionEvaluationsCompanion Function({
      Value<int> id,
      Value<String> fen,
      Value<String> engine,
      Value<int> budgetMs,
      Value<int> depth,
      Value<int?> cp,
      Value<int?> mate,
      Value<String> bestMove,
      Value<String> pv,
      Value<int> elapsedMs,
      Value<DateTime> createdAt,
    });

class $$PositionEvaluationsTableFilterComposer
    extends Composer<_$AppDatabase, $PositionEvaluationsTable> {
  $$PositionEvaluationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fen => $composableBuilder(
    column: $table.fen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get engine => $composableBuilder(
    column: $table.engine,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get budgetMs => $composableBuilder(
    column: $table.budgetMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get depth => $composableBuilder(
    column: $table.depth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cp => $composableBuilder(
    column: $table.cp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get mate => $composableBuilder(
    column: $table.mate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bestMove => $composableBuilder(
    column: $table.bestMove,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pv => $composableBuilder(
    column: $table.pv,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get elapsedMs => $composableBuilder(
    column: $table.elapsedMs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PositionEvaluationsTableOrderingComposer
    extends Composer<_$AppDatabase, $PositionEvaluationsTable> {
  $$PositionEvaluationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fen => $composableBuilder(
    column: $table.fen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get engine => $composableBuilder(
    column: $table.engine,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get budgetMs => $composableBuilder(
    column: $table.budgetMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get depth => $composableBuilder(
    column: $table.depth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cp => $composableBuilder(
    column: $table.cp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get mate => $composableBuilder(
    column: $table.mate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bestMove => $composableBuilder(
    column: $table.bestMove,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pv => $composableBuilder(
    column: $table.pv,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get elapsedMs => $composableBuilder(
    column: $table.elapsedMs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PositionEvaluationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PositionEvaluationsTable> {
  $$PositionEvaluationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fen =>
      $composableBuilder(column: $table.fen, builder: (column) => column);

  GeneratedColumn<String> get engine =>
      $composableBuilder(column: $table.engine, builder: (column) => column);

  GeneratedColumn<int> get budgetMs =>
      $composableBuilder(column: $table.budgetMs, builder: (column) => column);

  GeneratedColumn<int> get depth =>
      $composableBuilder(column: $table.depth, builder: (column) => column);

  GeneratedColumn<int> get cp =>
      $composableBuilder(column: $table.cp, builder: (column) => column);

  GeneratedColumn<int> get mate =>
      $composableBuilder(column: $table.mate, builder: (column) => column);

  GeneratedColumn<String> get bestMove =>
      $composableBuilder(column: $table.bestMove, builder: (column) => column);

  GeneratedColumn<String> get pv =>
      $composableBuilder(column: $table.pv, builder: (column) => column);

  GeneratedColumn<int> get elapsedMs =>
      $composableBuilder(column: $table.elapsedMs, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$PositionEvaluationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PositionEvaluationsTable,
          PositionEvaluation,
          $$PositionEvaluationsTableFilterComposer,
          $$PositionEvaluationsTableOrderingComposer,
          $$PositionEvaluationsTableAnnotationComposer,
          $$PositionEvaluationsTableCreateCompanionBuilder,
          $$PositionEvaluationsTableUpdateCompanionBuilder,
          (
            PositionEvaluation,
            BaseReferences<
              _$AppDatabase,
              $PositionEvaluationsTable,
              PositionEvaluation
            >,
          ),
          PositionEvaluation,
          PrefetchHooks Function()
        > {
  $$PositionEvaluationsTableTableManager(
    _$AppDatabase db,
    $PositionEvaluationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PositionEvaluationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PositionEvaluationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$PositionEvaluationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> fen = const Value.absent(),
                Value<String> engine = const Value.absent(),
                Value<int> budgetMs = const Value.absent(),
                Value<int> depth = const Value.absent(),
                Value<int?> cp = const Value.absent(),
                Value<int?> mate = const Value.absent(),
                Value<String> bestMove = const Value.absent(),
                Value<String> pv = const Value.absent(),
                Value<int> elapsedMs = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => PositionEvaluationsCompanion(
                id: id,
                fen: fen,
                engine: engine,
                budgetMs: budgetMs,
                depth: depth,
                cp: cp,
                mate: mate,
                bestMove: bestMove,
                pv: pv,
                elapsedMs: elapsedMs,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String fen,
                Value<String> engine = const Value.absent(),
                required int budgetMs,
                required int depth,
                Value<int?> cp = const Value.absent(),
                Value<int?> mate = const Value.absent(),
                required String bestMove,
                required String pv,
                required int elapsedMs,
                Value<DateTime> createdAt = const Value.absent(),
              }) => PositionEvaluationsCompanion.insert(
                id: id,
                fen: fen,
                engine: engine,
                budgetMs: budgetMs,
                depth: depth,
                cp: cp,
                mate: mate,
                bestMove: bestMove,
                pv: pv,
                elapsedMs: elapsedMs,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PositionEvaluationsTable, PositionEvaluation>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $PositionEvaluationsTable,
                    PositionEvaluation
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PositionEvaluationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PositionEvaluationsTable,
      PositionEvaluation,
      $$PositionEvaluationsTableFilterComposer,
      $$PositionEvaluationsTableOrderingComposer,
      $$PositionEvaluationsTableAnnotationComposer,
      $$PositionEvaluationsTableCreateCompanionBuilder,
      $$PositionEvaluationsTableUpdateCompanionBuilder,
      (
        PositionEvaluation,
        BaseReferences<
          _$AppDatabase,
          $PositionEvaluationsTable,
          PositionEvaluation
        >,
      ),
      PositionEvaluation,
      PrefetchHooks Function()
    >;
typedef $$PlayersTableCreateCompanionBuilder = PlayersCompanion Function({
  required String username,
  required String displayName,
  required String profileJson,
  required String statsJson,
  Value<DateTime?> lastSync,
  Value<int> rowid,
});
typedef $$PlayersTableUpdateCompanionBuilder = PlayersCompanion Function({
  Value<String> username,
  Value<String> displayName,
  Value<String> profileJson,
  Value<String> statsJson,
  Value<DateTime?> lastSync,
  Value<int> rowid,
});

final class $$PlayersTableReferences
    extends BaseReferences<_$AppDatabase, $PlayersTable, Player> {
  $$PlayersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SyncStatesTable, List<SyncState>>
  _syncStatesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.syncStates,
    aliasName: 'players__username__sync_states__username',
  );

  $$SyncStatesTableProcessedTableManager get syncStatesRefs {
    final manager = $$SyncStatesTableTableManager($_db, $_db.syncStates).filter(
      (f) => f.username.username.sqlEquals($_itemColumn<String>('username')!),
    );

    final cache = $_typedResult.readTableOrNull(_syncStatesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PlayersTableFilterComposer
    extends Composer<_$AppDatabase, $PlayersTable> {
  $$PlayersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get profileJson => $composableBuilder(
    column: $table.profileJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get statsJson => $composableBuilder(
    column: $table.statsJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSync => $composableBuilder(
    column: $table.lastSync,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> syncStatesRefs(
    Expression<bool> Function($$SyncStatesTableFilterComposer f) f,
  ) {
    final $$SyncStatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.username,
      referencedTable: $db.syncStates,
      getReferencedColumn: (t) => t.username,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncStatesTableFilterComposer(
            $db: $db,
            $table: $db.syncStates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlayersTableOrderingComposer
    extends Composer<_$AppDatabase, $PlayersTable> {
  $$PlayersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get profileJson => $composableBuilder(
    column: $table.profileJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statsJson => $composableBuilder(
    column: $table.statsJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSync => $composableBuilder(
    column: $table.lastSync,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlayersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlayersTable> {
  $$PlayersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get profileJson => $composableBuilder(
    column: $table.profileJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get statsJson =>
      $composableBuilder(column: $table.statsJson, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSync =>
      $composableBuilder(column: $table.lastSync, builder: (column) => column);

  Expression<T> syncStatesRefs<T extends Object>(
    Expression<T> Function($$SyncStatesTableAnnotationComposer a) f,
  ) {
    final $$SyncStatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.username,
      referencedTable: $db.syncStates,
      getReferencedColumn: (t) => t.username,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SyncStatesTableAnnotationComposer(
            $db: $db,
            $table: $db.syncStates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlayersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlayersTable,
          Player,
          $$PlayersTableFilterComposer,
          $$PlayersTableOrderingComposer,
          $$PlayersTableAnnotationComposer,
          $$PlayersTableCreateCompanionBuilder,
          $$PlayersTableUpdateCompanionBuilder,
          (Player, $$PlayersTableReferences),
          Player,
          PrefetchHooks Function({bool syncStatesRefs})
        > {
  $$PlayersTableTableManager(_$AppDatabase db, $PlayersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlayersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlayersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlayersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> username = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> profileJson = const Value.absent(),
                Value<String> statsJson = const Value.absent(),
                Value<DateTime?> lastSync = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlayersCompanion(
                username: username,
                displayName: displayName,
                profileJson: profileJson,
                statsJson: statsJson,
                lastSync: lastSync,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String username,
                required String displayName,
                required String profileJson,
                required String statsJson,
                Value<DateTime?> lastSync = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlayersCompanion.insert(
                username: username,
                displayName: displayName,
                profileJson: profileJson,
                statsJson: statsJson,
                lastSync: lastSync,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlayersTable, Player>(table),
                  $$PlayersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({syncStatesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (syncStatesRefs) db.syncStates],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (syncStatesRefs)
                    await $_getPrefetchedDataByColumns<
                      Player,
                      $PlayersTable,
                      SyncState,
                      $SyncStatesTable
                    >(
                      currentTable: table,
                      referencedTable: $$PlayersTableReferences
                          ._syncStatesRefsTable(db),
                      managerFromTypedResult: (p0) => $$PlayersTableReferences(
                        db,
                        table,
                        p0,
                      ).syncStatesRefs,
                      currentColumn: 'username',
                      referencedColumn: 'username',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PlayersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlayersTable,
      Player,
      $$PlayersTableFilterComposer,
      $$PlayersTableOrderingComposer,
      $$PlayersTableAnnotationComposer,
      $$PlayersTableCreateCompanionBuilder,
      $$PlayersTableUpdateCompanionBuilder,
      (Player, $$PlayersTableReferences),
      Player,
      PrefetchHooks Function({bool syncStatesRefs})
    >;
typedef $$GamesTableCreateCompanionBuilder = GamesCompanion Function({
  Value<int> id,
  required String url,
  required String pgn,
  required String white,
  required String black,
  required int whiteRating,
  required int blackRating,
  required String result,
  required DateTime endTime,
  required String timeClass,
  required String timeControl,
  required String opening,
  required int plyCount,
});
typedef $$GamesTableUpdateCompanionBuilder = GamesCompanion Function({
  Value<int> id,
  Value<String> url,
  Value<String> pgn,
  Value<String> white,
  Value<String> black,
  Value<int> whiteRating,
  Value<int> blackRating,
  Value<String> result,
  Value<DateTime> endTime,
  Value<String> timeClass,
  Value<String> timeControl,
  Value<String> opening,
  Value<int> plyCount,
});

class $$GamesTableFilterComposer extends Composer<_$AppDatabase, $GamesTable> {
  $$GamesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pgn => $composableBuilder(
    column: $table.pgn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get white => $composableBuilder(
    column: $table.white,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get black => $composableBuilder(
    column: $table.black,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get whiteRating => $composableBuilder(
    column: $table.whiteRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get blackRating => $composableBuilder(
    column: $table.blackRating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeClass => $composableBuilder(
    column: $table.timeClass,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timeControl => $composableBuilder(
    column: $table.timeControl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opening => $composableBuilder(
    column: $table.opening,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get plyCount => $composableBuilder(
    column: $table.plyCount,
    builder: (column) => ColumnFilters(column),
  );
}

class $$GamesTableOrderingComposer
    extends Composer<_$AppDatabase, $GamesTable> {
  $$GamesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pgn => $composableBuilder(
    column: $table.pgn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get white => $composableBuilder(
    column: $table.white,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get black => $composableBuilder(
    column: $table.black,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get whiteRating => $composableBuilder(
    column: $table.whiteRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get blackRating => $composableBuilder(
    column: $table.blackRating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeClass => $composableBuilder(
    column: $table.timeClass,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timeControl => $composableBuilder(
    column: $table.timeControl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opening => $composableBuilder(
    column: $table.opening,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get plyCount => $composableBuilder(
    column: $table.plyCount,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$GamesTableAnnotationComposer
    extends Composer<_$AppDatabase, $GamesTable> {
  $$GamesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get pgn =>
      $composableBuilder(column: $table.pgn, builder: (column) => column);

  GeneratedColumn<String> get white =>
      $composableBuilder(column: $table.white, builder: (column) => column);

  GeneratedColumn<String> get black =>
      $composableBuilder(column: $table.black, builder: (column) => column);

  GeneratedColumn<int> get whiteRating => $composableBuilder(
    column: $table.whiteRating,
    builder: (column) => column,
  );

  GeneratedColumn<int> get blackRating => $composableBuilder(
    column: $table.blackRating,
    builder: (column) => column,
  );

  GeneratedColumn<String> get result =>
      $composableBuilder(column: $table.result, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<String> get timeClass =>
      $composableBuilder(column: $table.timeClass, builder: (column) => column);

  GeneratedColumn<String> get timeControl => $composableBuilder(
    column: $table.timeControl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get opening =>
      $composableBuilder(column: $table.opening, builder: (column) => column);

  GeneratedColumn<int> get plyCount =>
      $composableBuilder(column: $table.plyCount, builder: (column) => column);
}

class $$GamesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GamesTable,
          Game,
          $$GamesTableFilterComposer,
          $$GamesTableOrderingComposer,
          $$GamesTableAnnotationComposer,
          $$GamesTableCreateCompanionBuilder,
          $$GamesTableUpdateCompanionBuilder,
          (Game, BaseReferences<_$AppDatabase, $GamesTable, Game>),
          Game,
          PrefetchHooks Function()
        > {
  $$GamesTableTableManager(_$AppDatabase db, $GamesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GamesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GamesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GamesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> url = const Value.absent(),
                Value<String> pgn = const Value.absent(),
                Value<String> white = const Value.absent(),
                Value<String> black = const Value.absent(),
                Value<int> whiteRating = const Value.absent(),
                Value<int> blackRating = const Value.absent(),
                Value<String> result = const Value.absent(),
                Value<DateTime> endTime = const Value.absent(),
                Value<String> timeClass = const Value.absent(),
                Value<String> timeControl = const Value.absent(),
                Value<String> opening = const Value.absent(),
                Value<int> plyCount = const Value.absent(),
              }) => GamesCompanion(
                id: id,
                url: url,
                pgn: pgn,
                white: white,
                black: black,
                whiteRating: whiteRating,
                blackRating: blackRating,
                result: result,
                endTime: endTime,
                timeClass: timeClass,
                timeControl: timeControl,
                opening: opening,
                plyCount: plyCount,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String url,
                required String pgn,
                required String white,
                required String black,
                required int whiteRating,
                required int blackRating,
                required String result,
                required DateTime endTime,
                required String timeClass,
                required String timeControl,
                required String opening,
                required int plyCount,
              }) => GamesCompanion.insert(
                id: id,
                url: url,
                pgn: pgn,
                white: white,
                black: black,
                whiteRating: whiteRating,
                blackRating: blackRating,
                result: result,
                endTime: endTime,
                timeClass: timeClass,
                timeControl: timeControl,
                opening: opening,
                plyCount: plyCount,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$GamesTable, Game>(table),
                  BaseReferences<_$AppDatabase, $GamesTable, Game>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$GamesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GamesTable,
      Game,
      $$GamesTableFilterComposer,
      $$GamesTableOrderingComposer,
      $$GamesTableAnnotationComposer,
      $$GamesTableCreateCompanionBuilder,
      $$GamesTableUpdateCompanionBuilder,
      (Game, BaseReferences<_$AppDatabase, $GamesTable, Game>),
      Game,
      PrefetchHooks Function()
    >;
typedef $$SyncStatesTableCreateCompanionBuilder = SyncStatesCompanion Function({
  required String username,
  required String archiveUrl,
  Value<String?> etag,
  Value<String?> modified,
  Value<int> skipped,
  required DateTime checkedAt,
  Value<int> rowid,
});
typedef $$SyncStatesTableUpdateCompanionBuilder = SyncStatesCompanion Function({
  Value<String> username,
  Value<String> archiveUrl,
  Value<String?> etag,
  Value<String?> modified,
  Value<int> skipped,
  Value<DateTime> checkedAt,
  Value<int> rowid,
});

final class $$SyncStatesTableReferences
    extends BaseReferences<_$AppDatabase, $SyncStatesTable, SyncState> {
  $$SyncStatesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PlayersTable _usernameTable(_$AppDatabase db) =>
      db.players.createAlias('sync_states__username__players__username');

  $$PlayersTableProcessedTableManager get username {
    final $_column = $_itemColumn<String>('username')!;

    final manager = $$PlayersTableTableManager(
      $_db,
      $_db.players,
    ).filter((f) => f.username.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_usernameTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SyncStatesTableFilterComposer
    extends Composer<_$AppDatabase, $SyncStatesTable> {
  $$SyncStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get archiveUrl => $composableBuilder(
    column: $table.archiveUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get etag => $composableBuilder(
    column: $table.etag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modified => $composableBuilder(
    column: $table.modified,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get skipped => $composableBuilder(
    column: $table.skipped,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get checkedAt => $composableBuilder(
    column: $table.checkedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PlayersTableFilterComposer get username {
    final $$PlayersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.username,
      referencedTable: $db.players,
      getReferencedColumn: (t) => t.username,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlayersTableFilterComposer(
            $db: $db,
            $table: $db.players,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SyncStatesTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncStatesTable> {
  $$SyncStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get archiveUrl => $composableBuilder(
    column: $table.archiveUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get etag => $composableBuilder(
    column: $table.etag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modified => $composableBuilder(
    column: $table.modified,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get skipped => $composableBuilder(
    column: $table.skipped,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get checkedAt => $composableBuilder(
    column: $table.checkedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlayersTableOrderingComposer get username {
    final $$PlayersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.username,
      referencedTable: $db.players,
      getReferencedColumn: (t) => t.username,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlayersTableOrderingComposer(
            $db: $db,
            $table: $db.players,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SyncStatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncStatesTable> {
  $$SyncStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get archiveUrl => $composableBuilder(
    column: $table.archiveUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get etag =>
      $composableBuilder(column: $table.etag, builder: (column) => column);

  GeneratedColumn<String> get modified =>
      $composableBuilder(column: $table.modified, builder: (column) => column);

  GeneratedColumn<int> get skipped =>
      $composableBuilder(column: $table.skipped, builder: (column) => column);

  GeneratedColumn<DateTime> get checkedAt =>
      $composableBuilder(column: $table.checkedAt, builder: (column) => column);

  $$PlayersTableAnnotationComposer get username {
    final $$PlayersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.username,
      referencedTable: $db.players,
      getReferencedColumn: (t) => t.username,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlayersTableAnnotationComposer(
            $db: $db,
            $table: $db.players,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SyncStatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncStatesTable,
          SyncState,
          $$SyncStatesTableFilterComposer,
          $$SyncStatesTableOrderingComposer,
          $$SyncStatesTableAnnotationComposer,
          $$SyncStatesTableCreateCompanionBuilder,
          $$SyncStatesTableUpdateCompanionBuilder,
          (SyncState, $$SyncStatesTableReferences),
          SyncState,
          PrefetchHooks Function({bool username})
        > {
  $$SyncStatesTableTableManager(_$AppDatabase db, $SyncStatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncStatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> username = const Value.absent(),
                Value<String> archiveUrl = const Value.absent(),
                Value<String?> etag = const Value.absent(),
                Value<String?> modified = const Value.absent(),
                Value<int> skipped = const Value.absent(),
                Value<DateTime> checkedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncStatesCompanion(
                username: username,
                archiveUrl: archiveUrl,
                etag: etag,
                modified: modified,
                skipped: skipped,
                checkedAt: checkedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String username,
                required String archiveUrl,
                Value<String?> etag = const Value.absent(),
                Value<String?> modified = const Value.absent(),
                Value<int> skipped = const Value.absent(),
                required DateTime checkedAt,
                Value<int> rowid = const Value.absent(),
              }) => SyncStatesCompanion.insert(
                username: username,
                archiveUrl: archiveUrl,
                etag: etag,
                modified: modified,
                skipped: skipped,
                checkedAt: checkedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncStatesTable, SyncState>(table),
                  $$SyncStatesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({username = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (username) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.username,
                        referencedTable: $$SyncStatesTableReferences
                            ._usernameTable(db),
                        referencedColumn: $$SyncStatesTableReferences
                            ._usernameTable(db)
                            .username,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SyncStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncStatesTable,
      SyncState,
      $$SyncStatesTableFilterComposer,
      $$SyncStatesTableOrderingComposer,
      $$SyncStatesTableAnnotationComposer,
      $$SyncStatesTableCreateCompanionBuilder,
      $$SyncStatesTableUpdateCompanionBuilder,
      (SyncState, $$SyncStatesTableReferences),
      SyncState,
      PrefetchHooks Function({bool username})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PositionEvaluationsTableTableManager get positionEvaluations =>
      $$PositionEvaluationsTableTableManager(_db, _db.positionEvaluations);
  $$PlayersTableTableManager get players =>
      $$PlayersTableTableManager(_db, _db.players);
  $$GamesTableTableManager get games =>
      $$GamesTableTableManager(_db, _db.games);
  $$SyncStatesTableTableManager get syncStates =>
      $$SyncStatesTableTableManager(_db, _db.syncStates);
}
