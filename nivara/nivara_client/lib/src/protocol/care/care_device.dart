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

abstract class CareDevice
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CareDevice._({
    this.id,
    required this.patientId,
    required this.digest,
    required this.expires,
    required this.paired,
    required this.revoked,
    this.lastSeen,
  });

  factory CareDevice({
    int? id,
    required int patientId,
    required String digest,
    required DateTime expires,
    required bool paired,
    required bool revoked,
    DateTime? lastSeen,
  }) = _CareDeviceImpl;

  factory CareDevice.fromJson(Map<String, dynamic> jsonSerialization) {
    return CareDevice(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as int,
      digest: jsonSerialization['digest'] as String,
      expires: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expires'],
      ),
      paired: _isc.BoolJsonExtension.fromJson(jsonSerialization['paired']),
      revoked: _isc.BoolJsonExtension.fromJson(jsonSerialization['revoked']),
      lastSeen: jsonSerialization['lastSeen'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['lastSeen']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int patientId;

  String digest;

  DateTime expires;

  bool paired;

  bool revoked;

  DateTime? lastSeen;

  /// Returns a shallow copy of this [CareDevice]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CareDevice copyWith({
    int? id,
    int? patientId,
    String? digest,
    DateTime? expires,
    bool? paired,
    bool? revoked,
    DateTime? lastSeen = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CareDevice',
      if (id != null) 'id': id,
      'patientId': patientId,
      'digest': digest,
      'expires': expires.toJson(),
      'paired': paired,
      'revoked': revoked,
      if (lastSeen != null) 'lastSeen': lastSeen?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CareDevice',
      if (id != null) 'id': id,
      'patientId': patientId,
      'digest': digest,
      'expires': expires.toJson(),
      'paired': paired,
      'revoked': revoked,
      if (lastSeen != null) 'lastSeen': lastSeen?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CareDeviceImpl extends CareDevice {
  _CareDeviceImpl({
    int? id,
    required int patientId,
    required String digest,
    required DateTime expires,
    required bool paired,
    required bool revoked,
    DateTime? lastSeen,
  }) : super._(
         id: id,
         patientId: patientId,
         digest: digest,
         expires: expires,
         paired: paired,
         revoked: revoked,
         lastSeen: lastSeen,
       );

  /// Returns a shallow copy of this [CareDevice]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CareDevice copyWith({
    Object? id = _Undefined,
    int? patientId,
    String? digest,
    DateTime? expires,
    bool? paired,
    bool? revoked,
    DateTime? lastSeen = const _isc.$UndefinedDateTime(),
  }) {
    return CareDevice(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      digest: digest ?? this.digest,
      expires: expires ?? this.expires,
      paired: paired ?? this.paired,
      revoked: revoked ?? this.revoked,
      lastSeen: lastSeen is _isc.UndefinedSentinel ? this.lastSeen : lastSeen,
    );
  }
}
