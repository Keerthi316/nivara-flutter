// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nivara/app/app.dart';
import 'package:nivara/client.dart' show client;
import 'package:nivara/shared/demo.dart';
import 'package:nivara_client/nivara_client.dart';

class UploadClient extends Fake implements Client {
  @override
  final UploadApi care = UploadApi();
}

class UploadApi extends Fake implements EndpointCare {
  final saved = <int>[];
  @override
  Future<void> photo(
    int patient,
    int id,
    String extension,
    ByteData? bytes,
  ) async {
    expect(patient, 1);
    expect(extension, 'jpg');
    expect(bytes!.lengthInBytes, greaterThan(1000));
    saved.add(id);
  }
}

class UploadModel extends Demo {
  @override
  Future<void> reload() async {}
}

void main() {
  final memories = [
    for (final p in ['Ramesh', 'Anjali', 'Kiran', 'Meera', 'Arjun'])
      Memory(p, 'People', -1, ''),
    for (final o in [
      'coffee cup',
      'family album',
      'radio',
      'watering can',
      'reading glasses',
      'kite',
    ])
      Memory(o, 'Things', -1, ''),
    for (final date in [
      '1978-05-12',
      '1980-06-02',
      '1988-02-08',
      '1998-08-15',
      '2014-07-06',
      '2025-01-14',
    ])
      Memory('Extracted event', 'Stories', -1, '', date: date),
  ];
  for (final (i, m) in memories.indexed) {
    m.id = i + 1;
  }
  test('ambiguous and missing names stay unassigned', () {
    expect(
      matchMemoryPhoto('scaled_Coffee cup.jpg', memories)?.name,
      'coffee cup',
    );
    expect(matchMemoryPhoto('new.jpg', memories), isNull);
    expect(
      matchMemoryPhoto('Kiran.jpg', [
        ...memories,
        Memory('Kiran', 'People', -1, ''),
      ]),
      isNull,
    );
    expect(matchMemoryPhoto('2009-01-01 - Kite.jpg', memories), isNull);
  });
  final folder = Directory('../../Lakshmi-photos');
  testWidgets('review 17 actual demo files before writing any to the patient', (
    t,
  ) async {
    final files = folder
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.jpg'))
        .map((f) => XFile(f.path))
        .toList();
    expect(files, hasLength(17));
    final api = UploadClient();
    client = api;
    final model = UploadModel()
      ..caregiver = true
      ..name = 'Lakshmi'
      ..profile = CareProfile(
        id: 1,
        fullName: 'Lakshmi',
        preferredName: 'Lakshmi',
        language: 'en',
        timezone: 'UTC',
        version: 0,
        synthetic: true,
      );
    model.repo.memories.addAll(memories);
    await t.binding.setSurfaceSize(const Size(390, 720));
    addTearDown(() => t.binding.setSurfaceSize(null));
    final picked = await t.runAsync(
      () async => Future.wait(
        files.map(
          (f) async =>
              XFile.fromData(await f.readAsBytes(), name: f.name, path: f.path),
        ),
      ),
    );
    await t.pumpWidget(
      ProviderScope(
        overrides: [demo.overrideWith((_) => model)],
        child: MaterialApp(home: BulkPhotos(pick: () async => picked!)),
      ),
    );
    await t.tap(find.text('Choose photos'));
    await t.pumpAndSettle();
    expect(find.text('Save 17 photos'), findsOneWidget);
    await t.tap(find.text('Save 17 photos'));
    await t.pumpAndSettle();
    expect(api.care.saved, isEmpty);
    await t.tap(find.text('Confirm'));
    await t.pumpAndSettle();
    expect(api.care.saved.toSet(), memories.map((m) => m.id).toSet());
    expect(find.text('Done'), findsOneWidget);
  }, skip: !folder.existsSync());
}
