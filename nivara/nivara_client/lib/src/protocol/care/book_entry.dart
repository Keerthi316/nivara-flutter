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

abstract class BookEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      items: _ioag6hd9.Protocol().deserialize<List<String>>(
        jsonSerialization['items'],
      ),
      links: _ioag6hd9.Protocol().deserialize<List<int>>(
        jsonSerialization['links'],
      ),
      included: _isc.BoolJsonExtension.fromJson(jsonSerialization['included']),
      sharing: _isc.BoolJsonExtension.fromJson(jsonSerialization['sharing']),
      source: jsonSerialization['source'] as String?,
      approvedBy: jsonSerialization['approvedBy'] as String,
      archived: _isc.BoolJsonExtension.fromJson(jsonSerialization['archived']),
      audioTrack: jsonSerialization['audioTrack'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [BookEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
