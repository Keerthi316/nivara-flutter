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

abstract class CareGrant
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CareGrant._({
    this.id,
    required this.patientId,
    required this.actor,
    required this.role,
  });

  factory CareGrant({
    int? id,
    required int patientId,
    required String actor,
    required String role,
  }) = _CareGrantImpl;

  factory CareGrant.fromJson(Map<String, dynamic> jsonSerialization) {
    return CareGrant(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as int,
      actor: jsonSerialization['actor'] as String,
      role: jsonSerialization['role'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int patientId;

  String actor;

  String role;

  /// Returns a shallow copy of this [CareGrant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CareGrant copyWith({
    int? id,
    int? patientId,
    String? actor,
    String? role,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CareGrant',
      if (id != null) 'id': id,
      'patientId': patientId,
      'actor': actor,
      'role': role,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CareGrant',
      if (id != null) 'id': id,
      'patientId': patientId,
      'actor': actor,
      'role': role,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CareGrantImpl extends CareGrant {
  _CareGrantImpl({
    int? id,
    required int patientId,
    required String actor,
    required String role,
  }) : super._(
         id: id,
         patientId: patientId,
         actor: actor,
         role: role,
       );

  /// Returns a shallow copy of this [CareGrant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CareGrant copyWith({
    Object? id = _Undefined,
    int? patientId,
    String? actor,
    String? role,
  }) {
    return CareGrant(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      actor: actor ?? this.actor,
      role: role ?? this.role,
    );
  }
}
