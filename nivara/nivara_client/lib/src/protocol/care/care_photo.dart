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
import 'dart:typed_data' as _idt;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class CarePhoto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      jpeg: _isc.ByteDataJsonExtension.fromJson(jsonSerialization['jpeg']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int entryId;

  _idt.ByteData jpeg;

  /// Returns a shallow copy of this [CarePhoto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
