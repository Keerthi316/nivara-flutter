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
import 'package:serverpod/serverpod.dart' as _is;

abstract class DeviceInfo
    implements _is.SerializableModel, _is.ProtocolSerialization {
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
      paired: _is.BoolJsonExtension.fromJson(jsonSerialization['paired']),
      revoked: _is.BoolJsonExtension.fromJson(jsonSerialization['revoked']),
      expires: _is.DateTimeJsonExtension.fromJson(jsonSerialization['expires']),
      lastSeen: jsonSerialization['lastSeen'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['lastSeen']),
    );
  }

  int id;

  bool paired;

  bool revoked;

  DateTime expires;

  DateTime? lastSeen;

  /// Returns a shallow copy of this [DeviceInfo]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  DeviceInfo copyWith({
    int? id,
    bool? paired,
    bool? revoked,
    DateTime? expires,
    DateTime? lastSeen = const _is.$UndefinedDateTime(),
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
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
  @override
  DeviceInfo copyWith({
    int? id,
    bool? paired,
    bool? revoked,
    DateTime? expires,
    DateTime? lastSeen = const _is.$UndefinedDateTime(),
  }) {
    return DeviceInfo(
      id: id ?? this.id,
      paired: paired ?? this.paired,
      revoked: revoked ?? this.revoked,
      expires: expires ?? this.expires,
      lastSeen: lastSeen is _is.UndefinedSentinel ? this.lastSeen : lastSeen,
    );
  }
}
