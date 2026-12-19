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

abstract class CareProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      synthetic: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['synthetic'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String fullName;

  String preferredName;

  String language;

  String timezone;

  int version;

  bool synthetic;

  /// Returns a shallow copy of this [CareProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
