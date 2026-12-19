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

abstract class PlayView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlayView._({
    required this.key,
    required this.game,
    required this.level,
    required this.revision,
    this.prompt,
    this.media,
    required this.choices,
    required this.used,
    required this.shown,
    this.hint,
    required this.covered,
    required this.paused,
    required this.preview,
    required this.done,
    required this.closed,
    required this.canHint,
    required this.index,
    required this.total,
  });

  factory PlayView({
    required String key,
    required String game,
    required int level,
    required int revision,
    String? prompt,
    String? media,
    required List<String> choices,
    required List<int> used,
    required List<int> shown,
    String? hint,
    required int covered,
    required bool paused,
    required bool preview,
    required bool done,
    required bool closed,
    required bool canHint,
    required int index,
    required int total,
  }) = _PlayViewImpl;

  factory PlayView.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlayView(
      key: jsonSerialization['key'] as String,
      game: jsonSerialization['game'] as String,
      level: jsonSerialization['level'] as int,
      revision: jsonSerialization['revision'] as int,
      prompt: jsonSerialization['prompt'] as String?,
      media: jsonSerialization['media'] as String?,
      choices: _ioag6hd9.Protocol().deserialize<List<String>>(
        jsonSerialization['choices'],
      ),
      used: _ioag6hd9.Protocol().deserialize<List<int>>(
        jsonSerialization['used'],
      ),
      shown: _ioag6hd9.Protocol().deserialize<List<int>>(
        jsonSerialization['shown'],
      ),
      hint: jsonSerialization['hint'] as String?,
      covered: jsonSerialization['covered'] as int,
      paused: _isc.BoolJsonExtension.fromJson(jsonSerialization['paused']),
      preview: _isc.BoolJsonExtension.fromJson(jsonSerialization['preview']),
      done: _isc.BoolJsonExtension.fromJson(jsonSerialization['done']),
      closed: _isc.BoolJsonExtension.fromJson(jsonSerialization['closed']),
      canHint: _isc.BoolJsonExtension.fromJson(jsonSerialization['canHint']),
      index: jsonSerialization['index'] as int,
      total: jsonSerialization['total'] as int,
    );
  }

  String key;

  String game;

  int level;

  int revision;

  String? prompt;

  String? media;

  List<String> choices;

  List<int> used;

  List<int> shown;

  String? hint;

  int covered;

  bool paused;

  bool preview;

  bool done;

  bool closed;

  bool canHint;

  int index;

  int total;

  /// Returns a shallow copy of this [PlayView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlayView copyWith({
    String? key,
    String? game,
    int? level,
    int? revision,
    String? prompt,
    String? media,
    List<String>? choices,
    List<int>? used,
    List<int>? shown,
    String? hint,
    int? covered,
    bool? paused,
    bool? preview,
    bool? done,
    bool? closed,
    bool? canHint,
    int? index,
    int? total,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlayView',
      'key': key,
      'game': game,
      'level': level,
      'revision': revision,
      if (prompt != null) 'prompt': prompt,
      if (media != null) 'media': media,
      'choices': choices.toJson(),
      'used': used.toJson(),
      'shown': shown.toJson(),
      if (hint != null) 'hint': hint,
      'covered': covered,
      'paused': paused,
      'preview': preview,
      'done': done,
      'closed': closed,
      'canHint': canHint,
      'index': index,
      'total': total,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlayView',
      'key': key,
      'game': game,
      'level': level,
      'revision': revision,
      if (prompt != null) 'prompt': prompt,
      if (media != null) 'media': media,
      'choices': choices.toJson(),
      'used': used.toJson(),
      'shown': shown.toJson(),
      if (hint != null) 'hint': hint,
      'covered': covered,
      'paused': paused,
      'preview': preview,
      'done': done,
      'closed': closed,
      'canHint': canHint,
      'index': index,
      'total': total,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlayViewImpl extends PlayView {
  _PlayViewImpl({
    required String key,
    required String game,
    required int level,
    required int revision,
    String? prompt,
    String? media,
    required List<String> choices,
    required List<int> used,
    required List<int> shown,
    String? hint,
    required int covered,
    required bool paused,
    required bool preview,
    required bool done,
    required bool closed,
    required bool canHint,
    required int index,
    required int total,
  }) : super._(
         key: key,
         game: game,
         level: level,
         revision: revision,
         prompt: prompt,
         media: media,
         choices: choices,
         used: used,
         shown: shown,
         hint: hint,
         covered: covered,
         paused: paused,
         preview: preview,
         done: done,
         closed: closed,
         canHint: canHint,
         index: index,
         total: total,
       );

  /// Returns a shallow copy of this [PlayView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlayView copyWith({
    String? key,
    String? game,
    int? level,
    int? revision,
    Object? prompt = _Undefined,
    Object? media = _Undefined,
    List<String>? choices,
    List<int>? used,
    List<int>? shown,
    Object? hint = _Undefined,
    int? covered,
    bool? paused,
    bool? preview,
    bool? done,
    bool? closed,
    bool? canHint,
    int? index,
    int? total,
  }) {
    return PlayView(
      key: key ?? this.key,
      game: game ?? this.game,
      level: level ?? this.level,
      revision: revision ?? this.revision,
      prompt: prompt is String? ? prompt : this.prompt,
      media: media is String? ? media : this.media,
      choices: choices ?? this.choices.map((e0) => e0).toList(),
      used: used ?? this.used.map((e0) => e0).toList(),
      shown: shown ?? this.shown.map((e0) => e0).toList(),
      hint: hint is String? ? hint : this.hint,
      covered: covered ?? this.covered,
      paused: paused ?? this.paused,
      preview: preview ?? this.preview,
      done: done ?? this.done,
      closed: closed ?? this.closed,
      canHint: canHint ?? this.canHint,
      index: index ?? this.index,
      total: total ?? this.total,
    );
  }
}
