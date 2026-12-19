import 'dart:typed_data';
import 'dart:io';
import 'package:serverpod/serverpod.dart';
import 'package:image/image.dart' as img;
import '../generated/protocol.dart';
import '../ai/review.dart';
import '../ai/story.dart';
import '../ai/games.dart' as games;
import 'access.dart';
import 'demo.dart';

final _drafts = <String, ({String owner, DateTime until, StoryReview draft})>{};

/// Used only by the Serverpod test harness. A test must never contact a provider.
Extractor? testExtractor;

class CareEndpoint extends Endpoint {
  Future<List<CareProfile>> ownedProfiles(Session s) async {
    final grants = await CareGrant.db.find(
      s,
      where: (t) => t.actor.equals(actor(s)) & t.role.equals('OWNER'),
    );
    if (grants.isEmpty) return [];
    return CareProfile.db.find(
      s,
      where: (t) => t.id.inSet(grants.map((g) => g.patientId).toSet()),
    );
  }

  Future<String> inviteCaregiver(Session s, int id) async {
    await access(s, id, minimum: 2);
    final code = randomKey(12);
    // Distinct namespace prevents redemption through the patient device API.
    await CareDevice.db.insertRow(
      s,
      CareDevice(
        patientId: id,
        digest: 'invite:${hash(code)}',
        expires: now().add(const Duration(minutes: 10)),
        paired: false,
        revoked: false,
      ),
    );
    return code;
  }

  Future<CareProfile> joinPatient(Session s, String code) async {
    final user = actor(s);
    final digest = 'invite:${hash(code.trim())}';
    return s.db.transaction((tx) async {
      final invite = await CareDevice.db.findFirstRow(
        s,
        where: (t) => t.digest.equals(digest),
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (invite == null ||
          invite.revoked ||
          invite.paired ||
          !invite.expires.isAfter(now())) {
        fail('invalidCode');
      }
      final p =
          await CareProfile.db.findById(
            s,
            invite.patientId,
            transaction: tx,
            lockMode: LockMode.forUpdate,
          ) ??
          fail();
      final existing = await CareGrant.db.findFirstRow(
        s,
        where: (t) => t.patientId.equals(p.id!) & t.actor.equals(user),
        transaction: tx,
      );
      if (existing != null) {
        // The patient cannot consume an invitation intended for someone else.
        if (existing.role == 'OWNER') fail('ownInvitation');
        await CareDevice.db.deleteRow(s, invite, transaction: tx);
        return p;
      }
      await CareGrant.db.insertRow(
        s,
        CareGrant(patientId: p.id!, actor: user, role: 'EDITOR'),
        transaction: tx,
      );
      await CareDevice.db.deleteRow(s, invite, transaction: tx);
      return p;
    });
  }

  Future<CareProfile> seedDemo(Session s) => seedFamily(s);
  @override
  bool get requireLogin => true;
  Future<String> identity(Session s) async => actor(s);
  Future<List<CareProfile>> patients(Session s) async {
    final grants = await CareGrant.db.find(
      s,
      where: (t) => t.actor.equals(actor(s)),
    );
    if (grants.isEmpty) return [];
    return CareProfile.db.find(
      s,
      where: (t) => t.id.inSet(grants.map((g) => g.patientId).toSet()),
    );
  }

  Future<CareProfile> saveProfile(
    Session s,
    int? id,
    String name,
    String preferred,
    String language,
    String timezone,
  ) async {
    if (name.trim().isEmpty ||
        preferred.trim().isEmpty ||
        language.isEmpty ||
        timezone.isEmpty ||
        name.length > 120) {
      fail('validation');
    }
    return s.db.transaction((tx) async {
      if (id != null) {
        final p = await access(s, id, tx: tx, minimum: 1);
        return CareProfile.db.updateRow(
          s,
          p
            ..fullName = name
            ..preferredName = preferred
            ..language = language
            ..timezone = timezone,
          transaction: tx,
        );
      }
      final p = await CareProfile.db.insertRow(
        s,
        CareProfile(
          fullName: name,
          preferredName: preferred,
          language: language,
          timezone: timezone,
          version: 0,
          synthetic: false,
        ),
        transaction: tx,
      );
      await CareGrant.db.insertRow(
        s,
        CareGrant(patientId: p.id!, actor: actor(s), role: 'OWNER'),
        transaction: tx,
      );
      return p;
    });
  }

  Future<List<CareGrant>> team(Session s, int id) async {
    await access(s, id);
    return CareGrant.db.find(s, where: (t) => t.patientId.equals(id));
  }

  Future<void> grant(Session s, int id, String user, String? role) async {
    if (user.isEmpty || role != null && !roles.contains(role)) {
      fail('validation');
    }
    await s.db.transaction((tx) async {
      await access(s, id, minimum: 2, tx: tx);
      final team = await CareGrant.db.find(
        s,
        where: (t) => t.patientId.equals(id),
        transaction: tx,
      );
      final old = team.where((x) => x.actor == user).firstOrNull;
      if (old?.role == 'OWNER' &&
          role != 'OWNER' &&
          team.where((x) => x.role == 'OWNER').length == 1) {
        fail('lastOwner');
      }
      if (role == null) {
        if (old != null) await CareGrant.db.deleteRow(s, old, transaction: tx);
      } else if (old != null) {
        await CareGrant.db.updateRow(s, old..role = role, transaction: tx);
      } else {
        await CareGrant.db.insertRow(
          s,
          CareGrant(patientId: id, actor: user, role: role),
          transaction: tx,
        );
      }
    });
  }

  Future<List<BookEntry>> book(Session s, int id) async {
    await access(s, id);
    return entries(s, id);
  }

  Future<BookEntry> save(Session s, BookEntry value, int version) async {
    if (!Kind.values.any((k) => k.name == value.kind) ||
        value.name.trim().isEmpty ||
        value.name.length > 200 ||
        value.detail.length > 8000) {
      fail('validation');
    }
    return s.db.transaction((tx) async {
      final p = await access(s, value.patientId, minimum: 1, tx: tx);
      if (p.version != version) fail('stale');
      final old = value.id == null
          ? null
          : await entry(s, value.patientId, value.id!, tx: tx);
      for (final id in value.links) {
        await entry(s, value.patientId, id, tx: tx);
      }
      value.approvedBy = actor(s);
      value.source = old?.source;
      await bump(s, p, tx);
      return old == null
          ? BookEntry.db.insertRow(s, value, transaction: tx)
          : BookEntry.db.updateRow(s, value, transaction: tx);
    });
  }

  Future<void> photo(
    Session s,
    int patient,
    int id,
    String extension,
    ByteData? bytes,
  ) async {
    await access(s, patient, minimum: 1);
    if (bytes != null) {
      if (bytes.lengthInBytes > 1048576) fail('tooLarge');
      final data = Uint8List.sublistView(bytes);
      try {
        final info = img.JpegDecoder().startDecode(data);
        if (!['jpg', 'jpeg'].contains(extension.toLowerCase()) ||
            info == null ||
            info.width > 1024 ||
            info.height > 1024 ||
            img.decodeJpg(data) == null) {
          fail('invalidPhoto');
        }
      } catch (_) {
        fail('invalidPhoto');
      }
    }
    await s.db.transaction((tx) async {
      final p = await access(s, patient, minimum: 1, tx: tx);
      await entry(s, patient, id, tx: tx);
      await CarePhoto.db.deleteWhere(
        s,
        where: (t) => t.entryId.equals(id),
        transaction: tx,
      );
      if (bytes != null) {
        await CarePhoto.db.insertRow(
          s,
          CarePhoto(entryId: id, jpeg: bytes),
          transaction: tx,
        );
      }
      await bump(s, p, tx);
    });
  }

  Future<ByteData?> image(Session s, int patient, int id) async {
    await access(s, patient);
    await entry(s, patient, id);
    return (await CarePhoto.db.findFirstRow(
      s,
      where: (t) => t.entryId.equals(id),
    ))?.jpeg;
  }

  Future<StoryDraft> extract(
    Session s,
    int patient,
    String paragraph,
    String transcript,
    bool consent,
  ) async {
    final p = await access(s, patient, minimum: 1);
    final album = games.Album('$patient', p.version, []);
    final review = !consent
        ? StoryReview.local(album, paragraph, transcript)
        : await StoryReview.extract(
            album,
            paragraph,
            providerConsent: consent,
            provider: s.serverpod.runMode == 'test'
                ? testExtractor ??
                      ((_, data) async => throw StateError('No test fixture'))
                : openRouterExtractor(
                    key: Platform.environment['OPENROUTER_API_KEY'] ?? '',
                    model: Platform.environment['OPENROUTER_MODEL'] ?? '',
                  ),
            transcript: transcript,
            existing: [],
          );
    final latest = await access(s, patient, minimum: 1);
    if (latest.version != p.version) fail('stale');
    final current = await entries(s, patient);
    _drafts.removeWhere((_, d) => d.until.isBefore(now()));
    final key = randomKey();
    if (review.review.candidates.isNotEmpty) {
      _drafts[key] = (
        owner: actor(s),
        until: now().add(const Duration(minutes: 15)),
        draft: review,
      );
    }
    return StoryDraft(
      key: key,
      status: review.review.status,
      candidates: [
        for (final c in review.review.candidates)
          ReviewItem(
            kind: c.kind.name,
            fields: c.fields,
            items: c.items,
            excerpt: c.excerpt,
            confidence: c.confidence,
            warnings: [
              ...c.missing.map((x) => 'Missing $x'),
              if (c.duplicates.isNotEmpty ||
                  current.any(
                    (x) =>
                        x.kind == c.kind.name &&
                        normalized(x.name) == normalized(c.fields['name']!),
                  ))
                'Possible duplicate',
              if (c.conflicts.isNotEmpty) 'Conflicting evidence',
            ],
          ),
      ],
    );
  }

  Future<void> approve(
    Session s,
    int patient,
    String key,
    List<Decision> decisions,
  ) async {
    final d = _drafts[key];
    if (d == null || d.owner != actor(s) || d.until.isBefore(now())) {
      fail('expired');
    }
    final indices = decisions.map((x) => x.index).toSet();
    if (indices.isEmpty || indices.length != decisions.length) {
      fail('validation');
    }
    await s.db.transaction((tx) async {
      final p = await access(s, patient, minimum: 1, tx: tx);
      final List<games.Fact> facts;
      try {
        facts = d.draft.approve(
          games.Album('$patient', p.version, []),
          accepted: indices,
          includeInGames: {
            for (final x in decisions)
              if (x.included) x.index,
          },
          eligiblePhotos: {},
          corrections: {for (final x in decisions) x.index: x.fields},
          correctedItems: {
            for (final x in decisions)
              if (x.items.isNotEmpty ||
                  d.draft.review.candidates[x.index].items.isNotEmpty)
                x.index: x.items,
          },
        );
      } catch (_) {
        fail('staleOrInvalid');
      }
      final old = await entries(s, patient, tx: tx);
      for (final (i, f) in facts.indexed) {
        if (old.any(
          (e) =>
              e.kind == f.kind.name && normalized(e.name) == normalized(f.name),
        )) {
          fail('duplicate');
        }
        final x = decisions[i];
        await BookEntry.db.insertRow(
          s,
          BookEntry(
            patientId: patient,
            kind: f.kind.name,
            name: f.name,
            detail: x.fields['time'] ?? '',
            relationship: f.relationship,
            familiarName: f.aliases.firstOrNull,
            date: f.date,
            location: f.location,
            items: f.items,
            links: [],
            included: f.included,
            sharing: false,
            source: d.draft.review.candidates[x.index].excerpt,
            approvedBy: actor(s),
            archived: false,
          ),
          transaction: tx,
        );
      }
      await bump(s, p, tx);
    });
    _drafts.remove(key);
  }

  Future<String> issue(Session s, int id) async {
    await access(s, id, minimum: 2);
    final code = randomKey(9);
    await CareDevice.db.insertRow(
      s,
      CareDevice(
        patientId: id,
        digest: hash(code),
        expires: now().add(const Duration(minutes: 10)),
        paired: false,
        revoked: false,
      ),
    );
    return code;
  }

  Future<List<DeviceInfo>> devices(Session s, int id) async {
    await access(s, id);
    return [
      for (final d in await CareDevice.db.find(
        s,
        where: (t) => t.patientId.equals(id),
      ))
        if (!d.digest.startsWith('invite:'))
          DeviceInfo(
            id: d.id!,
            paired: d.paired,
            revoked: d.revoked,
            expires: d.expires,
            lastSeen: d.lastSeen,
          ),
    ];
  }

  Future<void> revoke(Session s, int id, int deviceId) async {
    await access(s, id, minimum: 2);
    final d = await CareDevice.db.findById(s, deviceId);
    if (d == null || d.patientId != id) fail();
    await CareDevice.db.updateRow(s, d..revoked = true);
  }

  Future<List<CareNotice>> notices(Session s, int id) async {
    await access(s, id);
    return CareNotice.db.find(
      s,
      where: (t) => t.patientId.equals(id),
      orderBy: (t) => t.at,
    );
  }

  Future<void> remind(Session s, int id, String title, DateTime at) async {
    await access(s, id, minimum: 1);
    if (title.trim().isEmpty) fail('validation');
    await CareNotice.db.insertRow(
      s,
      CareNotice(
        patientId: id,
        kind: 'reminder',
        title: title,
        at: at.toUtc(),
        status: 'pending',
      ),
    );
  }

  Future<void> resolve(Session s, int patient, int id) async {
    await access(s, patient, minimum: 1);
    final n = await CareNotice.db.findById(s, id);
    if (n == null || n.patientId != patient || n.kind != 'help') fail();
    await CareNotice.db.updateRow(s, n..status = 'resolved');
  }

  Future<List<CareScore>> progress(
    Session s,
    int id,
    DateTime since,
    DateTime until,
  ) async {
    await access(s, id);
    return CareScore.db.find(
      s,
      where: (t) => t.patientId.equals(id) & (t.at >= since) & (t.at < until),
      orderBy: (t) => t.at,
    );
  }
}
