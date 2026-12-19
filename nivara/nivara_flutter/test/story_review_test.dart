// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'dart:ui' show PointerDeviceKind;
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nivara/app/app.dart';
import 'package:nivara/client.dart' show client;
import 'package:nivara/shared/demo.dart';
import 'package:nivara_client/nivara_client.dart';

class StoryClient extends Fake implements Client {
  @override
  final StoryApi care = StoryApi();
}

class StoryApi extends Fake implements EndpointCare {
  @override
  Future<StoryDraft> extract(
    int id,
    String story,
    String transcript,
    bool consent,
  ) async => StoryDraft(
    key: 'draft',
    status: 'Local rules',
    candidates: [
      for (int i = 0; i < 20; i++)
        ReviewItem(
          kind: 'object',
          fields: {'name': 'Thing $i'},
          items: [],
          excerpt: 'Thing $i',
          confidence: 0,
          warnings: i == 19 ? ['Possible duplicate'] : [],
        ),
    ],
  );
  List<Decision> saved = [];
  @override
  Future<void> approve(
    int patient,
    String key,
    List<Decision> decisions,
  ) async {
    saved = decisions;
  }
}

void main() {
  testWidgets('mouse scroll and save new entries from a long review', (
    t,
  ) async {
    final api = StoryClient();
    client = api;
    final box = ProviderContainer();
    addTearDown(box.dispose);
    await t.binding.setSurfaceSize(const Size(390, 720));
    addTearDown(() => t.binding.setSurfaceSize(null));
    await t.pumpWidget(
      UncontrolledProviderScope(container: box, child: const Nivara()),
    );
    await t.pumpAndSettle();
    final m = box.read(demo);
    m.profile = CareProfile(
      id: 1,
      fullName: 'Pat',
      preferredName: 'Pat',
      language: 'en',
      timezone: 'UTC',
      version: 0,
      synthetic: true,
    );
    m.caregiver = true;
    box.read(routerProvider).go('/intake');
    await t.pumpAndSettle();
    await t.enterText(find.byType(TextField).first, 'Small story');
    await t.scrollUntilVisible(
      find.text('Review locally'),
      180,
      scrollable: find.byType(Scrollable).first,
    );
    await t.pumpAndSettle();
    await t.tap(find.text('Review locally'));
    await t.pumpAndSettle();
    await t.tap(find.text('Select new entries for games'));
    await t.pumpAndSettle();
    final list = t.state<ScrollableState>(find.byType(Scrollable).first);
    final start = list.position.pixels;
    final drag = await t.startGesture(
      const Offset(14, 470),
      kind: PointerDeviceKind.mouse,
    );
    await drag.moveBy(const Offset(0, -40));
    await t.pump();
    await drag.moveBy(const Offset(0, -200));
    await t.pump();
    await drag.up();
    await t.pumpAndSettle();
    expect(list.position.pixels, greaterThan(start));
    await t.tap(find.text('Approve and save (19)'));
    await t.pump();
    await t.pump(const Duration(milliseconds: 400));
    await t.tap(find.text('Confirm'));
    await t.pumpAndSettle();
    expect(api.care.saved, hasLength(19));
    expect(api.care.saved.every((x) => x.included), isTrue);
  });
}
