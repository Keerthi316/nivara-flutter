import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nivara_flutter/app/app.dart';
import 'package:nivara_flutter/shared/demo.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('draft decisions, recurrence, shared routine and preferences', () async {
    SharedPreferences.setMockInitialValues({});
    final p = await SharedPreferences.getInstance();
    final m = Demo(p);
    final d = Draft(Memory('A', 'People', 0, ''), 'A');
    final count = m.repo.memories.length;
    m.decide(d, true);
    m.decide(d, true);
    expect(m.repo.memories.length, count + 1);
    final t = Task(
      'A',
      'Water',
      90,
      repeat: 'Weekly',
      day: DateTime(2026, 1, 1),
    );
    expect(t.visible(DateTime(2026, 1, 8)), true);
    expect(t.visible(DateTime(2026, 1, 2)), false);
    m.toggle(t, t.day);
    expect(t.done(t.day), true);
    expect(t.done(DateTime(2026, 1, 8)), false);
    m.language = 'te';
    m.scale = 1.4;
    m.save();
    expect(Demo(p).language, 'te');
  });
  test('all ARB bundles have the same keys', () {
    Set<String>? keys;
    for (final lang in languages.keys) {
      final data = jsonDecode(
        File('lib/core/localization/app_$lang.arb').readAsStringSync(),
      ) as Map;
      keys ??= data.keys.cast<String>().toSet();
      expect(data.keys.toSet(), keys);
      expect(data.values.every((x) => x.toString().isNotEmpty), true);
    }
  });
  Future<ProviderContainer> start(WidgetTester t, {double width = 390}) async {
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = Size(width, 850);
    addTearDown(() {
      t.view.resetDevicePixelRatio();
      t.view.resetPhysicalSize();
    });
    final container = ProviderContainer();
    addTearDown(container.dispose);
    await t.pumpWidget(
      UncontrolledProviderScope(container: container, child: const Nivara()),
    );
    await t.pumpAndSettle();
    return container;
  }

  Future<void> tap(WidgetTester t, String label) async {
    final f = find.text(label).last;
    await t.ensureVisible(f);
    await t.pumpAndSettle();
    await t.tap(f);
    await t.pumpAndSettle();
  }

  testWidgets('patient pairing validation and navigation', (t) async {
    await start(t);
    await tap(t, 'Get started');
    await tap(t, 'Patient');
    await tap(t, 'Continue');
    expect(find.text('Required'), findsOneWidget);
    await tap(t, 'Explore demo');
    await tap(t, 'Happy');
    expect(find.text('Let’s play!'), findsOneWidget);
    await tap(t, 'Memories');
    await t.enterText(find.byType(TextField), 'zzzz');
    await t.pumpAndSettle();
    expect(find.text('Nothing here yet'), findsOneWidget);
    await tap(t, 'Games');
    await tap(t, 'Memory Match');
    await tap(t, 'Play');
    await t.tap(find.byTooltip('Pause'));
    await t.pumpAndSettle();
    await tap(t, 'Resume');
  });
  testWidgets('role switch, theme and caregiver tabs', (t) async {
    final box = await start(t, width: 720);
    final m = box.read(demo);
    box.read(routerProvider).go('/hub/4');
    await t.pumpAndSettle();
    await tap(t, 'Dark');
    expect(m.theme, 'Dark');
    await tap(t, 'Switch role');
    expect(m.caregiver, true);
    await tap(t, 'Daily care');
    expect(find.text('Add'), findsWidgets);
    await tap(t, 'Alerts');
    await tap(t, 'Resolved');
    expect(find.text('Nothing here yet'), findsOneWidget);
  });
  testWidgets('narrow screens, maximum text and languages', (t) async {
    final box = await start(t, width: 320);
    final m = box.read(demo);
    m.scale = 1.6;
    m.theme = 'High contrast';
    m.save();
    box.read(routerProvider).go('/hub/0');
    for (final language in languages.keys) {
      m.language = language;
      m.save();
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
    }
    expect(find.text('আজ'), findsOneWidget);
  });
  testWidgets('demo voice failure and retry', (t) async {
    final box = await start(t);
    box.read(routerProvider).go('/voice');
    await t.pumpAndSettle();
    await tap(t, 'Simulate error');
    expect(find.text('Unavailable'), findsOneWidget);
    await t.tap(find.text('Try again'));
    await t.pump();
    expect(find.text('Listening'), findsOneWidget);
    await t.pumpWidget(const SizedBox());
  });

  testWidgets('review requires approval and keeps rejected facts out', (
    t,
  ) async {
    final box = await start(t);
    final m = box.read(demo);
    m.caregiver = true;
    box.read(routerProvider).go('/intake');
    await t.pumpAndSettle();
    final count = m.repo.memories.length;
    await t.enterText(
      find.byType(TextFormField).first,
      'Our morning. A walk by the sea.',
    );
    await tap(t, 'Review');
    expect(m.repo.memories.length, count);
    await tap(t, 'Approve');
    expect(m.repo.memories.length, count + 1);
    await tap(t, 'Reject');
    expect(m.repo.memories.length, count + 1);
  });
  testWidgets('timeline completion records a local score', (t) async {
    final box = await start(t);
    box.read(routerProvider).go('/game/1');
    await t.pumpAndSettle();
    await tap(t, 'Play');
    await tap(t, 'Hint');
    for (final x in ['Flower festival', 'Boat ride', 'Family picnic']) {
      await tap(t, x);
    }
    expect(find.text('Well done!'), findsOneWidget);
    expect(box.read(demo).repo.scores.last.hints, 1);
  });

  testWidgets('each game starts, offers help, pauses and resumes', (t) async {
    final box = await start(t);
    for (int i = 0; i < 6; i++) {
      box.read(routerProvider).go('/game/$i');
      await t.pumpAndSettle();
      await tap(t, 'Play');
      await tap(t, 'Hint');
      expect(find.text('Hide'), findsOneWidget);
      await t.tap(find.byTooltip('Pause'));
      await t.pumpAndSettle();
      await tap(t, 'Resume');
      expect(t.takeException(), isNull);
    }
  });
  testWidgets('caregiver creates a local task and marks it complete', (
    t,
  ) async {
    final box = await start(t);
    final m = box.read(demo);
    m.caregiver = true;
    box.read(routerProvider).go('/hub/2');
    await t.pumpAndSettle();
    await tap(t, 'Add');
    await t.enterText(find.byType(TextFormField), 'Call Kai');
    await tap(t, 'Save');
    await tap(t, 'Call Kai');
    expect(m.repo.tasks.last.done(DateTime.now()), isTrue);
  });
  testWidgets('large translated navigation across both roles', (t) async {
    final box = await start(t, width: 320);
    final m = box.read(demo);
    m.scale = 1.6;
    m.language = 'ml';
    m.reduced = true;
    m.save();
    for (final role in [false, true]) {
      m.change(() => m.caregiver = role);
      for (final route in [
        '/hub/0',
        '/hub/1',
        '/hub/2',
        '/hub/3',
        '/hub/4',
        '/progress',
        '/edit',
        '/intake',
        '/voice',
        '/chat',
      ]) {
        box.read(routerProvider).go(route);
        await t.pumpAndSettle();
        expect(t.takeException(), isNull, reason: route);
      }
    }
  });
}
