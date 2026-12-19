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

abstract class CareScore
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CareScore._({
    this.id,
    required this.patientId,
    required this.roundKey,
    required this.game,
    required this.level,
    required this.language,
    required this.completed,
    required this.accuracy,
    required this.hints,
    required this.attempts,
    required this.durationMs,
    required this.at,
  });

  factory CareScore({
    int? id,
    required int patientId,
    required String roundKey,
    required String game,
    required int level,
    required String language,
    required bool completed,
    required double accuracy,
    required int hints,
    required int attempts,
    required int durationMs,
    required DateTime at,
  }) = _CareScoreImpl;

  factory CareScore.fromJson(Map<String, dynamic> jsonSerialization) {
    return CareScore(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as int,
      roundKey: jsonSerialization['roundKey'] as String,
      game: jsonSerialization['game'] as String,
      level: jsonSerialization['level'] as int,
      language: jsonSerialization['language'] as String,
      completed: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['completed'],
      ),
      accuracy: (jsonSerialization['accuracy'] as num).toDouble(),
      hints: jsonSerialization['hints'] as int,
      attempts: jsonSerialization['attempts'] as int,
      durationMs: jsonSerialization['durationMs'] as int,
      at: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['at']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int patientId;

  String roundKey;

  String game;

  int level;

  String language;

  bool completed;

  double accuracy;

  int hints;

  int attempts;

  int durationMs;

  DateTime at;

  /// Returns a shallow copy of this [CareScore]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CareScore copyWith({
    int? id,
    int? patientId,
    String? roundKey,
    String? game,
    int? level,
    String? language,
    bool? completed,
    double? accuracy,
    int? hints,
    int? attempts,
    int? durationMs,
    DateTime? at,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CareScore',
      if (id != null) 'id': id,
      'patientId': patientId,
      'roundKey': roundKey,
      'game': game,
      'level': level,
      'language': language,
      'completed': completed,
      'accuracy': accuracy,
      'hints': hints,
      'attempts': attempts,
      'durationMs': durationMs,
      'at': at.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CareScore',
      if (id != null) 'id': id,
      'patientId': patientId,
      'roundKey': roundKey,
      'game': game,
      'level': level,
      'language': language,
      'completed': completed,
      'accuracy': accuracy,
      'hints': hints,
      'attempts': attempts,
      'durationMs': durationMs,
      'at': at.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CareScoreImpl extends CareScore {
  _CareScoreImpl({
    int? id,
    required int patientId,
    required String roundKey,
    required String game,
    required int level,
    required String language,
    required bool completed,
    required double accuracy,
    required int hints,
    required int attempts,
    required int durationMs,
    required DateTime at,
  }) : super._(
         id: id,
         patientId: patientId,
         roundKey: roundKey,
         game: game,
         level: level,
         language: language,
         completed: completed,
         accuracy: accuracy,
         hints: hints,
         attempts: attempts,
         durationMs: durationMs,
         at: at,
       );

  /// Returns a shallow copy of this [CareScore]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CareScore copyWith({
    Object? id = _Undefined,
    int? patientId,
    String? roundKey,
    String? game,
    int? level,
    String? language,
    bool? completed,
    double? accuracy,
    int? hints,
    int? attempts,
    int? durationMs,
    DateTime? at,
  }) {
    return CareScore(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      roundKey: roundKey ?? this.roundKey,
      game: game ?? this.game,
      level: level ?? this.level,
      language: language ?? this.language,
      completed: completed ?? this.completed,
      accuracy: accuracy ?? this.accuracy,
      hints: hints ?? this.hints,
      attempts: attempts ?? this.attempts,
      durationMs: durationMs ?? this.durationMs,
      at: at ?? this.at,
    );
  }
}
