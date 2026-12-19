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
import 'dart:typed_data' as _idt;
import 'package:serverpod/serverpod.dart' as _is;

abstract class CarePhoto
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CarePhoto._({
    this.id,
    required this.entryId,
    required this.jpeg,
  });

  factory CarePhoto({
    int? id,
    required int entryId,
    required _idt.ByteData jpeg,
  }) = _CarePhotoImpl;

  factory CarePhoto.fromJson(Map<String, dynamic> jsonSerialization) {
    return CarePhoto(
      id: jsonSerialization['id'] as int?,
      entryId: jsonSerialization['entryId'] as int,
      jpeg: _is.ByteDataJsonExtension.fromJson(jsonSerialization['jpeg']),
    );
  }

  static final t = CarePhotoTable();

  static const db = CarePhotoRepository._();

  @override
  int? id;

  int entryId;

  _idt.ByteData jpeg;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CarePhoto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CarePhoto copyWith({
    int? id,
    int? entryId,
    _idt.ByteData? jpeg,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CarePhoto',
      if (id != null) 'id': id,
      'entryId': entryId,
      'jpeg': jpeg.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CarePhoto',
      if (id != null) 'id': id,
      'entryId': entryId,
      'jpeg': jpeg.toJson(),
    };
  }

  static CarePhotoInclude include() {
    return CarePhotoInclude._();
  }

  static CarePhotoIncludeList includeList({
    _is.WhereExpressionBuilder<CarePhotoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CarePhotoTable>? orderBy,
    _is.OrderByListBuilder<CarePhotoTable>? orderByList,
    CarePhotoInclude? include,
  }) {
    return CarePhotoIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CarePhoto.t),
      orderByList: orderByList?.call(CarePhoto.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CarePhotoImpl extends CarePhoto {
  _CarePhotoImpl({
    int? id,
    required int entryId,
    required _idt.ByteData jpeg,
  }) : super._(
         id: id,
         entryId: entryId,
         jpeg: jpeg,
       );

  /// Returns a shallow copy of this [CarePhoto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CarePhoto copyWith({
    Object? id = _Undefined,
    int? entryId,
    _idt.ByteData? jpeg,
  }) {
    return CarePhoto(
      id: id is int? ? id : this.id,
      entryId: entryId ?? this.entryId,
      jpeg: jpeg ?? this.jpeg.clone(),
    );
  }
}

class CarePhotoUpdateTable extends _is.UpdateTable<CarePhotoTable> {
  CarePhotoUpdateTable(super.table);

  _is.ColumnValue<int, int> entryId(int value) => _is.ColumnValue(
    table.entryId,
    value,
  );

  _is.ColumnValue<_idt.ByteData, _idt.ByteData> jpeg(_idt.ByteData value) =>
      _is.ColumnValue(
        table.jpeg,
        value,
      );
}

class CarePhotoTable extends _is.Table<int?> {
  CarePhotoTable({super.tableRelation}) : super(tableName: 'care_photo') {
    updateTable = CarePhotoUpdateTable(this);
    entryId = _is.ColumnInt(
      'entryId',
      this,
    );
    jpeg = _is.ColumnByteData(
      'jpeg',
      this,
    );
  }

  late final CarePhotoUpdateTable updateTable;

  late final _is.ColumnInt entryId;

  late final _is.ColumnByteData jpeg;

  @override
  List<_is.Column> get columns => [
    id,
    entryId,
    jpeg,
  ];
}

class CarePhotoInclude extends _is.IncludeObject {
  CarePhotoInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CarePhoto.t;
}

class CarePhotoIncludeList extends _is.IncludeList {
  CarePhotoIncludeList._({
    _is.WhereExpressionBuilder<CarePhotoTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CarePhoto.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CarePhoto.t;
}

class CarePhotoRepository {
  const CarePhotoRepository._();

  /// Returns a list of [CarePhoto]s matching the given query parameters.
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
  Future<List<CarePhoto>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CarePhotoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CarePhotoTable>? orderBy,
    _is.OrderByListBuilder<CarePhotoTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CarePhoto>(
      where: where?.call(CarePhoto.t),
      orderBy: orderBy?.call(CarePhoto.t),
      orderByList: orderByList?.call(CarePhoto.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CarePhoto]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CarePhoto.t`.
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
  _ida.Stream<List<CarePhoto>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CarePhotoTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CarePhotoTable>? orderBy,
    _is.OrderByListBuilder<CarePhotoTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CarePhoto>(
      where: where?.call(CarePhoto.t),
      orderBy: orderBy?.call(CarePhoto.t),
      orderByList: orderByList?.call(CarePhoto.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CarePhoto] matching the given query parameters.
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
  Future<CarePhoto?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CarePhotoTable>? where,
    int? offset,
    _is.OrderByBuilder<CarePhotoTable>? orderBy,
    _is.OrderByListBuilder<CarePhotoTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CarePhoto>(
      where: where?.call(CarePhoto.t),
      orderBy: orderBy?.call(CarePhoto.t),
      orderByList: orderByList?.call(CarePhoto.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CarePhoto] by its [id] or null if no such row exists.
  Future<CarePhoto?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CarePhoto>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CarePhoto]s in the list and returns the inserted rows.
  ///
  /// The returned [CarePhoto]s will have their `id` fields set.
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
  Future<List<CarePhoto>> insert(
    _is.DatabaseSession session,
    List<CarePhoto> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CarePhoto>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CarePhoto] and returns the inserted row.
  ///
  /// The returned [CarePhoto] will have its `id` field set.
  Future<CarePhoto> insertRow(
    _is.DatabaseSession session,
    CarePhoto row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CarePhoto>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CarePhoto]s in the list and returns the resulting rows.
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
  /// The returned [CarePhoto]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CarePhoto>> upsert(
    _is.DatabaseSession session,
    List<CarePhoto> rows, {
    required _is.ColumnSelections<CarePhotoTable> conflictColumns,
    _is.ColumnSelections<CarePhotoTable>? updateColumns,
    _is.WhereExpressionBuilder<CarePhotoTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CarePhoto>(
      rows,
      conflictColumns: conflictColumns(CarePhoto.t),
      updateColumns: updateColumns?.call(CarePhoto.t),
      updateWhere: updateWhere?.call(CarePhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CarePhoto] and returns the resulting row.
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
  /// The returned [CarePhoto] will have its `id` field set.
  Future<CarePhoto?> upsertRow(
    _is.DatabaseSession session,
    CarePhoto row, {
    required _is.ColumnSelections<CarePhotoTable> conflictColumns,
    _is.ColumnSelections<CarePhotoTable>? updateColumns,
    _is.WhereExpressionBuilder<CarePhotoTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CarePhoto>(
      row,
      conflictColumns: conflictColumns(CarePhoto.t),
      updateColumns: updateColumns?.call(CarePhoto.t),
      updateWhere: updateWhere?.call(CarePhoto.t),
      transaction: transaction,
    );
  }

  /// Updates all [CarePhoto]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CarePhoto>> update(
    _is.DatabaseSession session,
    List<CarePhoto> rows, {
    _is.ColumnSelections<CarePhotoTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CarePhoto>(
      rows,
      columns: columns?.call(CarePhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CarePhoto]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CarePhoto> updateRow(
    _is.DatabaseSession session,
    CarePhoto row, {
    _is.ColumnSelections<CarePhotoTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CarePhoto>(
      row,
      columns: columns?.call(CarePhoto.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CarePhoto] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CarePhoto?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CarePhotoUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CarePhoto>(
      id,
      columnValues: columnValues(CarePhoto.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CarePhoto]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CarePhoto>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CarePhotoUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CarePhotoTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CarePhotoTable>? orderBy,
    _is.OrderByListBuilder<CarePhotoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CarePhoto>(
      columnValues: columnValues(CarePhoto.t.updateTable),
      where: where(CarePhoto.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CarePhoto.t),
      orderByList: orderByList?.call(CarePhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CarePhoto]s in the list and returns the deleted rows.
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
  Future<List<CarePhoto>> delete(
    _is.DatabaseSession session,
    List<CarePhoto> rows, {
    _is.OrderByBuilder<CarePhotoTable>? orderBy,
    _is.OrderByListBuilder<CarePhotoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CarePhoto>(
      rows,
      orderBy: orderBy?.call(CarePhoto.t),
      orderByList: orderByList?.call(CarePhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CarePhoto].
  Future<CarePhoto> deleteRow(
    _is.DatabaseSession session,
    CarePhoto row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CarePhoto>(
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
  Future<List<CarePhoto>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CarePhotoTable> where,
    _is.OrderByBuilder<CarePhotoTable>? orderBy,
    _is.OrderByListBuilder<CarePhotoTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CarePhoto>(
      where: where(CarePhoto.t),
      orderBy: orderBy?.call(CarePhoto.t),
      orderByList: orderByList?.call(CarePhoto.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CarePhotoTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CarePhoto>(
      where: where?.call(CarePhoto.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CarePhoto] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CarePhotoTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CarePhoto>(
      where: where(CarePhoto.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
