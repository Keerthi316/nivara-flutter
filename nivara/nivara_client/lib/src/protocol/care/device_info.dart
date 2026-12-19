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

abstract class DeviceInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DeviceInfo._({
    required this.id,
    required this.paired,
    required this.revoked,
    required this.expires,
    this.lastSeen,
  });

  factory DeviceInfo({
    required int id,
    required bool paired,
    required bool revoked,
    required DateTime expires,
    DateTime? lastSeen,
  }) = _DeviceInfoImpl;

  factory DeviceInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return DeviceInfo(
      id: jsonSerialization['id'] as int,
      paired: _isc.BoolJsonExtension.fromJson(jsonSerialization['paired']),
      revoked: _isc.BoolJsonExtension.fromJson(jsonSerialization['revoked']),
      expires: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expires'],
      ),
      lastSeen: jsonSerialization['lastSeen'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['lastSeen']),
    );
  }

  int id;

  bool paired;

  bool revoked;

  DateTime expires;

  DateTime? lastSeen;

  /// Returns a shallow copy of this [DeviceInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DeviceInfo copyWith({
    int? id,
    bool? paired,
    bool? revoked,
    DateTime? expires,
    DateTime? lastSeen = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeviceInfo',
      'id': id,
      'paired': paired,
      'revoked': revoked,
      'expires': expires.toJson(),
      if (lastSeen != null) 'lastSeen': lastSeen?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DeviceInfo',
      'id': id,
      'paired': paired,
      'revoked': revoked,
      'expires': expires.toJson(),
      if (lastSeen != null) 'lastSeen': lastSeen?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DeviceInfoImpl extends DeviceInfo {
  _DeviceInfoImpl({
    required int id,
    required bool paired,
    required bool revoked,
    required DateTime expires,
    DateTime? lastSeen,
  }) : super._(
         id: id,
         paired: paired,
         revoked: revoked,
         expires: expires,
         lastSeen: lastSeen,
       );

  /// Returns a shallow copy of this [DeviceInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DeviceInfo copyWith({
    int? id,
    bool? paired,
    bool? revoked,
    DateTime? expires,
    DateTime? lastSeen = const _isc.$UndefinedDateTime(),
  }) {
    return DeviceInfo(
      id: id ?? this.id,
      paired: paired ?? this.paired,
      revoked: revoked ?? this.revoked,
      expires: expires ?? this.expires,
      lastSeen: lastSeen is _isc.UndefinedSentinel ? this.lastSeen : lastSeen,
    );
  }
}
