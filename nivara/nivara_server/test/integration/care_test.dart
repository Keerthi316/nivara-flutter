import 'package:test/test.dart';
import 'dart:typed_data';
import 'dart:io';
import 'package:nivara_server/src/care/care_endpoint.dart' show testExtractor;
import 'package:nivara_server/src/generated/protocol.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('care', (s, e) {
    final a = s.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('alice', {}),
    );
    final b = s.copyWith(
      authentication: AuthenticationOverride.authenticationInfo('bob', {}),
    );
    test('patient invites independent editors and controls removal', () async {
      final c = e.care;
      final third = s.copyWith(
        authentication: AuthenticationOverride.authenticationInfo('third', {}),
      );
      final id = (await c.saveProfile(a, null, 'Pat', 'Pat', 'en', 'UTC')).id!;
      final code = await c.inviteCaregiver(a, id);
      final denied = throwsA(isA<CareError>());
      await expectLater(e.device.pair(s, code), denied);
      await expectLater(c.joinPatient(a, code), denied);
      expect((await c.joinPatient(b, code)).id, id);
      final reconnect = await c.inviteCaregiver(a, id);
      expect((await c.joinPatient(b, reconnect)).id, id);
      await expectLater(c.joinPatient(third, reconnect), denied);
      expect((await c.team(a, id)).length, 2);
      await expectLater(c.joinPatient(third, code), denied);
      await expectLater(c.inviteCaregiver(b, id), denied);
      await expectLater(c.issue(b, id), denied);
      expect(await c.ownedProfiles(b), isEmpty);
      await c.joinPatient(third, await c.inviteCaregiver(a, id));
      expect(
        (await c.team(a, id)).where((g) => g.role == 'EDITOR'),
        hasLength(2),
      );
      await c.grant(a, id, 'bob', null);
      await expectLater(c.book(b, id), denied);
      expect(await c.book(third, id), isEmpty);
    });
    test('connected caregiver saves paragraph and patient can play', () async {
      final id = (await e.care.saveProfile(
        a,
        null,
        'Example',
        'Example',
        'en',
        'UTC',
      )).id!;
      await e.care.joinPatient(b, await e.care.inviteCaregiver(a, id));
      final token = await e.device.pair(s, await e.care.issue(a, id));
      final draft = await e.care.extract(
        b,
        id,
        File('demo/story.txt').readAsStringSync(),
        '',
        false,
      );
      expect(draft.candidates, hasLength(20));
      expect(await e.care.book(b, id), isEmpty);
      await e.care.approve(b, id, draft.key, [
        for (final (index, item) in draft.candidates.indexed.toList().reversed)
          Decision(
            index: index,
            fields: item.fields,
            items: item.items,
            included: true,
          ),
      ]);
      expect(await e.care.book(b, id), hasLength(20));
      expect(await e.companion.album(s, token), hasLength(20));
      for (final game in ['pairs', 'scene', 'recall']) {
        final round = await e.device.start(
          s,
          token,
          game,
          game == 'recall' ? 2 : 1,
          'en',
        );
        expect(round.game, game);
      }
    });
    test(
      'paired album, routine, assistant and alerts use one patient',
      () async {
        final id = (await e.care.saveProfile(
          a,
          null,
          'Example',
          'Test',
          'en',
          'Asia/Kolkata',
        )).id!;
        final token = await e.device.pair(s, await e.care.issue(a, id));
        for (final i in [0, 1]) {
          await e.care.save(
            a,
            BookEntry(
              patientId: id,
              kind: 'object',
              name: 'Item$i',
              location: 'Shelf$i',
              detail: '',
              items: [],
              links: [],
              included: i == 0,
              sharing: false,
              approvedBy: '',
              archived: false,
              audioTrack: 0,
            ),
            i,
          );
        }
        final album = await e.companion.album(s, token);
        expect(album.single.name, 'Item0');
        expect(album.single.audioTrack, 0);
        expect(
          await e.companion.ask(s, id, token, 'Where is Item0?'),
          contains('Shelf0'),
        );
        expect(
          await e.companion.ask(s, id, token, 'Where is Item1?'),
          isNot(contains('Shelf1')),
        );
        await e.companion.schedule(
          a,
          id,
          null,
          'Water',
          'Water',
          'Daily',
          DateTime.utc(2026),
        );
        final item = (await e.companion.routine(s, token)).single;
        await e.companion.complete(s, id, token, item.id!, '2026-12-19', true);
        expect((await e.care.notices(a, id)).single.daysDone, ['2026-12-19']);
        await e.device.help(s, token);
        final alert = (await e.care.notices(
          a,
          id,
        )).firstWhere((n) => n.kind == 'help');
        await e.companion.alertState(a, id, alert.id!, 'resolved');
        await expectLater(
          e.companion.alertState(b, id, alert.id!, 'open'),
          throwsA(isA<CareError>()),
        );
        await e.care.revoke(a, id, (await e.care.devices(a, id)).single.id);
        await expectLater(
          e.companion.album(s, token),
          throwsA(isA<CareError>()),
        );
      },
    );
    test('synthetic paragraph review, correction and recall', () async {
      testExtractor = (_, data) async =>
          '[{"kind":"object","fields":{"name":"keys","usualLocation":"shelf"},"excerpt":"keys on the shelf","confidence":0.9}]';
      addTearDown(() {
        testExtractor = null;
      });
      final id = (await e.care.saveProfile(
        a,
        null,
        'Synthetic',
        'Test',
        'en',
        'Asia/Kolkata',
      )).id!;
      final draft = await e.care.extract(
        a,
        id,
        'I keep my keys on the shelf.',
        '',
        true,
      );
      expect(draft.candidates.single.kind, 'object');
      expect(await e.care.book(a, id), isEmpty);
      final decisions = [
        Decision(
          index: 0,
          fields: {'name': 'keys', 'usualLocation': 'drawer'},
          items: [],
          included: true,
        ),
      ];
      await expectLater(
        e.care.approve(b, id, draft.key, decisions),
        throwsA(isA<CareError>()),
      );
      await e.care.approve(a, id, draft.key, decisions);
      await expectLater(
        e.care.approve(a, id, draft.key, decisions),
        throwsA(isA<CareError>()),
      );
      final saved = (await e.care.book(a, id)).single;
      expect(saved.location, 'drawer');
      expect(saved.approvedBy, 'alice');
      await expectLater(
        e.care.photo(a, id, saved.id!, 'jpg', ByteData(32)),
        throwsA(isA<CareError>()),
      );
      final token = await e.device.pair(s, await e.care.issue(a, id));
      final r = await e.device.start(s, token, 'recall', 2, 'en');
      expect(r.prompt, contains('keys'));
      expect(
        (await e.device.action(
          s,
          token,
          r.key,
          0,
          'answer',
          'answer',
          [],
          'drawer',
        )).done,
        isTrue,
      );
    });
    test('demo, photos, scoped drafts and album invalidation', () async {
      final id = (await e.care.seedDemo(a)).id!;
      expect((await e.care.seedDemo(a)).id, id);
      final book = await e.care.book(a, id);
      expect(book.length, 29);
      expect((await e.care.notices(a, id)).length, 5);
      final token = await e.device.pair(s, await e.care.issue(a, id));
      final levels = await e.device.library(s, token);
      expect(levels.where((x) => x.reason == null).length, 17);
      expect(levels.map((d) => d.game).toSet(), {
        'pairs',
        'family',
        'scene',
        'recall',
        'timeline',
      });
      await expectLater(
        e.device.start(s, token, 'reveal', 1, 'en'),
        throwsA(isA<CareError>()),
      );
      expect(
        (await e.device.recommend(s, token, 'Happy', false, 'reveal'))?.game,
        isNot('reveal'),
      );
      final song = book.singleWhere((x) => x.name == 'Sankranti');
      expect((await e.device.tune(s, token, song.id!)).lengthInBytes, 128000);
      for (final level in levels.where((x) => x.level == 1)) {
        var view = await e.device.start(s, token, level.game, 1, 'en');
        Future<void> move(String action, {List<int> picks = const []}) async {
          view = await e.device.action(
            s,
            token,
            view.key,
            view.revision,
            'req-${view.revision}',
            action,
            picks,
            '',
          );
        }

        if (level.game == 'pairs') {
          expect(view.choices, everyElement(isEmpty));
          await move('hint');
          final ids = view.choices;
          await move('begin');
          for (final key in ids.toSet()) {
            await move('flip', picks: [ids.indexOf(key)]);
            await move('flip', picks: [ids.lastIndexOf(key)]);
          }
        } else {
          while (!view.done && view.revision < 30) {
            await move('skip');
          }
        }
        expect(view.done, isTrue);
        await move('finish');
      }
      final scores = await e.care.progress(
        a,
        id,
        DateTime.utc(2000),
        DateTime.utc(2100),
      );
      expect(scores.map((x) => x.game).toSet().length, 5);
      final photo = book.firstWhere((x) => x.kind == 'object').id!;
      expect(
        (await e.device.photo(s, token, photo)).lengthInBytes,
        greaterThan(0),
      );
      await expectLater(e.care.image(b, id, photo), throwsA(isA<CareError>()));
      await expectLater(
        e.care.extract(b, id, 'story', '', false),
        throwsA(isA<CareError>()),
      );
      expect(
        (await e.care.extract(a, id, 'story', '', false)).candidates,
        isEmpty,
      );
      final round = await e.device.start(s, token, 'pairs', 1, 'en');
      await e.care.photo(a, id, photo, 'jpg', null);
      await expectLater(
        e.device.action(s, token, round.key, 0, 'b', 'begin', [], ''),
        throwsA(isA<CareError>()),
      );
    });
    test('roles, pairing, progress, notices and revocation', () async {
      final c = e.care, d = e.device;
      final p = await c.saveProfile(
        a,
        null,
        'Synthetic',
        'Test',
        'en',
        'Asia/Kolkata',
      );
      final id = p.id!;
      await expectLater(c.book(b, id), throwsA(isA<CareError>()));
      await expectLater(
        c.grant(a, id, 'alice', null),
        throwsA(isA<CareError>()),
      );
      await c.grant(a, id, 'bob', 'VIEWER');
      expect(await c.book(b, id), isEmpty);
      await expectLater(c.issue(b, id), throwsA(isA<CareError>()));
      final code = await c.issue(a, id);
      final token = await d.pair(s, code);
      await expectLater(d.pair(s, code), throwsA(isA<CareError>()));
      expect((await d.profile(s, token)).id, id);
      await d.help(s, token);
      final alert = (await c.notices(a, id)).single;
      await c.resolve(a, id, alert.id!);
      await c.resolve(a, id, alert.id!);
      await c.remind(a, id, 'Test', DateTime.utc(2020));
      await d.respond(s, token, (await d.reminders(s, token)).single.id!, true);
      expect(await d.reminders(s, token), isEmpty);
      for (int i = 0; i < 3; i++) {
        await c.save(
          a,
          BookEntry(
            patientId: id,
            kind: 'interest',
            name: 'Scene$i',
            detail: '',
            items: ['a$i', 'b$i', 'c$i'],
            links: [],
            included: true,
            sharing: false,
            approvedBy: 'forged',
            archived: false,
          ),
          i,
        );
      }
      final r = await d.start(s, token, 'scene', 1, 'en');
      await expectLater(
        d.action(s, token, r.key, 4, 'bad', 'skip', [], ''),
        throwsA(isA<CareError>()),
      );
      for (int i = 0; i < 3; i++) {
        await d.action(s, token, r.key, i, 's$i', 'skip', [], '');
      }
      for (int i = 0; i < 2; i++) {
        await d.action(s, token, r.key, 3, 'finish', 'finish', [], '');
      }
      expect(
        (await c.progress(
          a,
          id,
          DateTime.utc(2000),
          DateTime.utc(2100),
        )).single.game,
        'scene',
      );
      await c.revoke(a, id, (await c.devices(a, id)).single.id);
      await expectLater(d.profile(s, token), throwsA(isA<CareError>()));
    });
  });
}
