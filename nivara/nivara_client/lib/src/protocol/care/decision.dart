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

abstract class Decision
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Decision._({
    required this.index,
    required this.fields,
    required this.items,
    required this.included,
  });

  factory Decision({
    required int index,
    required Map<String, String> fields,
    required List<String> items,
    required bool included,
  }) = _DecisionImpl;

  factory Decision.fromJson(Map<String, dynamic> jsonSerialization) {
    return Decision(
      index: jsonSerialization['index'] as int,
      fields: _ioag6hd9.Protocol().deserialize<Map<String, String>>(
        jsonSerialization['fields'],
      ),
      items: _ioag6hd9.Protocol().deserialize<List<String>>(
        jsonSerialization['items'],
      ),
      included: _isc.BoolJsonExtension.fromJson(jsonSerialization['included']),
    );
  }

  int index;

  Map<String, String> fields;

  List<String> items;

  bool included;

  /// Returns a shallow copy of this [Decision]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Decision copyWith({
    int? index,
    Map<String, String>? fields,
    List<String>? items,
    bool? included,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Decision',
      'index': index,
      'fields': fields.toJson(),
      'items': items.toJson(),
      'included': included,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Decision',
      'index': index,
      'fields': fields.toJson(),
      'items': items.toJson(),
      'included': included,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DecisionImpl extends Decision {
  _DecisionImpl({
    required int index,
    required Map<String, String> fields,
    required List<String> items,
    required bool included,
  }) : super._(
         index: index,
         fields: fields,
         items: items,
         included: included,
       );

  /// Returns a shallow copy of this [Decision]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Decision copyWith({
    int? index,
    Map<String, String>? fields,
    List<String>? items,
    bool? included,
  }) {
    return Decision(
      index: index ?? this.index,
      fields:
          fields ??
          this.fields.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      items: items ?? this.items.map((e0) => e0).toList(),
      included: included ?? this.included,
    );
  }
}
