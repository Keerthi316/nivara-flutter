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

abstract class CareProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CareProfile._({
    this.id,
    required this.fullName,
    required this.preferredName,
    required this.language,
    required this.timezone,
    required this.version,
    required this.synthetic,
  });

  factory CareProfile({
    int? id,
    required String fullName,
    required String preferredName,
    required String language,
    required String timezone,
    required int version,
    required bool synthetic,
  }) = _CareProfileImpl;

  factory CareProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return CareProfile(
      id: jsonSerialization['id'] as int?,
      fullName: jsonSerialization['fullName'] as String,
      preferredName: jsonSerialization['preferredName'] as String,
      language: jsonSerialization['language'] as String,
      timezone: jsonSerialization['timezone'] as String,
      version: jsonSerialization['version'] as int,
      synthetic: _is.BoolJsonExtension.fromJson(jsonSerialization['synthetic']),
    );
  }

  static final t = CareProfileTable();

  static const db = CareProfileRepository._();

  @override
  int? id;

  String fullName;

  String preferredName;

  String language;

  String timezone;

  int version;

  bool synthetic;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CareProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CareProfile copyWith({
    int? id,
    String? fullName,
    String? preferredName,
    String? language,
    String? timezone,
    int? version,
    bool? synthetic,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CareProfile',
      if (id != null) 'id': id,
      'fullName': fullName,
      'preferredName': preferredName,
      'language': language,
      'timezone': timezone,
      'version': version,
      'synthetic': synthetic,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CareProfile',
      if (id != null) 'id': id,
      'fullName': fullName,
      'preferredName': preferredName,
      'language': language,
      'timezone': timezone,
      'version': version,
      'synthetic': synthetic,
    };
  }

  static CareProfileInclude include() {
    return CareProfileInclude._();
  }

  static CareProfileIncludeList includeList({
    _is.WhereExpressionBuilder<CareProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareProfileTable>? orderBy,
    _is.OrderByListBuilder<CareProfileTable>? orderByList,
    CareProfileInclude? include,
  }) {
    return CareProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CareProfile.t),
      orderByList: orderByList?.call(CareProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CareProfileImpl extends CareProfile {
  _CareProfileImpl({
    int? id,
    required String fullName,
    required String preferredName,
    required String language,
    required String timezone,
    required int version,
    required bool synthetic,
  }) : super._(
         id: id,
         fullName: fullName,
         preferredName: preferredName,
         language: language,
         timezone: timezone,
         version: version,
         synthetic: synthetic,
       );

  /// Returns a shallow copy of this [CareProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CareProfile copyWith({
    Object? id = _Undefined,
    String? fullName,
    String? preferredName,
    String? language,
    String? timezone,
    int? version,
    bool? synthetic,
  }) {
    return CareProfile(
      id: id is int? ? id : this.id,
      fullName: fullName ?? this.fullName,
      preferredName: preferredName ?? this.preferredName,
      language: language ?? this.language,
      timezone: timezone ?? this.timezone,
      version: version ?? this.version,
      synthetic: synthetic ?? this.synthetic,
    );
  }
}

class CareProfileUpdateTable extends _is.UpdateTable<CareProfileTable> {
  CareProfileUpdateTable(super.table);

  _is.ColumnValue<String, String> fullName(String value) => _is.ColumnValue(
    table.fullName,
    value,
  );

  _is.ColumnValue<String, String> preferredName(String value) =>
      _is.ColumnValue(
        table.preferredName,
        value,
      );

  _is.ColumnValue<String, String> language(String value) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<String, String> timezone(String value) => _is.ColumnValue(
    table.timezone,
    value,
  );

  _is.ColumnValue<int, int> version(int value) => _is.ColumnValue(
    table.version,
    value,
  );

  _is.ColumnValue<bool, bool> synthetic(bool value) => _is.ColumnValue(
    table.synthetic,
    value,
  );
}

class CareProfileTable extends _is.Table<int?> {
  CareProfileTable({super.tableRelation}) : super(tableName: 'care_profile') {
    updateTable = CareProfileUpdateTable(this);
    fullName = _is.ColumnString(
      'fullName',
      this,
    );
    preferredName = _is.ColumnString(
      'preferredName',
      this,
    );
    language = _is.ColumnString(
      'language',
      this,
    );
    timezone = _is.ColumnString(
      'timezone',
      this,
    );
    version = _is.ColumnInt(
      'version',
      this,
    );
    synthetic = _is.ColumnBool(
      'synthetic',
      this,
    );
  }

  late final CareProfileUpdateTable updateTable;

  late final _is.ColumnString fullName;

  late final _is.ColumnString preferredName;

  late final _is.ColumnString language;

  late final _is.ColumnString timezone;

  late final _is.ColumnInt version;

  late final _is.ColumnBool synthetic;

  @override
  List<_is.Column> get columns => [
    id,
    fullName,
    preferredName,
    language,
    timezone,
    version,
    synthetic,
  ];
}

class CareProfileInclude extends _is.IncludeObject {
  CareProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CareProfile.t;
}

class CareProfileIncludeList extends _is.IncludeList {
  CareProfileIncludeList._({
    _is.WhereExpressionBuilder<CareProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CareProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CareProfile.t;
}

class CareProfileRepository {
  const CareProfileRepository._();

  /// Returns a list of [CareProfile]s matching the given query parameters.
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
  Future<List<CareProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareProfileTable>? orderBy,
    _is.OrderByListBuilder<CareProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CareProfile>(
      where: where?.call(CareProfile.t),
      orderBy: orderBy?.call(CareProfile.t),
      orderByList: orderByList?.call(CareProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CareProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CareProfile.t`.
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
  _ida.Stream<List<CareProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareProfileTable>? orderBy,
    _is.OrderByListBuilder<CareProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CareProfile>(
      where: where?.call(CareProfile.t),
      orderBy: orderBy?.call(CareProfile.t),
      orderByList: orderByList?.call(CareProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CareProfile] matching the given query parameters.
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
  Future<CareProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<CareProfileTable>? orderBy,
    _is.OrderByListBuilder<CareProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CareProfile>(
      where: where?.call(CareProfile.t),
      orderBy: orderBy?.call(CareProfile.t),
      orderByList: orderByList?.call(CareProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CareProfile] by its [id] or null if no such row exists.
  Future<CareProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CareProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CareProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [CareProfile]s will have their `id` fields set.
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
  Future<List<CareProfile>> insert(
    _is.DatabaseSession session,
    List<CareProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CareProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CareProfile] and returns the inserted row.
  ///
  /// The returned [CareProfile] will have its `id` field set.
  Future<CareProfile> insertRow(
    _is.DatabaseSession session,
    CareProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CareProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CareProfile]s in the list and returns the resulting rows.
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
  /// The returned [CareProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareProfile>> upsert(
    _is.DatabaseSession session,
    List<CareProfile> rows, {
    required _is.ColumnSelections<CareProfileTable> conflictColumns,
    _is.ColumnSelections<CareProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<CareProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CareProfile>(
      rows,
      conflictColumns: conflictColumns(CareProfile.t),
      updateColumns: updateColumns?.call(CareProfile.t),
      updateWhere: updateWhere?.call(CareProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CareProfile] and returns the resulting row.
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
  /// The returned [CareProfile] will have its `id` field set.
  Future<CareProfile?> upsertRow(
    _is.DatabaseSession session,
    CareProfile row, {
    required _is.ColumnSelections<CareProfileTable> conflictColumns,
    _is.ColumnSelections<CareProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<CareProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CareProfile>(
      row,
      conflictColumns: conflictColumns(CareProfile.t),
      updateColumns: updateColumns?.call(CareProfile.t),
      updateWhere: updateWhere?.call(CareProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [CareProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareProfile>> update(
    _is.DatabaseSession session,
    List<CareProfile> rows, {
    _is.ColumnSelections<CareProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CareProfile>(
      rows,
      columns: columns?.call(CareProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CareProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CareProfile> updateRow(
    _is.DatabaseSession session,
    CareProfile row, {
    _is.ColumnSelections<CareProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CareProfile>(
      row,
      columns: columns?.call(CareProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CareProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CareProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CareProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CareProfile>(
      id,
      columnValues: columnValues(CareProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CareProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CareProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CareProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareProfileTable>? orderBy,
    _is.OrderByListBuilder<CareProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CareProfile>(
      columnValues: columnValues(CareProfile.t.updateTable),
      where: where(CareProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CareProfile.t),
      orderByList: orderByList?.call(CareProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CareProfile]s in the list and returns the deleted rows.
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
  Future<List<CareProfile>> delete(
    _is.DatabaseSession session,
    List<CareProfile> rows, {
    _is.OrderByBuilder<CareProfileTable>? orderBy,
    _is.OrderByListBuilder<CareProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CareProfile>(
      rows,
      orderBy: orderBy?.call(CareProfile.t),
      orderByList: orderByList?.call(CareProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CareProfile].
  Future<CareProfile> deleteRow(
    _is.DatabaseSession session,
    CareProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CareProfile>(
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
  Future<List<CareProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CareProfileTable> where,
    _is.OrderByBuilder<CareProfileTable>? orderBy,
    _is.OrderByListBuilder<CareProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CareProfile>(
      where: where(CareProfile.t),
      orderBy: orderBy?.call(CareProfile.t),
      orderByList: orderByList?.call(CareProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CareProfile>(
      where: where?.call(CareProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CareProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CareProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CareProfile>(
      where: where(CareProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
