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
import 'package:nivara_server/src/generated/protocol.dart' as _i8ie12zi;
import 'package:serverpod/serverpod.dart' as _is;

abstract class ReviewItem
    implements _is.SerializableModel, _is.ProtocolSerialization {
  ReviewItem._({
    required this.kind,
    required this.fields,
    required this.items,
    required this.excerpt,
    required this.confidence,
    required this.warnings,
  });

  factory ReviewItem({
    required String kind,
    required Map<String, String> fields,
    required List<String> items,
    required String excerpt,
    required double confidence,
    required List<String> warnings,
  }) = _ReviewItemImpl;

  factory ReviewItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReviewItem(
      kind: jsonSerialization['kind'] as String,
      fields: _i8ie12zi.Protocol().deserialize<Map<String, String>>(
        jsonSerialization['fields'],
      ),
      items: _i8ie12zi.Protocol().deserialize<List<String>>(
        jsonSerialization['items'],
      ),
      excerpt: jsonSerialization['excerpt'] as String,
      confidence: (jsonSerialization['confidence'] as num).toDouble(),
      warnings: _i8ie12zi.Protocol().deserialize<List<String>>(
        jsonSerialization['warnings'],
      ),
    );
  }

  String kind;

  Map<String, String> fields;

  List<String> items;

  String excerpt;

  double confidence;

  List<String> warnings;

  /// Returns a shallow copy of this [ReviewItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ReviewItem copyWith({
    String? kind,
    Map<String, String>? fields,
    List<String>? items,
    String? excerpt,
    double? confidence,
    List<String>? warnings,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReviewItem',
      'kind': kind,
      'fields': fields.toJson(),
      'items': items.toJson(),
      'excerpt': excerpt,
      'confidence': confidence,
      'warnings': warnings.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReviewItem',
      'kind': kind,
      'fields': fields.toJson(),
      'items': items.toJson(),
      'excerpt': excerpt,
      'confidence': confidence,
      'warnings': warnings.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _ReviewItemImpl extends ReviewItem {
  _ReviewItemImpl({
    required String kind,
    required Map<String, String> fields,
    required List<String> items,
    required String excerpt,
    required double confidence,
    required List<String> warnings,
  }) : super._(
         kind: kind,
         fields: fields,
         items: items,
         excerpt: excerpt,
         confidence: confidence,
         warnings: warnings,
       );

  /// Returns a shallow copy of this [ReviewItem]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ReviewItem copyWith({
    String? kind,
    Map<String, String>? fields,
    List<String>? items,
    String? excerpt,
    double? confidence,
    List<String>? warnings,
  }) {
    return ReviewItem(
      kind: kind ?? this.kind,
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
      excerpt: excerpt ?? this.excerpt,
      confidence: confidence ?? this.confidence,
      warnings: warnings ?? this.warnings.map((e0) => e0).toList(),
    );
  }
}
