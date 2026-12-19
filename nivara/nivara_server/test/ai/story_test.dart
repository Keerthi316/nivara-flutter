import 'dart:convert';
import 'package:test/test.dart';
import 'package:nivara_server/src/ai/story.dart';
import 'package:nivara_server/src/ai/games.dart';

void main() {
  const story =
      'My sister Mira keeps her keys in the drawer. We celebrated Diwali in Pune in 2022. She loves gardening with seeds and a spade.';
  final album = Album('A', 1, []);
  var calls = 0;
  Future<String> fake(String instruction, String paragraph) async {
    calls++;
    expect(paragraph, story);
    return jsonEncode([
      for (final (kind, fields) in [
        ('person', {'name': 'Mira', 'relationship': 'sister'}),
        ('object', {'name': 'keys', 'usualLocation': 'drawer'}),
        ('event', {'name': 'Diwali', 'place': 'Pune', 'date': '2022'}),
        (
          'interest',
          {
            'name': 'gardening',
            'items': ['seeds', 'spade'],
          },
        ),
        ('place', {'name': 'Pune'}),
      ])
        {'kind': kind, 'fields': fields, 'excerpt': story, 'confidence': 0.9},
    ]);
  }

  test('one paragraph to approved recall questions', () async {
    final draft = await StoryReview.extract(
      album,
      story,
      providerConsent: true,
      provider: fake,
      existing: [],
    );
    expect(draft.review.candidates.length, 5);
    expect(album.unavailable(Game.recall, 3), isNotNull);
    List<Fact> accept(Album a) => draft.approve(
      a,
      accepted: {0, 1, 2, 3, 4},
      includeInGames: {1, 2, 3},
      eligiblePhotos: {},
    );
    expect(() => accept(Album('B', 1, [])), throwsStateError);
    expect(() => accept(Album('A', 2, [])), throwsStateError);
    final facts = accept(album);
    expect(facts.first.included, isFalse);
    expect(facts[3].items, ['seeds', 'spade']);
    final updated = Album('A', 2, facts);
    final s = updated.start(Game.recall, 3, 'en');
    expect(s.view(updated)['prompt'], contains('keys'));
    s.action(updated, 0, 'a', 'answer', text: 'drawer');
    expect(s.view(updated)['prompt'], contains('Diwali'));
    s.action(updated, 1, 'b', 'answer', text: 'Pune');
    expect(s.view(updated)['done'], true);
    expect(updated.unavailable(Game.timeline, 1), isNotNull);
  });
  test('no sharing consent prevents extraction', () async {
    final before = calls;
    final draft = await StoryReview.extract(
      album,
      story,
      providerConsent: false,
      provider: fake,
      existing: [],
    );
    expect(draft.review.candidates, isEmpty);
    expect(calls, before);
  });
}
