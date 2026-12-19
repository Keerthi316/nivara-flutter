// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nivara/features/games/round_panel.dart';
import 'package:nivara/shared/demo.dart';

void main() {
  test('five active games have aligned instructions', () {
    expect(codes, ['pairs', 'timeline', 'family', 'scene', 'recall']);
    expect(games.length, 5);
    expect(instructions.length, 5);
    expect(games, isNot(contains('Reveal & Remember')));
  });
  testWidgets(
    'face down cards send individual flips and never request hidden media',
    (t) async {
      final actions = <String>[];
      await t.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RoundPanel(
              game: 'pairs',
              view: {
                'revision': 0,
                'choices': List.filled(6, ''),
                'used': [],
                'shown': [],
              },
              send: (rev, action, picks, text) async {
                actions.add('$action $picks');
              },
              media: (_) => throw StateError('Hidden photo requested'),
              restart: () {},
              onClosed: () {},
            ),
          ),
        ),
      );
      expect(find.byIcon(Icons.local_florist_outlined), findsNWidgets(6));
      await t.tap(find.byIcon(Icons.local_florist_outlined).first);
      await t.pumpAndSettle();
      expect(actions, ['flip [0]']);
    },
  );
  testWidgets('recall offers selectable answers alongside typing', (t) async {
    final actions = <String>[];
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: RoundPanel(
            game: 'recall',
            view: {
              'revision': 0,
              'index': 0,
              'prompt': 'Where is your cup?',
              'choices': ['Shelf', 'Table'],
              'used': [],
              'shown': [],
            },
            send: (rev, action, picks, text) async {
              actions.add('$action $picks $text');
            },
            media: (_) => const SizedBox(),
            restart: () {},
            onClosed: () {},
          ),
        ),
      ),
    );
    expect(find.byType(TextField), findsOneWidget);
    await t.tap(find.text('Shelf'));
    await t.pumpAndSettle();
    expect(actions, ['answer [0] ']);
  });
}
