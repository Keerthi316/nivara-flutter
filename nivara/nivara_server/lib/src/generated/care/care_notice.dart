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
import 'package:nivara_server/src/generated/protocol.dart' as _i8ie12zi;
import 'package:serverpod/serverpod.dart' as _is;

abstract class CareNotice
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CareNotice._({
    this.id,
    required this.patientId,
    required this.kind,
    required this.title,
    required this.at,
    required this.status,
    this.recurrence,
    this.category,
    this.daysDone,
  });

  factory CareNotice({
    int? id,
    required int patientId,
    required String kind,
    required String title,
    required DateTime at,
    required String status,
    String? recurrence,
    String? category,
    List<String>? daysDone,
  }) = _CareNoticeImpl;

  factory CareNotice.fromJson(Map<String, dynamic> jsonSerialization) {
    return CareNotice(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as int,
      kind: jsonSerialization['kind'] as String,
      title: jsonSerialization['title'] as String,
      at: _is.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      status: jsonSerialization['status'] as String,
      recurrence: jsonSerialization['recurrence'] as String?,
      category: jsonSerialization['category'] as String?,
      daysDone: jsonSerialization['daysDone'] == null
          ? null
          : _i8ie12zi.Protocol().deserialize<List<String>>(
              jsonSerialization['daysDone'],
            ),
    );
  }

  static final t = CareNoticeTable();

  static const db = CareNoticeRepository._();

  @override
  int? id;

  int patientId;

  String kind;

  String title;

  DateTime at;

  String status;

  String? recurrence;

  String? category;

  List<String>? daysDone;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CareNotice]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CareNotice copyWith({
    int? id,
    int? patientId,
    String? kind,
    String? title,
    DateTime? at,
    String? status,
    String? recurrence,
    String? category,
    List<String>? daysDone = const _is.$UndefinedList<String>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CareNotice',
      if (id != null) 'id': id,
      'patientId': patientId,
      'kind': kind,
      'title': title,
      'at': at.toJson(),
      'status': status,
      if (recurrence != null) 'recurrence': recurrence,
      if (category != null) 'category': category,
      if (daysDone != null) 'daysDone': daysDone?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CareNotice',
      if (id != null) 'id': id,
      'patientId': patientId,
      'kind': kind,
      'title': title,
      'at': at.toJson(),
      'status': status,
      if (recurrence != null) 'recurrence': recurrence,
      if (category != null) 'category': category,
      if (daysDone != null) 'daysDone': daysDone?.toJson(),
    };
  }

  static CareNoticeInclude include() {
    return CareNoticeInclude._();
  }

  static CareNoticeIncludeList includeList({
    _is.WhereExpressionBuilder<CareNoticeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareNoticeTable>? orderBy,
    _is.OrderByListBuilder<CareNoticeTable>? orderByList,
    CareNoticeInclude? include,
  }) {
    return CareNoticeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CareNotice.t),
      orderByList: orderByList?.call(CareNotice.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CareNoticeImpl extends CareNotice {
  _CareNoticeImpl({
    int? id,
    required int patientId,
    required String kind,
    required String title,
    required DateTime at,
    required String status,
    String? recurrence,
    String? category,
    List<String>? daysDone,
  }) : super._(
         id: id,
         patientId: patientId,
         kind: kind,
         title: title,
         at: at,
         status: status,
         recurrence: recurrence,
         category: category,
         daysDone: daysDone,
       );

  /// Returns a shallow copy of this [CareNotice]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CareNotice copyWith({
    Object? id = _Undefined,
    int? patientId,
    String? kind,
    String? title,
    DateTime? at,
    String? status,
    Object? recurrence = _Undefined,
    Object? category = _Undefined,
    List<String>? daysDone = const _is.$UndefinedList<String>(),
  }) {
    return CareNotice(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      kind: kind ?? this.kind,
      title: title ?? this.title,
      at: at ?? this.at,
      status: status ?? this.status,
      recurrence: recurrence is String? ? recurrence : this.recurrence,
      category: category is String? ? category : this.category,
      daysDone: daysDone is _is.UndefinedSentinel
          ? this.daysDone?.map((e0) => e0).toList()
          : daysDone,
    );
  }
}

class CareNoticeUpdateTable extends _is.UpdateTable<CareNoticeTable> {
  CareNoticeUpdateTable(super.table);

  _is.ColumnValue<int, int> patientId(int value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<String, String> kind(String value) => _is.ColumnValue(
    table.kind,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> at(DateTime value) => _is.ColumnValue(
    table.at,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> recurrence(String? value) => _is.ColumnValue(
    table.recurrence,
    value,
  );

  _is.ColumnValue<String, String> category(String? value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> daysDone(List<String>? value) =>
      _is.ColumnValue(
        table.daysDone,
        value,
      );
}

class CareNoticeTable extends _is.Table<int?> {
  CareNoticeTable({super.tableRelation}) : super(tableName: 'care_notice') {
    updateTable = CareNoticeUpdateTable(this);
    patientId = _is.ColumnInt(
      'patientId',
      this,
    );
    kind = _is.ColumnString(
      'kind',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    at = _is.ColumnDateTime(
      'at',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    recurrence = _is.ColumnString(
      'recurrence',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    daysDone = _is.ColumnSerializable<List<String>>(
      'daysDone',
      this,
    );
  }

  late final CareNoticeUpdateTable updateTable;

  late final _is.ColumnInt patientId;

  late final _is.ColumnString kind;

  late final _is.ColumnString title;

  late final _is.ColumnDateTime at;

  late final _is.ColumnString status;

  late final _is.ColumnString recurrence;

  late final _is.ColumnString category;

  late final _is.ColumnSerializable<List<String>> daysDone;

  @override
  List<_is.Column> get columns => [
    id,
    patientId,
    kind,
    title,
    at,
    status,
    recurrence,
    category,
    daysDone,
  ];
}

class CareNoticeInclude extends _is.IncludeObject {
  CareNoticeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CareNotice.t;
}

class CareNoticeIncludeList extends _is.IncludeList {
  CareNoticeIncludeList._({
    _is.WhereExpressionBuilder<CareNoticeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CareNotice.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CareNotice.t;
}

class CareNoticeRepository {
  const CareNoticeRepository._();

  /// Returns a list of [CareNotice]s matching the given query parameters.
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
  Future<List<CareNotice>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareNoticeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareNoticeTable>? orderBy,
    _is.OrderByListBuilder<CareNoticeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CareNotice>(
      where: where?.call(CareNotice.t),
      orderBy: orderBy?.call(CareNotice.t),
      orderByList: orderByList?.call(CareNotice.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CareNotice]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CareNotice.t`.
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
  _ida.Stream<List<CareNotice>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareNoticeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareNoticeTable>? orderBy,
    _is.OrderByListBuilder<CareNoticeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CareNotice>(
      where: where?.call(CareNotice.t),
      orderBy: orderBy?.call(CareNotice.t),
      orderByList: orderByList?.call(CareNotice.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CareNotice] matching the given query parameters.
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
  Future<CareNotice?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareNoticeTable>? where,
    int? offset,
    _is.OrderByBuilder<CareNoticeTable>? orderBy,
    _is.OrderByListBuilder<CareNoticeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CareNotice>(
      where: where?.call(CareNotice.t),
      orderBy: orderBy?.call(CareNotice.t),
      orderByList: orderByList?.call(CareNotice.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CareNotice] by its [id] or null if no such row exists.
  Future<CareNotice?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CareNotice>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CareNotice]s in the list and returns the inserted rows.
  ///
  /// The returned [CareNotice]s will have their `id` fields set.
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
  Future<List<CareNotice>> insert(
    _is.DatabaseSession session,
    List<CareNotice> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CareNotice>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CareNotice] and returns the inserted row.
  ///
  /// The returned [CareNotice] will have its `id` field set.
  Future<CareNotice> insertRow(
    _is.DatabaseSession session,
    CareNotice row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CareNotice>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CareNotice]s in the list and returns the resulting rows.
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
  /// The returned [CareNotice]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareNotice>> upsert(
    _is.DatabaseSession session,
    List<CareNotice> rows, {
    required _is.ColumnSelections<CareNoticeTable> conflictColumns,
    _is.ColumnSelections<CareNoticeTable>? updateColumns,
    _is.WhereExpressionBuilder<CareNoticeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CareNotice>(
      rows,
      conflictColumns: conflictColumns(CareNotice.t),
      updateColumns: updateColumns?.call(CareNotice.t),
      updateWhere: updateWhere?.call(CareNotice.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CareNotice] and returns the resulting row.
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
  /// The returned [CareNotice] will have its `id` field set.
  Future<CareNotice?> upsertRow(
    _is.DatabaseSession session,
    CareNotice row, {
    required _is.ColumnSelections<CareNoticeTable> conflictColumns,
    _is.ColumnSelections<CareNoticeTable>? updateColumns,
    _is.WhereExpressionBuilder<CareNoticeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CareNotice>(
      row,
      conflictColumns: conflictColumns(CareNotice.t),
      updateColumns: updateColumns?.call(CareNotice.t),
      updateWhere: updateWhere?.call(CareNotice.t),
      transaction: transaction,
    );
  }

  /// Updates all [CareNotice]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareNotice>> update(
    _is.DatabaseSession session,
    List<CareNotice> rows, {
    _is.ColumnSelections<CareNoticeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CareNotice>(
      rows,
      columns: columns?.call(CareNotice.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CareNotice]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CareNotice> updateRow(
    _is.DatabaseSession session,
    CareNotice row, {
    _is.ColumnSelections<CareNoticeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CareNotice>(
      row,
      columns: columns?.call(CareNotice.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CareNotice] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CareNotice?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CareNoticeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CareNotice>(
      id,
      columnValues: columnValues(CareNotice.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CareNotice]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CareNotice>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CareNoticeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CareNoticeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CareNoticeTable>? orderBy,
    _is.OrderByListBuilder<CareNoticeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CareNotice>(
      columnValues: columnValues(CareNotice.t.updateTable),
      where: where(CareNotice.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CareNotice.t),
      orderByList: orderByList?.call(CareNotice.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CareNotice]s in the list and returns the deleted rows.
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
  Future<List<CareNotice>> delete(
    _is.DatabaseSession session,
    List<CareNotice> rows, {
    _is.OrderByBuilder<CareNoticeTable>? orderBy,
    _is.OrderByListBuilder<CareNoticeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CareNotice>(
      rows,
      orderBy: orderBy?.call(CareNotice.t),
      orderByList: orderByList?.call(CareNotice.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CareNotice].
  Future<CareNotice> deleteRow(
    _is.DatabaseSession session,
    CareNotice row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CareNotice>(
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
  Future<List<CareNotice>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CareNoticeTable> where,
    _is.OrderByBuilder<CareNoticeTable>? orderBy,
    _is.OrderByListBuilder<CareNoticeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CareNotice>(
      where: where(CareNotice.t),
      orderBy: orderBy?.call(CareNotice.t),
      orderByList: orderByList?.call(CareNotice.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CareNoticeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CareNotice>(
      where: where?.call(CareNotice.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CareNotice] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CareNoticeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CareNotice>(
      where: where(CareNotice.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
