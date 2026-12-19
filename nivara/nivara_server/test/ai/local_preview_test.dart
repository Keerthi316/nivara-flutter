import 'dart:io';
import 'package:test/test.dart';
import 'package:nivara_server/src/ai/games.dart';
import 'package:nivara_server/src/ai/review.dart';
import 'package:nivara_server/src/ai/story.dart';

void main() {
  test('local review handles the complete paragraph without a provider', () {
    final draft = StoryReview.local(
      Album('local', 1, []),
      File('demo/story.txt').readAsStringSync(),
      '',
    );
    expect(draft.review.candidates, hasLength(20));
    expect(draft.review.status, startsWith('Local rules'));
  });
  test(
    'Lakshmi paragraph without provider credentials stays reviewable',
    () async {
      final album = Album('sample', 1, []);
      final draft = await StoryReview.extract(
        album,
        File('demo/story.txt').readAsStringSync(),
        providerConsent: true,
        provider: openRouterExtractor(key: '', model: ''),
        existing: [],
      );
      final rows = draft.review.candidates;
      expect(draft.review.status, startsWith('Local rules'));
      expect(rows.length, 20);
      expect(rows.where((x) => x.kind == Kind.person), hasLength(5));
      expect(rows.where((x) => x.kind == Kind.object), hasLength(6));
      expect(rows.where((x) => x.kind == Kind.event), hasLength(6));
      expect(rows.singleWhere((x) => x.fields['name'] == 'Gardening').items, [
        'watering can',
        'flowerpot',
        'seeds',
      ]);
      expect(
        rows
            .singleWhere((x) => x.fields['name'] == 'kite')
            .fields['usualLocation'],
        'terrace cupboard',
      );
      final all = Set.of(List.generate(rows.length, (i) => i));
      final facts = draft.approve(
        album,
        accepted: all,
        includeInGames: all,
        eligiblePhotos: {},
      );
      expect(facts, hasLength(20));
      expect(Album('sample', 2, facts).unavailable(Game.scene, 3), isNull);
    },
  );
}
