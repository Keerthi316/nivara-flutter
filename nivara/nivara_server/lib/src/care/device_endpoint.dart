import 'dart:typed_data';
import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../ai/games.dart' as g;
import '../ai/review.dart';
import 'access.dart';
import 'demo.dart';

final _tries = <DateTime>[];
final _rounds =
    <String, ({int deviceId, g.Session session, DateTime expires})>{};

class DeviceEndpoint extends Endpoint {
  Future<ByteData> tune(Session s, String token, int id) async {
    final d = await device(s, token);
    final p = await CareProfile.db.findById(s, d.patientId);
    final e = await entry(s, d.patientId, id);
    if (p?.synthetic != true ||
        !e.included ||
        e.kind != 'event' ||
        e.name != 'Sankranti') {
      fail();
    }
    return sampleTune();
  }

  Future<String> pair(Session s, String code) async {
    _tries.removeWhere(
      (t) => t.isBefore(now().subtract(const Duration(minutes: 1))),
    );
    if (_tries.length >= 30) fail('rateLimited');
    _tries.add(now());
    return s.db.transaction((tx) async {
      final d = await CareDevice.db.findFirstRow(
        s,
        where: (t) => t.digest.equals(hash(code)),
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (d == null || d.paired || d.revoked || !d.expires.isAfter(now())) {
        fail('invalidCode');
      }
      final token = randomKey();
      await CareDevice.db.updateRow(
        s,
        d
          ..paired = true
          ..digest = hash(token)
          ..lastSeen = now()
          ..expires = now().add(const Duration(days: 30)),
        transaction: tx,
      );
      return token;
    });
  }

  Future<CareProfile> profile(Session s, String token) async {
    return s.db.transaction((tx) async {
      final d = await device(s, token, tx: tx);
      await CareDevice.db.updateRow(s, d..lastSeen = now(), transaction: tx);
      return (await CareProfile.db.findById(s, d.patientId, transaction: tx))!;
    });
  }

  Future<void> help(Session s, String token) async {
    final d = await device(s, token);
    await CareNotice.db.insertRow(
      s,
      CareNotice(
        patientId: d.patientId,
        kind: 'help',
        title: 'Help requested',
        at: now(),
        status: 'open',
      ),
    );
  }

  Future<List<CareNotice>> reminders(Session s, String token) async {
    final d = await device(s, token);
    return CareNotice.db.find(
      s,
      where: (t) =>
          t.patientId.equals(d.patientId) &
          t.kind.equals('reminder') &
          t.status.equals('pending') &
          (t.at <= now()),
    );
  }

  Future<void> respond(Session s, String token, int id, bool done) async {
    await s.db.transaction((tx) async {
      final d = await device(s, token, tx: tx);
      final n = await CareNotice.db.findById(
        s,
        id,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (n == null ||
          n.patientId != d.patientId ||
          n.kind != 'reminder' ||
          n.at.isAfter(now())) {
        fail();
      }
      if (n.status != 'pending') fail('stale');
      await CareNotice.db.updateRow(
        s,
        n..status = done ? 'done' : 'skipped',
        transaction: tx,
      );
    });
  }

  Future<ByteData> photo(Session s, String token, int id) async {
    final d = await device(s, token);
    if (!(await entry(s, d.patientId, id)).included) fail();
    return (await CarePhoto.db.findFirstRow(
          s,
          where: (t) => t.entryId.equals(id),
        ))?.jpeg ??
        fail('missing');
  }

  Future<List<Difficulty>> library(Session s, String token) async {
    final a = await _album(s, (await device(s, token)).patientId);
    return _levels(a);
  }

  Future<Difficulty?> recommend(
    Session s,
    String token,
    String mood,
    bool simple,
    String? favourite,
  ) async {
    final id = (await device(s, token)).patientId;
    final levels = _levels(await _album(s, id));
    final scores = await CareScore.db.find(
      s,
      where: (t) => t.patientId.equals(id) & t.completed.equals(true),
      orderBy: (t) => t.at,
    );
    final pick = g.recommend(
      {
        for (final game in g.Game.values)
          game: [
            for (final l in levels)
              if (l.game == game.name && l.reason == null) l.level,
          ],
      },
      [
        for (final r in scores.reversed)
          if (g.Game.values.any((game) => game.name == r.game))
            (
              game: g.Game.values.byName(r.game),
              level: r.level,
              accuracy: r.accuracy,
              hints: r.hints,
              completed: true,
            ),
      ],
      mood,
      simple: simple,
      favourite: g.Game.values.where((x) => x.name == favourite).firstOrNull,
    );
    return pick == null
        ? null
        : Difficulty(game: pick.game.name, level: pick.level);
  }

  Future<PlayView> start(
    Session s,
    String token,
    String game,
    int level,
    String language,
  ) async {
    final d = await device(s, token);
    final a = await _album(s, d.patientId);
    final key = randomKey();
    _rounds.removeWhere((_, r) => r.expires.isBefore(now()));
    final g.Session round;
    try {
      round = a.start(g.Game.values.byName(game), level, language);
    } catch (_) {
      fail('unavailable');
    }
    _rounds[key] = (
      session: round,
      deviceId: d.id!,
      expires: now().add(const Duration(hours: 12)),
    );
    return _view(key, round, a);
  }

  Future<PlayView> action(
    Session s,
    String token,
    String key,
    int revision,
    String request,
    String move,
    List<int> picks,
    String text,
  ) async {
    return s.db.transaction((tx) async {
      final d = await device(s, token, tx: tx);
      final r = _rounds[key];
      if (r == null || r.deviceId != d.id || r.expires.isBefore(now())) {
        fail('expired');
      }
      final round = r.session;
      final p = await CareProfile.db.findById(
        s,
        d.patientId,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      final a = g.Album('${d.patientId}', p!.version, []);
      if (round.version != a.version) fail('albumChanged');
      if (move != 'refresh') {
        try {
          round.action(a, revision, request, move, picks: picks, text: text);
        } on StateError {
          fail('stale');
        }
      }
      final view = _view(key, round, a);
      if (view.closed &&
          await CareScore.db.findFirstRow(
                s,
                where: (t) => t.roundKey.equals(key),
                transaction: tx,
              ) ==
              null) {
        final result = round.result;
        await CareScore.db.insertRow(
          s,
          CareScore(
            patientId: d.patientId,
            roundKey: key,
            game: round.game.name,
            level: round.level,
            language: round.language,
            completed: result.completed,
            accuracy: result.accuracy,
            hints: result.hints,
            attempts: round.attempts,
            durationMs: round.duration.inMilliseconds,
            at: now(),
          ),
          transaction: tx,
        );
      }
      return view;
    });
  }
}

List<Difficulty> _levels(g.Album a) => [
  for (final game in g.Game.values)
    for (int i = 1; i <= (game == g.Game.recall ? 5 : 3); i++)
      Difficulty(game: game.name, level: i, reason: a.unavailable(game, i)),
];
Future<g.Album> _album(Session s, int id) async {
  final p = await CareProfile.db.findById(s, id) ?? fail();
  final rows = await entries(s, id);
  final photos = rows.isEmpty
      ? <CarePhoto>[]
      : await CarePhoto.db.find(
          s,
          where: (t) => t.entryId.inSet(rows.map((e) => e.id!).toSet()),
        );
  final fingerprints = {
    for (final photo in photos)
      photo.entryId: sha256
          .convert(Uint8List.sublistView(photo.jpeg))
          .toString(),
  };
  final portraits = {
    for (final e in rows.where((e) => e.kind == 'person')) fingerprints[e.id],
  };
  final facts = <g.Fact>[];
  for (final e in rows.where((e) => e.included)) {
    final tune = p.synthetic && e.kind == 'event' && e.name == 'Sankranti';
    final photo = fingerprints[e.id];
    final portraitCopy = e.kind == 'object' && portraits.contains(photo);
    facts.add(
      g.Fact(
        '$id',
        Kind.values.byName(e.kind),
        e.name,
        detail: e.detail,
        approved: e.approvedBy.trim().isNotEmpty,
        included: true,
        photo: photo == null || portraitCopy ? null : '${e.id}',
        relationship: e.relationship,
        date: e.date,
        clip: tune ? 'tune:${e.id}' : null,
        nextWords: tune ? 'How I wonder what you are' : null,
        location: e.location,
        items: e.items,
        aliases: [if (e.familiarName != null) e.familiarName!],
      ),
    );
  }
  if ((await CareProfile.db.findById(s, id))?.version != p.version) {
    fail('albumChanged');
  }
  return g.Album('$id', p.version, facts);
}

PlayView _view(String key, g.Session r, g.Album a) {
  final v = r.view(a);
  return PlayView(
    index: v["index"] as int,
    total: v["total"] as int,
    key: key,
    game: r.game.name,
    level: r.level,
    revision: v['revision'] as int,
    prompt: v['prompt'] as String?,
    media: v['media'] as String?,
    choices: (v['choices'] as List?)?.cast<String>() ?? [],
    used: (v['used'] as List?)?.cast<int>() ?? [],
    shown: (v['shown'] as List?)?.cast<int>() ?? [],
    hint: v['hint'] as String?,
    covered: v['covered'] as int? ?? 0,
    paused: v['paused'] == true,
    preview: v['preview'] == true,
    done: v['done'] == true,
    closed: v['closed'] == true,
    canHint: v['canHint'] == true,
  );
}
