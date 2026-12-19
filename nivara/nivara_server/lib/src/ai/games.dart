import 'dart:math';
import 'review.dart';

enum Game { pairs, timeline, reveal, family, scene, recall }

class Fact {
  final String patient, name;
  final Kind kind;
  final String? photo, date, relationship, location, clip, nextWords;
  final List<String> items, aliases;
  final bool approved, included;
  const Fact(
    this.patient,
    this.kind,
    this.name, {
    this.approved = false,
    this.included = false,
    this.photo,
    this.date,
    this.relationship,
    this.location,
    this.clip,
    this.nextWords,
    this.items = const [],
    this.aliases = const [],
  });
}

typedef Result = ({
  Game game,
  int level,
  double accuracy,
  int hints,
  bool completed,
});
typedef Pick = ({Game game, int level});
Pick? recommend(
  Map<Game, List<int>> ready,
  List<Result> newest,
  String mood, {
  Game? favourite,
  bool simple = false,
}) {
  final order = switch (mood) {
    'Tired' => [Game.reveal, Game.scene],
    'Happy' => [?favourite, Game.pairs],
    'Calm' => [Game.timeline],
    _ => [?favourite],
  };
  for (final g in [...order, ...Game.values]) {
    final levels = ready[g];
    if (levels == null || levels.isEmpty) continue;
    final h = newest.where((x) => x.completed && x.game == g).take(5);
    var target = 1;
    if (!simple && mood != 'Tired' && h.isNotEmpty) {
      final mean = h.fold<double>(0, (s, x) => s + x.accuracy) / h.length;
      target =
          h.first.level +
          (mean < .5 || h.fold<int>(0, (s, x) => s + x.hints) >= 2 * h.length
              ? -1
              : mean >= .8
              ? 1
              : 0);
    }
    return (
      game: g,
      level: levels.reduce((a, b) {
        final d = (a - target).abs() - (b - target).abs();
        return d == 0
            ? min(a, b)
            : d < 0
            ? a
            : b;
      }),
    );
  }
  return null;
}

bool present(String? x) => x != null && x.trim().isNotEmpty;
List<T> unique<T>(Iterable<T> values, String Function(T) key) {
  final list = values.toList();
  return list
      .where(
        (x) =>
            list
                .where((y) => normalized(key(x)) == normalized(key(y)))
                .length ==
            1,
      )
      .toList();
}

class _Question {
  final String prompt;
  final List<String> choices, _key;
  final String? media;
  _Question(this.prompt, this.choices, this._key, [this.media]);
}

class Album {
  final String patient;
  final int version;
  final List<Fact> _facts;
  Album(this.patient, this.version, Iterable<Fact> facts)
    : _facts = facts
          .where(
            (f) =>
                f.patient == patient &&
                f.approved &&
                f.included &&
                present(f.name),
          )
          .toList();
  String? unavailable(Game game, int level) {
    try {
      _build(game, level);
      return null;
    } on StateError catch (e) {
      return e.message;
    }
  }

  Session start(Game game, int level, String language) =>
      Session._(patient, version, game, level, language, _build(game, level));
  List<_Question> _build(Game game, int level) {
    if (level < 1 || level > (game == Game.recall ? 5 : 3)) {
      throw StateError('Unknown level');
    }
    final photos = unique(
      _facts.where((f) => present(f.photo)),
      (f) => f.photo!,
    )..shuffle();
    final named = unique(photos, (f) => f.name);
    final people = named.where((f) => f.kind == Kind.person).toList();
    final objects = unique(
      _facts.where((f) => f.kind == Kind.object && present(f.location)),
      (f) => f.name,
    );
    switch (game) {
      case Game.pairs:
        final ids = photos.take(level * 2).map((f) => f.photo!).toList();
        if (ids.length < level * 2) {
          throw StateError('Add ${level * 2} distinct photos.');
        }
        return [
          _Question('Find matching pictures', [...ids, ...ids]..shuffle(), []),
        ];
      case Game.timeline:
        final events =
            unique(
                photos.where(
                  (f) => f.kind == Kind.event && exactDate(f.date) != null,
                ),
                (f) => f.date!,
              ).take(level == 3 ? 5 : level + 1).toList()
              ..sort((a, b) => a.date!.compareTo(b.date!));
        if (events.length < level + 1) {
          throw StateError(
            'Add ${level + 1} event photos with distinct full dates.',
          );
        }
        final ids = events.map((f) => f.photo!).toList();
        return [
          _Question('Choose earliest first', ids.toList()..shuffle(), ids),
        ];
      case Game.family:
      case Game.reveal:
        final family = game == Game.family;
        final pool = family ? people : named;
        if (family && level == 3) {
          pool.removeWhere((f) => !present(f.relationship));
        }
        final n = family ? [2, 3, 5][level - 1] : 2;
        if (pool.length < n) {
          throw StateError(
            'Add $n distinct named ${family ? "portraits" : "photos"}.',
          );
        }
        if (family && level == 3) {
          if (pool.map((f) => normalized(f.relationship!)).toSet().length < 2) {
            throw StateError('Include two relationships.');
          }
          final i = pool.indexWhere(
            (f) =>
                normalized(f.relationship!) !=
                normalized(pool.first.relationship!),
          );
          final second = pool.removeAt(i);
          pool.insert(1, second);
        }
        final selected = pool.take(family ? level * 2 : 4).toList();
        return [
          for (final (i, f) in selected.indexed)
            if (family && level == 3 && i.isOdd)
              _Question(
                'How are you related?',
                selected
                    .map((x) => normalized(x.relationship!))
                    .toSet()
                    .toList()
                  ..shuffle(),
                [normalized(f.relationship!)],
                f.photo,
              )
            else
              _Question(
                family ? 'Who is this?' : 'What is shown?',
                selected.map((x) => x.name).toList()..shuffle(),
                [f.name],
                f.photo,
              ),
        ];
      case Game.scene:
        final need = level == 1 ? 2 : 3, extra = level == 3 ? 5 : 2;
        final scenes = unique(
          _facts.where(
            (f) => f.kind == Kind.interest || f.kind == Kind.routine,
          ),
          (f) => f.name,
        )..shuffle();
        final questions = <_Question>[];
        for (final scene in scenes) {
          final items = scene.items.where(present).map(normalized).toSet();
          final others =
              scenes
                  .expand((f) => f.items)
                  .where(present)
                  .map(normalized)
                  .toSet()
                  .difference(items)
                  .toList()
                ..shuffle();
          if (items.length < need || others.length < extra) continue;
          final key = (items.toList()..shuffle()).take(need).toList();
          questions.add(
            _Question(
              'Choose $need for ${scene.name}',
              [...key, ...others.take(extra)]..shuffle(),
              key,
            ),
          );
        }
        if (questions.length < 3) {
          throw StateError(
            'Add three activities with distinct verified items.',
          );
        }
        return questions.take(3).toList();
      case Game.recall:
        final pool = switch (level) {
          2 => objects,
          3 => [
            ...objects,
            ...people.where((f) => present(f.relationship)),
            ...unique(
              _facts.where(
                (f) =>
                    f.kind == Kind.event &&
                    present(f.location) &&
                    !normalized(f.name).contains(normalized(f.location!)),
              ),
              (f) => f.name,
            ),
          ],
          5 =>
            _facts
                .where(
                  (f) =>
                      f.kind == Kind.event &&
                      present(f.clip) &&
                      present(f.nextWords),
                )
                .toList(),
          _ => named,
        };
        if (pool.isEmpty) {
          throw StateError(
            'Add a verified ${switch (level) {
              2 => "object and location",
              3 => "object location, event place or relationship",
              5 => "clip and next words",
              _ => "named photo",
            }}.',
          );
        }
        return [
          for (final f in pool)
            if (level == 5)
              _Question('What words come next?', [], [f.nextWords!], f.clip)
            else if (level == 3 && f.kind == Kind.event)
              _Question('Where did this happen? “${f.name}”', [], [f.location!])
            else if (level == 2 || level == 3)
              f.kind == Kind.object
                  ? _Question(
                      level == 2
                          ? '${f.name} belongs in …'
                          : 'Where is ${f.name}?',
                      [],
                      [f.location!],
                    )
                  : _Question('How are you related?', [], [
                      f.relationship!,
                    ], f.photo)
            else
              _Question(
                level == 4 ? 'Remember and say the name' : 'Name this picture',
                [],
                [f.name, ...f.aliases.where(present)],
                f.photo,
              ),
        ];
    }
  }
}

class Session {
  final String patient, language;
  final Game game;
  final int level, version;
  final List<_Question> _deck;
  final _clock = Stopwatch()..start();
  Session._(
    this.patient,
    this.version,
    this.game,
    this.level,
    this.language,
    this._deck,
  );
  int _rev = 0,
      _index = 0,
      _attempts = 0,
      _correct = 0,
      _hints = 0,
      _usedHints = 0;
  bool _paused = false, _closed = false, _preview = true;
  final _used = <int>{}, _shown = <int>{};
  final _requests = <String, String>{};
  _Question get _q => _deck[_index];
  bool get _done => _index == _deck.length;
  void _check(Album a) {
    if (a.patient != patient || a.version != version) {
      throw StateError('Album changed');
    }
  }

  Map<String, Object?> view(Album current) {
    _check(current);
    final pairs = game == Game.pairs;
    return {
      'mode': 'Deterministic fallback',
      'revision': _rev,
      'paused': _paused,
      'closed': _closed,
      'done': _done,
      'index': _index,
      'total': _deck.length,
      if (!_done && !_closed && !_paused) ...{
        'prompt': _q.prompt,
        'media': _q.media,
        'preview': pairs && _preview,
        'used': _used.toList(),
        'shown': _shown.toList(),
        'canHint': _usedHints < 3,
        'choices': [
          for (final (i, x) in _q.choices.indexed)
            pairs && !_preview && !_shown.contains(i) && !_used.contains(i)
                ? ''
                : x,
        ],
        'covered': game == Game.reveal
            ? max(0, [3, 5, 8][level - 1] - 3 * _usedHints)
            : 0,
        if (_usedHints > 0 && !pairs)
          'hint':
              'Starts with ${String.fromCharCode(_q._key.first.runes.first)}',
      },
    };
  }

  void action(
    Album current,
    int revision,
    String request,
    String move, {
    List<int> picks = const [],
    String text = '',
  }) {
    _check(current);
    final signature = '$revision/$move/$picks/$text';
    if (_requests[request] == signature) return;
    if (_closed ||
        request.isEmpty ||
        _requests.containsKey(request) ||
        revision != _rev) {
      throw StateError('Invalid revision');
    }
    if (move == 'abandon' && !_done || move == 'finish' && _done) {
      _closed = true;
      _clock.stop();
    } else if (_done) {
      throw StateError('Finish this game');
    } else if (move == 'resume' && _paused) {
      _paused = false;
      _clock.start();
    } else if (_paused) {
      throw StateError('Paused');
    } else if (move == 'pause') {
      _paused = true;
      _clock.stop();
    } else if (move == 'begin' && game == Game.pairs && _preview) {
      _preview = false;
    } else if (move == 'hint' && _usedHints < 3) {
      _usedHints++;
      _hints++;
      if (game == Game.pairs) _preview = true;
    } else if (move == 'skip' && game != Game.pairs) {
      _attempts++;
      _advance();
    } else if (move == 'hide' && _shown.isNotEmpty) {
      _shown.clear();
    } else if (move == 'answer') {
      final q = _q;
      final pairs = game == Game.pairs;
      if (_shown.isNotEmpty ||
          pairs && _preview ||
          picks.length !=
              (pairs
                  ? 2
                  : game == Game.recall
                  ? 0
                  : q._key.length) ||
          picks.toSet().length != picks.length ||
          picks.any(
            (i) => i < 0 || i >= q.choices.length || _used.contains(i),
          ) ||
          game == Game.recall && text.trim().isEmpty) {
        throw StateError('Invalid selection');
      }
      final values = picks.map((i) => q.choices[i]).toList();
      final ok = switch (game) {
        Game.pairs => values.first == values.last,
        Game.scene => values.every(q._key.contains),
        Game.recall => q._key.map(normalized).contains(normalized(text)),
        _ => values.indexed.every((x) => x.$2 == q._key[x.$1]),
      };
      _attempts++;
      if (!ok && pairs) _shown.addAll(picks);
      if (ok) {
        _correct++;
        if (pairs) _used.addAll(picks);
        if (!pairs || _used.length == q.choices.length) _advance();
      }
    } else {
      throw StateError('Invalid action');
    }
    _requests[request] = signature;
    _rev++;
  }

  void _advance() {
    _index++;
    _usedHints = 0;
    _used.clear();
  }

  Result get result {
    if (!_closed) throw StateError('Still playing');
    return (
      game: game,
      level: level,
      accuracy: _attempts == 0 ? 0.0 : _correct / _attempts,
      hints: _hints,
      completed: _done,
    );
  }

  int get attempts => _attempts;
  Duration get duration => _clock.elapsed;
}
