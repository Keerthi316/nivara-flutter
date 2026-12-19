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

abstract class Difficulty
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Difficulty._({
    required this.game,
    required this.level,
    this.reason,
  });

  factory Difficulty({
    required String game,
    required int level,
    String? reason,
  }) = _DifficultyImpl;

  factory Difficulty.fromJson(Map<String, dynamic> jsonSerialization) {
    return Difficulty(
      game: jsonSerialization['game'] as String,
      level: jsonSerialization['level'] as int,
      reason: jsonSerialization['reason'] as String?,
    );
  }

  String game;

  int level;

  String? reason;

  /// Returns a shallow copy of this [Difficulty]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Difficulty copyWith({
    String? game,
    int? level,
    String? reason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Difficulty',
      'game': game,
      'level': level,
      if (reason != null) 'reason': reason,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Difficulty',
      'game': game,
      'level': level,
      if (reason != null) 'reason': reason,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DifficultyImpl extends Difficulty {
  _DifficultyImpl({
    required String game,
    required int level,
    String? reason,
  }) : super._(
         game: game,
         level: level,
         reason: reason,
       );

  /// Returns a shallow copy of this [Difficulty]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Difficulty copyWith({
    String? game,
    int? level,
    Object? reason = _Undefined,
  }) {
    return Difficulty(
      game: game ?? this.game,
      level: level ?? this.level,
      reason: reason is String? ? reason : this.reason,
    );
  }
}
