import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:math';
import 'package:image/image.dart' as img;
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import 'access.dart';

/// Synthetic activities from the original Match It demo. They are deliberately
/// separate from approved family records and never used for real patients.
const demoActivities = {
  'Grow a garden': ['Seedling', 'Flowerpot', 'Watering can'],
  'Write a letter': ['Pen', 'Paper', 'Envelope'],
  'Make a cup of tea': ['Teapot', 'Teacup', 'Tea leaves'],
  'Brush your teeth': ['Toothbrush', 'Toothpaste', 'Rinsing glass'],
  'Play cricket': ['Bat', 'Cricket ball', 'Gloves'],
  'Play music': ['Drum', 'Piano', 'Guitar'],
};

/// Original demo tune in signed 16-bit mono PCM at 16 kHz.
ByteData sampleTune() {
  final bytes = ByteData(128000);
  for (final (index, note) in [0, 0, 7, 7, 9, 9, 7].indexed) {
    final frequency = 261.63 * pow(2, note / 12);
    final count = index == 6 ? 16000 : 8000;
    for (int i = 0; i < count; i++) {
      final fade = min(1, min(i / 300, (count - i) / 1300)) * exp(-i / 15000);
      final angle = 2 * pi * frequency * i / 16000;
      bytes.setInt16(
        (index * 8000 + i) * 2,
        (11500 * fade * (sin(angle) + .2 * sin(2 * angle))).round(),
        Endian.little,
      );
    }
  }
  return bytes;
}

Future<CareProfile> seedFamily(Session s) async {
  if (!['development', 'test'].contains(s.serverpod.runMode)) fail();
  final data =
      jsonDecode(await File('demo/lakshmi.json').readAsString()) as Map;
  return s.db.transaction((tx) async {
    final grants = await CareGrant.db.find(
      s,
      where: (t) => t.actor.equals(actor(s)),
      transaction: tx,
    );
    for (final grant in grants) {
      final p = await CareProfile.db.findById(
        s,
        grant.patientId,
        transaction: tx,
      );
      if (p != null && p.synthetic) return p;
    }
    final p = await CareProfile.db.insertRow(
      s,
      CareProfile(
        fullName: 'Lakshmi Rao',
        preferredName: 'Lakshmi',
        language: 'te',
        timezone: 'Asia/Kolkata',
        version: 1,
        synthetic: true,
      ),
      transaction: tx,
    );
    final id = p.id!;
    await CareGrant.db.insertRow(
      s,
      CareGrant(patientId: id, actor: actor(s), role: 'OWNER'),
      transaction: tx,
    );
    for (final activity in demoActivities.entries) {
      await BookEntry.db.insertRow(
        s,
        BookEntry(
          patientId: id,
          kind: activity.key.startsWith('Brush') ? 'routine' : 'interest',
          name: activity.key,
          detail: '',
          items: activity.value,
          links: [],
          included: true,
          sharing: false,
          approvedBy: actor(s),
          archived: false,
        ),
        transaction: tx,
      );
    }
    final sheets = [
      for (final file in ['rao', 'home'])
        img.decodePng(await File('demo/$file.png').readAsBytes())!,
    ];
    Future<int> add(
      String kind,
      String name,
      String detail,
      int cell, {
      String? relation,
      String? location,
      String? date,
      List<int> links = const [],
    }) async {
      final e = await BookEntry.db.insertRow(
        s,
        BookEntry(
          patientId: id,
          kind: kind,
          name: name,
          detail: detail,
          relationship: relation,
          location: location,
          date: date,
          items: [],
          links: links,
          included: true,
          sharing: false,
          approvedBy: actor(s),
          archived: false,
        ),
        transaction: tx,
      );
      final sheet = sheets[cell < 6 ? 0 : 1], columns = cell < 6 ? 3 : 4;
      final w = sheet.width ~/ columns,
          h = sheet.height ~/ (columns - 1),
          i = cell < 6 ? cell : cell - 6;
      final jpeg = img.encodeJpg(
        img.copyCrop(
          sheet,
          x: i % columns * w,
          y: i ~/ columns * h,
          width: w,
          height: h,
        ),
      );
      await CarePhoto.db.insertRow(
        s,
        CarePhoto(entryId: e.id!, jpeg: ByteData.sublistView(jpeg)),
        transaction: tx,
      );
      return e.id!;
    }

    final people = <String, int>{};
    for (final x in data['family'] as List) {
      people[x[0]] = await add(
        'person',
        x[0],
        x[4],
        people.length + 1,
        relation: x[3],
      );
    }
    for (final (i, x) in (data['stories'] as List).indexed) {
      final place = await add('place', x[0], x[2], 6 + i);
      final object = await add('object', x[3], '', 12 + i, location: x[4]);
      await add(
        'event',
        x[6],
        x[7],
        [1, 2, 3, 4, 0, 5][i],
        date: x[8],
        location: x[0],
        links: [people[x[5]]!, place, object],
      );
    }
    final local = now().add(const Duration(hours: 5, minutes: 30));
    for (final x in data['reminders'] as List) {
      final at = DateTime.parse(
        '${local.toIso8601String().substring(0, 10)}T${x[0]}+05:30',
      );
      await CareNotice.db.insertRow(
        s,
        CareNotice(
          patientId: id,
          kind: 'reminder',
          title: x[1],
          at: at,
          status: 'pending',
        ),
        transaction: tx,
      );
    }
    return p;
  });
}
