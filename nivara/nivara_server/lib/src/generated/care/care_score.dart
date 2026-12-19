/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class CareScore
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CareScore._({
    this.id,
    required this.patientId,
    required this.roundKey,
    required this.game,
    required this.level,
    required this.language,
    required this.completed,
    required this.accuracy,
    required this.hints,
    required this.attempts,
    required this.durationMs,
    required this.at,
  });

  factory CareScore({
    int? id,
    required int patientId,
    required String roundKey,
    required String game,
    required int level,
    required String language,
    required bool completed,
    required double accuracy,
    required int hints,
    required int attempts,
    required int durationMs,
    required DateTime at,
  }) = _CareScoreImpl;

  factory CareScore.fromJson(Map<String, dynamic> jsonSerialization) {
    return CareScore(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as int,
      roundKey: jsonSerialization['roundKey'] as String,
      game: jsonSerialization['game'] as String,
      level: jsonSerialization['level'] as int,
      language: jsonSerialization['language'] as String,
      completed: _is.BoolJsonExtension.fromJson(jsonSerialization['completed']),
      accuracy: (jsonSerialization['accuracy'] as num).toDouble(),
      hints: jsonSerialization['hints'] as int,
      attempts: jsonSerialization['attempts'] as int,
      durationMs: jsonSerialization['durationMs'] as int,
      at: _is.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
    );
  }

  static final t = CareScoreTable();

  static const db = CareScoreRepository._();

  @override
  int? id;

  int patientId;

  String roundKey;

  String game;

  int level;

  String language;

  bool completed;

  double accuracy;

  int hints;

  int attempts;

  int durationMs;

  DateTime at;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CareScore]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CareScore copyWith({
    int? id,
    int? patientId,
    String? roundKey,
    String? game,
    int? level,
    String? language,
    bool? completed,
    double? accuracy,
    int? hints,
    int? attempts,
    int? durationMs,
    DateTime? at,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CareScore',
      if (id != null) 'id': id,
      'patientId': patientId,
      'roundKey': roundKey,
      'game': game,
      'level': level,
      'language': language,
      'completed': completed,
      'accuracy': accuracy,
      'hints': hints,
      'attempts': attempts,
      'durationMs': durationMs,
      'at': at.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CareScore',
      if (id != null) 'id': id,
      'patientId': patientId,
      'roundKey': roundKey,
      'game': game,
      'level': level,
      'language': language,
      'completed': completed,
      'accuracy': accuracy,
      'hints': hints,
      'attempts': attempts,
      'durationMs': durationMs,
      'at': at.toJson(),
    };
  }

  static CareScoreInclude include() {
    return CareScoreInclude._();
  }

  static CareScoreIncludeList includeList({
    _is.WhereExpressionBuilder<CareScoreTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareScoreTable>? orderBy,
    _is.OrderByListBuilder<CareScoreTable>? orderByList,
    CareScoreInclude? include,
  }) {
    return CareScoreIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CareScore.t),
      orderByList: orderByList?.call(CareScore.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CareScoreImpl extends CareScore {
  _CareScoreImpl({
    int? id,
    required int patientId,
    required String roundKey,
    required String game,
    required int level,
    required String language,
    required bool completed,
    required double accuracy,
    required int hints,
    required int attempts,
    required int durationMs,
    required DateTime at,
  }) : super._(
         id: id,
         patientId: patientId,
         roundKey: roundKey,
         game: game,
         level: level,
         language: language,
         completed: completed,
         accuracy: accuracy,
         hints: hints,
         attempts: attempts,
         durationMs: durationMs,
         at: at,
       );

  /// Returns a shallow copy of this [CareScore]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CareScore copyWith({
    Object? id = _Undefined,
    int? patientId,
    String? roundKey,
    String? game,
    int? level,
    String? language,
    bool? completed,
    double? accuracy,
    int? hints,
    int? attempts,
    int? durationMs,
    DateTime? at,
  }) {
    return CareScore(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      roundKey: roundKey ?? this.roundKey,
      game: game ?? this.game,
      level: level ?? this.level,
      language: language ?? this.language,
      completed: completed ?? this.completed,
      accuracy: accuracy ?? this.accuracy,
      hints: hints ?? this.hints,
      attempts: attempts ?? this.attempts,
      durationMs: durationMs ?? this.durationMs,
      at: at ?? this.at,
    );
  }
}

class CareScoreUpdateTable extends _is.UpdateTable<CareScoreTable> {
  CareScoreUpdateTable(super.table);

  _is.ColumnValue<int, int> patientId(int value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<String, String> roundKey(String value) => _is.ColumnValue(
    table.roundKey,
    value,
  );

  _is.ColumnValue<String, String> game(String value) => _is.ColumnValue(
    table.game,
    value,
  );

  _is.ColumnValue<int, int> level(int value) => _is.ColumnValue(
    table.level,
    value,
  );

  _is.ColumnValue<String, String> language(String value) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<bool, bool> completed(bool value) => _is.ColumnValue(
    table.completed,
    value,
  );

  _is.ColumnValue<double, double> accuracy(double value) => _is.ColumnValue(
    table.accuracy,
    value,
  );

  _is.ColumnValue<int, int> hints(int value) => _is.ColumnValue(
    table.hints,
    value,
  );

  _is.ColumnValue<int, int> attempts(int value) => _is.ColumnValue(
    table.attempts,
    value,
  );

  _is.ColumnValue<int, int> durationMs(int value) => _is.ColumnValue(
    table.durationMs,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> at(DateTime value) => _is.ColumnValue(
    table.at,
    value,
  );
}

class CareScoreTable extends _is.Table<int?> {
  CareScoreTable({super.tableRelation}) : super(tableName: 'care_score') {
    updateTable = CareScoreUpdateTable(this);
    patientId = _is.ColumnInt(
      'patientId',
      this,
    );
    roundKey = _is.ColumnString(
      'roundKey',
      this,
    );
    game = _is.ColumnString(
      'game',
      this,
    );
    level = _is.ColumnInt(
      'level',
      this,
    );
    language = _is.ColumnString(
      'language',
      this,
    );
    completed = _is.ColumnBool(
      'completed',
      this,
    );
    accuracy = _is.ColumnDouble(
      'accuracy',
      this,
    );
    hints = _is.ColumnInt(
      'hints',
      this,
    );
    attempts = _is.ColumnInt(
      'attempts',
      this,
    );
    durationMs = _is.ColumnInt(
      'durationMs',
      this,
    );
    at = _is.ColumnDateTime(
      'at',
      this,
    );
  }

  late final CareScoreUpdateTable updateTable;

  late final _is.ColumnInt patientId;

  late final _is.ColumnString roundKey;

  late final _is.ColumnString game;

  late final _is.ColumnInt level;

  late final _is.ColumnString language;

  late final _is.ColumnBool completed;

  late final _is.ColumnDouble accuracy;

  late final _is.ColumnInt hints;

  late final _is.ColumnInt attempts;

  late final _is.ColumnInt durationMs;

  late final _is.ColumnDateTime at;

  @override
  List<_is.Column> get columns => [
    id,
    patientId,
    roundKey,
    game,
    level,
    language,
    completed,
    accuracy,
    hints,
    attempts,
    durationMs,
    at,
  ];
}

class CareScoreInclude extends _is.IncludeObject {
  CareScoreInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CareScore.t;
}

class CareScoreIncludeList extends _is.IncludeList {
  CareScoreIncludeList._({
    _is.WhereExpressionBuilder<CareScoreTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CareScore.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CareScore.t;
}

class CareScoreRepository {
  const CareScoreRepository._();

  /// Returns a list of [CareScore]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<CareScore>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareScoreTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareScoreTable>? orderBy,
    _is.OrderByListBuilder<CareScoreTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CareScore>(
      where: where?.call(CareScore.t),
      orderBy: orderBy?.call(CareScore.t),
      orderByList: orderByList?.call(CareScore.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CareScore]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `CareScore.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<CareScore>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareScoreTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareScoreTable>? orderBy,
    _is.OrderByListBuilder<CareScoreTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CareScore>(
      where: where?.call(CareScore.t),
      orderBy: orderBy?.call(CareScore.t),
      orderByList: orderByList?.call(CareScore.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CareScore] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<CareScore?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareScoreTable>? where,
    int? offset,
    _is.OrderByBuilder<CareScoreTable>? orderBy,
    _is.OrderByListBuilder<CareScoreTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CareScore>(
      where: where?.call(CareScore.t),
      orderBy: orderBy?.call(CareScore.t),
      orderByList: orderByList?.call(CareScore.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CareScore] by its [id] or null if no such row exists.
  Future<CareScore?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CareScore>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CareScore]s in the list and returns the inserted rows.
  ///
  /// The returned [CareScore]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareScore>> insert(
    _is.DatabaseSession session,
    List<CareScore> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CareScore>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CareScore] and returns the inserted row.
  ///
  /// The returned [CareScore] will have its `id` field set.
  Future<CareScore> insertRow(
    _is.DatabaseSession session,
    CareScore row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CareScore>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CareScore]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [CareScore]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareScore>> upsert(
    _is.DatabaseSession session,
    List<CareScore> rows, {
    required _is.ColumnSelections<CareScoreTable> conflictColumns,
    _is.ColumnSelections<CareScoreTable>? updateColumns,
    _is.WhereExpressionBuilder<CareScoreTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CareScore>(
      rows,
      conflictColumns: conflictColumns(CareScore.t),
      updateColumns: updateColumns?.call(CareScore.t),
      updateWhere: updateWhere?.call(CareScore.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CareScore] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [CareScore] will have its `id` field set.
  Future<CareScore?> upsertRow(
    _is.DatabaseSession session,
    CareScore row, {
    required _is.ColumnSelections<CareScoreTable> conflictColumns,
    _is.ColumnSelections<CareScoreTable>? updateColumns,
    _is.WhereExpressionBuilder<CareScoreTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CareScore>(
      row,
      conflictColumns: conflictColumns(CareScore.t),
      updateColumns: updateColumns?.call(CareScore.t),
      updateWhere: updateWhere?.call(CareScore.t),
      transaction: transaction,
    );
  }

  /// Updates all [CareScore]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareScore>> update(
    _is.DatabaseSession session,
    List<CareScore> rows, {
    _is.ColumnSelections<CareScoreTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CareScore>(
      rows,
      columns: columns?.call(CareScore.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CareScore]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CareScore> updateRow(
    _is.DatabaseSession session,
    CareScore row, {
    _is.ColumnSelections<CareScoreTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CareScore>(
      row,
      columns: columns?.call(CareScore.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CareScore] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CareScore?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CareScoreUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CareScore>(
      id,
      columnValues: columnValues(CareScore.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CareScore]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareScore>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CareScoreUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CareScoreTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareScoreTable>? orderBy,
    _is.OrderByListBuilder<CareScoreTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CareScore>(
      columnValues: columnValues(CareScore.t.updateTable),
      where: where(CareScore.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CareScore.t),
      orderByList: orderByList?.call(CareScore.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CareScore]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareScore>> delete(
    _is.DatabaseSession session,
    List<CareScore> rows, {
    _is.OrderByBuilder<CareScoreTable>? orderBy,
    _is.OrderByListBuilder<CareScoreTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CareScore>(
      rows,
      orderBy: orderBy?.call(CareScore.t),
      orderByList: orderByList?.call(CareScore.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CareScore].
  Future<CareScore> deleteRow(
    _is.DatabaseSession session,
    CareScore row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CareScore>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareScore>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CareScoreTable> where,
    _is.OrderByBuilder<CareScoreTable>? orderBy,
    _is.OrderByListBuilder<CareScoreTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CareScore>(
      where: where(CareScore.t),
      orderBy: orderBy?.call(CareScore.t),
      orderByList: orderByList?.call(CareScore.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareScoreTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CareScore>(
      where: where?.call(CareScore.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CareScore] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CareScoreTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CareScore>(
      where: where(CareScore.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
