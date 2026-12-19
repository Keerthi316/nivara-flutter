import 'dart:convert';
import 'dart:math';
import 'review.dart';

enum Game { pairs, timeline, family, scene, recall }

class Fact {
  final String patient, name, detail;
  final Kind kind;
  final String? photo, date, relationship, location, clip, nextWords;
  final List<String> items, aliases;
  final bool approved, included;
  const Fact(
    this.patient,
    this.kind,
    this.name, {
    this.detail = '',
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
    'Tired' => [Game.scene, Game.pairs],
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

// Artwork only. These labels never create facts or suggest belongings.
String? illustration(String name) {
  const art = {
    'flowerpot|flower pot|plant|potted plant': '🪴',
    'watering can': '💦',
    'seeds|seedling|sprout': '🌱',
    'flowers|flower': '🌷',
    'water|watering': '💧',
    'spade|shovel': '🪏',
    'gloves': '🧤',
    'coffee|coffee cup|tea|cup|teacup|mug': '☕',
    'teapot': '🫖',
    'tea leaves': '🍃',
    'sari|saree|sarees': '🥻',
    'scarf': '🧣',
    'shirt': '👕',
    'shoes': '👟',
    'spoon|ladle': '🥄',
    'fork|utensils|cooking utensils': '🍴',
    'bowl': '🥣',
    'pan|frying pan': '🍳',
    'pot|cooking pot': '🍲',
    'knife': '🔪',
    'plate': '🍽️',
    'key|keys': '🔑',
    'watch': '⌚',
    'phone|mobile': '📱',
    'glasses|spectacles': '👓',
    'bag|handbag': '👜',
    'pen': '🖊️',
    'paper': '📄',
    'envelope': '✉️',
    'book|books': '📚',
    'toothbrush': '🪥',
    'soap': '🧼',
    'cricket ball|bat': '🏏',
    'guitar': '🎸',
    'drum': '🥁',
    'piano': '🎹',
    'ball': '⚽',
    'paintbrush': '🖌️',
    'yarn|wool': '🧶',
  };
  for (final entry in art.entries) {
    if (entry.key.split('|').contains(name)) return entry.value;
  }
  return null;
}

class _Question {
  final String prompt;
  final List<String> choices, _key;
  final String? media;
  String? clue;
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
        final count = [3, 4, 6][level - 1];
        final cards = <String, String>{};
        void add(String name, [String? photo]) {
          final key = normalized(name);
          if (key.isEmpty || people.any((p) => normalized(p.name) == key)) {
            return;
          }
          final icon = illustration(key);
          if (photo == null && icon == null) return;
          cards.putIfAbsent(
            key,
            () => jsonEncode({'name': name, 'photo': photo, 'icon': icon}),
          );
        }
        for (final f in _facts.where((f) => f.kind == Kind.object)) {
          add(f.name, photos.contains(f) ? f.photo : null);
        }
        for (final f in _facts.where(
          (f) => f.kind == Kind.interest || f.kind == Kind.routine,
        )) {
          for (final item in f.items) {
            add(item);
          }
        }
        if (cards.length < count) {
          throw StateError(
            'Add $count different approved objects with photos or supported illustrations.',
          );
        }
        final ids = (cards.values.toList()..shuffle()).take(count);
        return [
          _Question(
            'Turn over two cards to find the same object.',
            [...ids, ...ids]..shuffle(),
            [],
          ),
        ];
      case Game.timeline:
        final n = [2, 3, 5][level - 1];
        final events = unique(
          photos.where(
            (f) => f.kind == Kind.event && exactDate(f.date) != null,
          ),
          (f) => f.date!,
        ).take(n).toList()..sort((a, b) => a.date!.compareTo(b.date!));
        if (events.length < n) {
          throw StateError('Add $n event photos with different full dates.');
        }
        final ids = [
          for (final f in events)
            jsonEncode({
              'date': f.date,
              'name': f.name,
              'detail': f.detail,
              'photo': f.photo,
            }),
        ];
        final shuffled = ids.toList()..shuffle();
        if (shuffled.join() == ids.join()) shuffled.add(shuffled.removeAt(0));
        return [
          _Question('Choose events from earliest to latest.', shuffled, ids)
            ..clue = 'Start with ${events.first.date}.',
        ];
      case Game.family:
        final n = [2, 3, 5][level - 1];
        final pool = people.where((f) => present(f.relationship)).toList();
        if (pool.length < n) {
          throw StateError(
            'Add $n portraits with distinct names and verified relationships.',
          );
        }
        final selected = pool.take(n);
        final relations = selected
            .map((x) => normalized(x.relationship!))
            .toSet();
        return [
          for (final (i, f) in selected.indexed)
            if (level == 3 && i.isOdd && relations.length > 1)
              _Question(
                'How is ${f.name} related to you?',
                relations.toList()..shuffle(),
                [normalized(f.relationship!)],
                f.photo,
              )
            else
              _Question(
                'Who is this?',
                selected.map((x) => x.name).toList()..shuffle(),
                [f.name],
                f.photo,
              )..clue = 'This is your ${f.relationship}. Take your time.',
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
                  .followedBy(
                    _facts
                        .where((f) => f.kind == Kind.object)
                        .map((f) => f.name),
                  )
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
        if (questions.isEmpty) {
          throw StateError(
            'Add an activity with $need items and $extra other approved items.',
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
                      (f.kind == Kind.event &&
                          present(f.clip) &&
                          present(f.nextWords)) ||
                      ((f.kind == Kind.routine || f.kind == Kind.interest) &&
                          f.items.any(present)),
                )
                .toList(),
          4 => [
            ...named,
            ..._facts.where(
              (f) =>
                  f.kind == Kind.place &&
                  !present(f.photo) &&
                  present(f.detail),
            ),
          ],
          _ => named,
        };
        if (pool.isEmpty) {
          throw StateError(
            'Add a verified ${switch (level) {
              2 => "object and location",
              3 => "object location, event place or relationship",
              5 => "routine or hobby with items",
              _ => "named photo",
            }}.',
          );
        }
        final questions = [
          for (final f in pool)
            if (level == 5 && f.kind != Kind.event)
              _Question(
                'What do you use for ${f.name}?',
                [],
                f.items.where(present).toList(),
              )
            else if (level == 4 && !present(f.photo))
              _Question('Which place do you remember? ${f.detail}', [], [
                f.name,
              ])
            else if (level == 5)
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
                level == 4
                    ? 'What name do you remember?'
                    : 'What is the name in this picture?',
                [],
                [f.name, ...f.aliases.where(present)],
                f.photo,
              ),
        ];
        for (final q in questions) {
          final other = <String>{};
          final valid = q._key.map(normalized).toSet();
          for (final value in [
            ...questions.expand((x) => x._key),
            ..._facts.map((f) => f.name),
          ]) {
            if (present(value) && !valid.contains(normalized(value))) {
              other.add(value);
            }
          }
          q.choices.addAll(
            [q._key.first, ...(other.toList()..shuffle()).take(3)]..shuffle(),
          );
        }
        return questions;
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
  bool _paused = false, _closed = false, _preview = false;
  int _misses = 0;
  final _used = <int>{}, _shown = <int>{};
  final _requests = <String, String>{};
  _Question get _q => _deck[min(_index, _deck.length - 1)];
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
      'mode': 'Approved memories',
      'revision': _rev,
      'paused': _paused,
      'closed': _closed,
      'done': _done,
      'index': _index,
      'total': _deck.length,
      if ((!_done || pairs) && !_closed && !_paused) ...{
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
        if (pairs && _misses >= 2)
          'hint': 'Take your time. Try Hint for a little peek.',
        if (_usedHints > 0 && !pairs)
          'hint':
              _q.clue ??
              'Try a word starting with ${String.fromCharCode(_q._key.first.runes.first)}.',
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
    } else if (move == 'flip' &&
        game == Game.pairs &&
        !_preview &&
        _shown.length < 2 &&
        picks.length == 1 &&
        picks.single >= 0 &&
        picks.single < _q.choices.length &&
        !_used.contains(picks.single) &&
        !_shown.contains(picks.single)) {
      _shown.add(picks.single);
      if (_shown.length == 2) {
        _attempts++;
        if (_q.choices[_shown.first] == _q.choices[_shown.last]) {
          _used.addAll(_shown);
          _shown.clear();
          _correct++;
          _misses = 0;
          if (_used.length == _q.choices.length) _index++;
        } else {
          _misses++;
        }
      }
    } else if (move == 'hint' &&
        _usedHints < 3 &&
        !_preview &&
        _shown.length < 2) {
      _usedHints++;
      _hints++;
      if (game == Game.pairs) {
        _shown.clear();
        _preview = true;
      }
    } else if (move == 'skip' && game != Game.pairs) {
      _attempts++;
      _advance();
    } else if (move == 'hide' && _shown.length == 2) {
      _shown.clear();
    } else if (move == 'answer') {
      final q = _q;
      final recall = game == Game.recall;
      if (game == Game.pairs ||
          (recall
              ? !(picks.length == 1 && text.isEmpty ||
                    picks.isEmpty && text.trim().isNotEmpty)
              : picks.length != q._key.length) ||
          picks.toSet().length != picks.length ||
          picks.any((i) => i < 0 || i >= q.choices.length)) {
        throw StateError('Invalid selection');
      }
      final values = picks.map((i) => q.choices[i]).toList();
      final ok = switch (game) {
        Game.pairs => false,
        Game.scene => values.every(q._key.contains),
        Game.recall =>
          q._key
              .map(normalized)
              .contains(normalized(values.isEmpty ? text : values.single)),
        _ => values.indexed.every((x) => x.$2 == q._key[x.$1]),
      };
      _attempts++;

      if (ok) {
        _correct++;
        _advance();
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
