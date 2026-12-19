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
import 'package:nivara_client/src/protocol/protocol.dart' as _ioag6hd9;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class CareNotice
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      at: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
      status: jsonSerialization['status'] as String,
      recurrence: jsonSerialization['recurrence'] as String?,
      category: jsonSerialization['category'] as String?,
      daysDone: jsonSerialization['daysDone'] == null
          ? null
          : _ioag6hd9.Protocol().deserialize<List<String>>(
              jsonSerialization['daysDone'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int patientId;

  String kind;

  String title;

  DateTime at;

  String status;

  String? recurrence;

  String? category;

  List<String>? daysDone;

  /// Returns a shallow copy of this [CareNotice]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CareNotice copyWith({
    int? id,
    int? patientId,
    String? kind,
    String? title,
    DateTime? at,
    String? status,
    String? recurrence,
    String? category,
    List<String>? daysDone = const _isc.$UndefinedList<String>(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    List<String>? daysDone = const _isc.$UndefinedList<String>(),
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
      daysDone: daysDone is _isc.UndefinedSentinel
          ? this.daysDone?.map((e0) => e0).toList()
          : daysDone,
    );
  }
}
