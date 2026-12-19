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
import '../care/review_item.dart' as _i1xi55ze;

abstract class StoryDraft
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StoryDraft._({
    required this.key,
    required this.status,
    required this.candidates,
  });

  factory StoryDraft({
    required String key,
    required String status,
    required List<_i1xi55ze.ReviewItem> candidates,
  }) = _StoryDraftImpl;

  factory StoryDraft.fromJson(Map<String, dynamic> jsonSerialization) {
    return StoryDraft(
      key: jsonSerialization['key'] as String,
      status: jsonSerialization['status'] as String,
      candidates: _ioag6hd9.Protocol().deserialize<List<_i1xi55ze.ReviewItem>>(
        jsonSerialization['candidates'],
      ),
    );
  }

  String key;

  String status;

  List<_i1xi55ze.ReviewItem> candidates;

  /// Returns a shallow copy of this [StoryDraft]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StoryDraft copyWith({
    String? key,
    String? status,
    List<_i1xi55ze.ReviewItem>? candidates,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoryDraft',
      'key': key,
      'status': status,
      'candidates': candidates.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StoryDraft',
      'key': key,
      'status': status,
      'candidates': candidates.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _StoryDraftImpl extends StoryDraft {
  _StoryDraftImpl({
    required String key,
    required String status,
    required List<_i1xi55ze.ReviewItem> candidates,
  }) : super._(
         key: key,
         status: status,
         candidates: candidates,
       );

  /// Returns a shallow copy of this [StoryDraft]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StoryDraft copyWith({
    String? key,
    String? status,
    List<_i1xi55ze.ReviewItem>? candidates,
  }) {
    return StoryDraft(
      key: key ?? this.key,
      status: status ?? this.status,
      candidates:
          candidates ?? this.candidates.map((e0) => e0.copyWith()).toList(),
    );
  }
}
