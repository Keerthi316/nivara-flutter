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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class PatientMemory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PatientMemory._({
    required this.id,
    required this.kind,
    required this.name,
    required this.detail,
    this.relationship,
    this.date,
    this.audioTrack,
  });

  factory PatientMemory({
    required int id,
    required String kind,
    required String name,
    required String detail,
    String? relationship,
    String? date,
    int? audioTrack,
  }) = _PatientMemoryImpl;

  factory PatientMemory.fromJson(Map<String, dynamic> jsonSerialization) {
    return PatientMemory(
      id: jsonSerialization['id'] as int,
      kind: jsonSerialization['kind'] as String,
      name: jsonSerialization['name'] as String,
      detail: jsonSerialization['detail'] as String,
      relationship: jsonSerialization['relationship'] as String?,
      date: jsonSerialization['date'] as String?,
      audioTrack: jsonSerialization['audioTrack'] as int?,
    );
  }

  int id;

  String kind;

  String name;

  String detail;

  String? relationship;

  String? date;

  int? audioTrack;

  /// Returns a shallow copy of this [PatientMemory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PatientMemory copyWith({
    int? id,
    String? kind,
    String? name,
    String? detail,
    String? relationship,
    String? date,
    int? audioTrack,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PatientMemory',
      'id': id,
      'kind': kind,
      'name': name,
      'detail': detail,
      if (relationship != null) 'relationship': relationship,
      if (date != null) 'date': date,
      if (audioTrack != null) 'audioTrack': audioTrack,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PatientMemory',
      'id': id,
      'kind': kind,
      'name': name,
      'detail': detail,
      if (relationship != null) 'relationship': relationship,
      if (date != null) 'date': date,
      if (audioTrack != null) 'audioTrack': audioTrack,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PatientMemoryImpl extends PatientMemory {
  _PatientMemoryImpl({
    required int id,
    required String kind,
    required String name,
    required String detail,
    String? relationship,
    String? date,
    int? audioTrack,
  }) : super._(
         id: id,
         kind: kind,
         name: name,
         detail: detail,
         relationship: relationship,
         date: date,
         audioTrack: audioTrack,
       );

  /// Returns a shallow copy of this [PatientMemory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PatientMemory copyWith({
    int? id,
    String? kind,
    String? name,
    String? detail,
    Object? relationship = _Undefined,
    Object? date = _Undefined,
    Object? audioTrack = _Undefined,
  }) {
    return PatientMemory(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      name: name ?? this.name,
      detail: detail ?? this.detail,
      relationship: relationship is String? ? relationship : this.relationship,
      date: date is String? ? date : this.date,
      audioTrack: audioTrack is int? ? audioTrack : this.audioTrack,
    );
  }
}
