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

abstract class BookEntry
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  BookEntry._({
    this.id,
    required this.patientId,
    required this.kind,
    required this.name,
    required this.detail,
    this.relationship,
    this.familiarName,
    this.date,
    this.location,
    required this.items,
    required this.links,
    required this.included,
    required this.sharing,
    this.source,
    required this.approvedBy,
    required this.archived,
    this.audioTrack,
  });

  factory BookEntry({
    int? id,
    required int patientId,
    required String kind,
    required String name,
    required String detail,
    String? relationship,
    String? familiarName,
    String? date,
    String? location,
    required List<String> items,
    required List<int> links,
    required bool included,
    required bool sharing,
    String? source,
    required String approvedBy,
    required bool archived,
    int? audioTrack,
  }) = _BookEntryImpl;

  factory BookEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return BookEntry(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as int,
      kind: jsonSerialization['kind'] as String,
      name: jsonSerialization['name'] as String,
      detail: jsonSerialization['detail'] as String,
      relationship: jsonSerialization['relationship'] as String?,
      familiarName: jsonSerialization['familiarName'] as String?,
      date: jsonSerialization['date'] as String?,
      location: jsonSerialization['location'] as String?,
      items: _i8ie12zi.Protocol().deserialize<List<String>>(
        jsonSerialization['items'],
      ),
      links: _i8ie12zi.Protocol().deserialize<List<int>>(
        jsonSerialization['links'],
      ),
      included: _is.BoolJsonExtension.fromJson(jsonSerialization['included']),
      sharing: _is.BoolJsonExtension.fromJson(jsonSerialization['sharing']),
      source: jsonSerialization['source'] as String?,
      approvedBy: jsonSerialization['approvedBy'] as String,
      archived: _is.BoolJsonExtension.fromJson(jsonSerialization['archived']),
      audioTrack: jsonSerialization['audioTrack'] as int?,
    );
  }

  static final t = BookEntryTable();

  static const db = BookEntryRepository._();

  @override
  int? id;

  int patientId;

  String kind;

  String name;

  String detail;

  String? relationship;

  String? familiarName;

  String? date;

  String? location;

  List<String> items;

  List<int> links;

  bool included;

  bool sharing;

  String? source;

  String approvedBy;

  bool archived;

  int? audioTrack;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [BookEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  BookEntry copyWith({
    int? id,
    int? patientId,
    String? kind,
    String? name,
    String? detail,
    String? relationship,
    String? familiarName,
    String? date,
    String? location,
    List<String>? items,
    List<int>? links,
    bool? included,
    bool? sharing,
    String? source,
    String? approvedBy,
    bool? archived,
    int? audioTrack,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BookEntry',
      if (id != null) 'id': id,
      'patientId': patientId,
      'kind': kind,
      'name': name,
      'detail': detail,
      if (relationship != null) 'relationship': relationship,
      if (familiarName != null) 'familiarName': familiarName,
      if (date != null) 'date': date,
      if (location != null) 'location': location,
      'items': items.toJson(),
      'links': links.toJson(),
      'included': included,
      'sharing': sharing,
      if (source != null) 'source': source,
      'approvedBy': approvedBy,
      'archived': archived,
      if (audioTrack != null) 'audioTrack': audioTrack,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BookEntry',
      if (id != null) 'id': id,
      'patientId': patientId,
      'kind': kind,
      'name': name,
      'detail': detail,
      if (relationship != null) 'relationship': relationship,
      if (familiarName != null) 'familiarName': familiarName,
      if (date != null) 'date': date,
      if (location != null) 'location': location,
      'items': items.toJson(),
      'links': links.toJson(),
      'included': included,
      'sharing': sharing,
      if (source != null) 'source': source,
      'approvedBy': approvedBy,
      'archived': archived,
      if (audioTrack != null) 'audioTrack': audioTrack,
    };
  }

  static BookEntryInclude include() {
    return BookEntryInclude._();
  }

  static BookEntryIncludeList includeList({
    _is.WhereExpressionBuilder<BookEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BookEntryTable>? orderBy,
    _is.OrderByListBuilder<BookEntryTable>? orderByList,
    BookEntryInclude? include,
  }) {
    return BookEntryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BookEntry.t),
      orderByList: orderByList?.call(BookEntry.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BookEntryImpl extends BookEntry {
  _BookEntryImpl({
    int? id,
    required int patientId,
    required String kind,
    required String name,
    required String detail,
    String? relationship,
    String? familiarName,
    String? date,
    String? location,
    required List<String> items,
    required List<int> links,
    required bool included,
    required bool sharing,
    String? source,
    required String approvedBy,
    required bool archived,
    int? audioTrack,
  }) : super._(
         id: id,
         patientId: patientId,
         kind: kind,
         name: name,
         detail: detail,
         relationship: relationship,
         familiarName: familiarName,
         date: date,
         location: location,
         items: items,
         links: links,
         included: included,
         sharing: sharing,
         source: source,
         approvedBy: approvedBy,
         archived: archived,
         audioTrack: audioTrack,
       );

  /// Returns a shallow copy of this [BookEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  BookEntry copyWith({
    Object? id = _Undefined,
    int? patientId,
    String? kind,
    String? name,
    String? detail,
    Object? relationship = _Undefined,
    Object? familiarName = _Undefined,
    Object? date = _Undefined,
    Object? location = _Undefined,
    List<String>? items,
    List<int>? links,
    bool? included,
    bool? sharing,
    Object? source = _Undefined,
    String? approvedBy,
    bool? archived,
    Object? audioTrack = _Undefined,
  }) {
    return BookEntry(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      kind: kind ?? this.kind,
      name: name ?? this.name,
      detail: detail ?? this.detail,
      relationship: relationship is String? ? relationship : this.relationship,
      familiarName: familiarName is String? ? familiarName : this.familiarName,
      date: date is String? ? date : this.date,
      location: location is String? ? location : this.location,
      items: items ?? this.items.map((e0) => e0).toList(),
      links: links ?? this.links.map((e0) => e0).toList(),
      included: included ?? this.included,
      sharing: sharing ?? this.sharing,
      source: source is String? ? source : this.source,
      approvedBy: approvedBy ?? this.approvedBy,
      archived: archived ?? this.archived,
      audioTrack: audioTrack is int? ? audioTrack : this.audioTrack,
    );
  }
}

class BookEntryUpdateTable extends _is.UpdateTable<BookEntryTable> {
  BookEntryUpdateTable(super.table);

  _is.ColumnValue<int, int> patientId(int value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<String, String> kind(String value) => _is.ColumnValue(
    table.kind,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> detail(String value) => _is.ColumnValue(
    table.detail,
    value,
  );

  _is.ColumnValue<String, String> relationship(String? value) =>
      _is.ColumnValue(
        table.relationship,
        value,
      );

  _is.ColumnValue<String, String> familiarName(String? value) =>
      _is.ColumnValue(
        table.familiarName,
        value,
      );

  _is.ColumnValue<String, String> date(String? value) => _is.ColumnValue(
    table.date,
    value,
  );

  _is.ColumnValue<String, String> location(String? value) => _is.ColumnValue(
    table.location,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> items(List<String> value) =>
      _is.ColumnValue(
        table.items,
        value,
      );

  _is.ColumnValue<List<int>, List<int>> links(List<int> value) =>
      _is.ColumnValue(
        table.links,
        value,
      );

  _is.ColumnValue<bool, bool> included(bool value) => _is.ColumnValue(
    table.included,
    value,
  );

  _is.ColumnValue<bool, bool> sharing(bool value) => _is.ColumnValue(
    table.sharing,
    value,
  );

  _is.ColumnValue<String, String> source(String? value) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<String, String> approvedBy(String value) => _is.ColumnValue(
    table.approvedBy,
    value,
  );

  _is.ColumnValue<bool, bool> archived(bool value) => _is.ColumnValue(
    table.archived,
    value,
  );

  _is.ColumnValue<int, int> audioTrack(int? value) => _is.ColumnValue(
    table.audioTrack,
    value,
  );
}

class BookEntryTable extends _is.Table<int?> {
  BookEntryTable({super.tableRelation}) : super(tableName: 'book_entry') {
    updateTable = BookEntryUpdateTable(this);
    patientId = _is.ColumnInt(
      'patientId',
      this,
    );
    kind = _is.ColumnString(
      'kind',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    detail = _is.ColumnString(
      'detail',
      this,
    );
    relationship = _is.ColumnString(
      'relationship',
      this,
    );
    familiarName = _is.ColumnString(
      'familiarName',
      this,
    );
    date = _is.ColumnString(
      'date',
      this,
    );
    location = _is.ColumnString(
      'location',
      this,
    );
    items = _is.ColumnSerializable<List<String>>(
      'items',
      this,
    );
    links = _is.ColumnSerializable<List<int>>(
      'links',
      this,
    );
    included = _is.ColumnBool(
      'included',
      this,
    );
    sharing = _is.ColumnBool(
      'sharing',
      this,
    );
    source = _is.ColumnString(
      'source',
      this,
    );
    approvedBy = _is.ColumnString(
      'approvedBy',
      this,
    );
    archived = _is.ColumnBool(
      'archived',
      this,
    );
    audioTrack = _is.ColumnInt(
      'audioTrack',
      this,
    );
  }

  late final BookEntryUpdateTable updateTable;

  late final _is.ColumnInt patientId;

  late final _is.ColumnString kind;

  late final _is.ColumnString name;

  late final _is.ColumnString detail;

  late final _is.ColumnString relationship;

  late final _is.ColumnString familiarName;

  late final _is.ColumnString date;

  late final _is.ColumnString location;

  late final _is.ColumnSerializable<List<String>> items;

  late final _is.ColumnSerializable<List<int>> links;

  late final _is.ColumnBool included;

  late final _is.ColumnBool sharing;

  late final _is.ColumnString source;

  late final _is.ColumnString approvedBy;

  late final _is.ColumnBool archived;

  late final _is.ColumnInt audioTrack;

  @override
  List<_is.Column> get columns => [
    id,
    patientId,
    kind,
    name,
    detail,
    relationship,
    familiarName,
    date,
    location,
    items,
    links,
    included,
    sharing,
    source,
    approvedBy,
    archived,
    audioTrack,
  ];
}

class BookEntryInclude extends _is.IncludeObject {
  BookEntryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => BookEntry.t;
}

class BookEntryIncludeList extends _is.IncludeList {
  BookEntryIncludeList._({
    _is.WhereExpressionBuilder<BookEntryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(BookEntry.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => BookEntry.t;
}

class BookEntryRepository {
  const BookEntryRepository._();

  /// Returns a list of [BookEntry]s matching the given query parameters.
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
  Future<List<BookEntry>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BookEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BookEntryTable>? orderBy,
    _is.OrderByListBuilder<BookEntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<BookEntry>(
      where: where?.call(BookEntry.t),
      orderBy: orderBy?.call(BookEntry.t),
      orderByList: orderByList?.call(BookEntry.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [BookEntry]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `BookEntry.t`.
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
  _ida.Stream<List<BookEntry>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BookEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BookEntryTable>? orderBy,
    _is.OrderByListBuilder<BookEntryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<BookEntry>(
      where: where?.call(BookEntry.t),
      orderBy: orderBy?.call(BookEntry.t),
      orderByList: orderByList?.call(BookEntry.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [BookEntry] matching the given query parameters.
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
  Future<BookEntry?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BookEntryTable>? where,
    int? offset,
    _is.OrderByBuilder<BookEntryTable>? orderBy,
    _is.OrderByListBuilder<BookEntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<BookEntry>(
      where: where?.call(BookEntry.t),
      orderBy: orderBy?.call(BookEntry.t),
      orderByList: orderByList?.call(BookEntry.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [BookEntry] by its [id] or null if no such row exists.
  Future<BookEntry?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<BookEntry>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [BookEntry]s in the list and returns the inserted rows.
  ///
  /// The returned [BookEntry]s will have their `id` fields set.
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
  Future<List<BookEntry>> insert(
    _is.DatabaseSession session,
    List<BookEntry> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<BookEntry>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [BookEntry] and returns the inserted row.
  ///
  /// The returned [BookEntry] will have its `id` field set.
  Future<BookEntry> insertRow(
    _is.DatabaseSession session,
    BookEntry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<BookEntry>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [BookEntry]s in the list and returns the resulting rows.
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
  /// The returned [BookEntry]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BookEntry>> upsert(
    _is.DatabaseSession session,
    List<BookEntry> rows, {
    required _is.ColumnSelections<BookEntryTable> conflictColumns,
    _is.ColumnSelections<BookEntryTable>? updateColumns,
    _is.WhereExpressionBuilder<BookEntryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<BookEntry>(
      rows,
      conflictColumns: conflictColumns(BookEntry.t),
      updateColumns: updateColumns?.call(BookEntry.t),
      updateWhere: updateWhere?.call(BookEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [BookEntry] and returns the resulting row.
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
  /// The returned [BookEntry] will have its `id` field set.
  Future<BookEntry?> upsertRow(
    _is.DatabaseSession session,
    BookEntry row, {
    required _is.ColumnSelections<BookEntryTable> conflictColumns,
    _is.ColumnSelections<BookEntryTable>? updateColumns,
    _is.WhereExpressionBuilder<BookEntryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<BookEntry>(
      row,
      conflictColumns: conflictColumns(BookEntry.t),
      updateColumns: updateColumns?.call(BookEntry.t),
      updateWhere: updateWhere?.call(BookEntry.t),
      transaction: transaction,
    );
  }

  /// Updates all [BookEntry]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BookEntry>> update(
    _is.DatabaseSession session,
    List<BookEntry> rows, {
    _is.ColumnSelections<BookEntryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<BookEntry>(
      rows,
      columns: columns?.call(BookEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [BookEntry]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<BookEntry> updateRow(
    _is.DatabaseSession session,
    BookEntry row, {
    _is.ColumnSelections<BookEntryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<BookEntry>(
      row,
      columns: columns?.call(BookEntry.t),
      transaction: transaction,
    );
  }

  /// Updates a single [BookEntry] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<BookEntry?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<BookEntryUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<BookEntry>(
      id,
      columnValues: columnValues(BookEntry.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [BookEntry]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<BookEntry>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<BookEntryUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<BookEntryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<BookEntryTable>? orderBy,
    _is.OrderByListBuilder<BookEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<BookEntry>(
      columnValues: columnValues(BookEntry.t.updateTable),
      where: where(BookEntry.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(BookEntry.t),
      orderByList: orderByList?.call(BookEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [BookEntry]s in the list and returns the deleted rows.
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
  Future<List<BookEntry>> delete(
    _is.DatabaseSession session,
    List<BookEntry> rows, {
    _is.OrderByBuilder<BookEntryTable>? orderBy,
    _is.OrderByListBuilder<BookEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<BookEntry>(
      rows,
      orderBy: orderBy?.call(BookEntry.t),
      orderByList: orderByList?.call(BookEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [BookEntry].
  Future<BookEntry> deleteRow(
    _is.DatabaseSession session,
    BookEntry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<BookEntry>(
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
  Future<List<BookEntry>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BookEntryTable> where,
    _is.OrderByBuilder<BookEntryTable>? orderBy,
    _is.OrderByListBuilder<BookEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<BookEntry>(
      where: where(BookEntry.t),
      orderBy: orderBy?.call(BookEntry.t),
      orderByList: orderByList?.call(BookEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<BookEntryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<BookEntry>(
      where: where?.call(BookEntry.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [BookEntry] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<BookEntryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<BookEntry>(
      where: where(BookEntry.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
