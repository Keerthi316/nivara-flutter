// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nivara_client/nivara_client.dart';
import 'package:nivara/features/caregiver/dashboard.dart';

class SyntheticApi implements EndpointCare {
  @override
  Future<String> identity() async => 'test';
  @override
  Future<List<CareProfile>> patients() async => [
    for (final i in [1, 2])
      CareProfile(
        id: i,
        fullName: 'Patient $i',
        preferredName: 'Test',
        language: 'en',
        timezone: 'Asia/Kolkata',
        version: 0,
        synthetic: true,
      ),
  ];
  @override
  Future<List<CareGrant>> team(int id) async => [];
  @override
  Future<List<DeviceInfo>> devices(int id) async => [];
  @override
  Future<List<CareScore>> progress(
    int id,
    DateTime since,
    DateTime until,
  ) async => [];
  @override
  Future<List<CareNotice>> notices(int id) async => [
    CareNotice(
      patientId: id,
      kind: 'help',
      title: 'Help $id',
      at: DateTime.utc(2026),
      status: 'open',
    ),
  ];
  @override
  Future<List<BookEntry>> book(int id) async => [
    BookEntry(
      id: id,
      patientId: id,
      kind: 'person',
      name: 'Entry $id',
      detail: '',
      items: [],
      links: [],
      included: false,
      sharing: false,
      approvedBy: 'test',
      archived: false,
    ),
  ];
  @override
  Future<String> issue(int id) async => 'synthetic-code';
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets('caregiver switches patients and sees scoped tabs', (t) async {
    await t.pumpWidget(MaterialApp(home: Dashboard(endpoint: SyntheticApi())));
    await t.pumpAndSettle();
    Future<void> tap(String label) async {
      await t.tap(find.text(label).last);
      await t.pumpAndSettle();
    }

    await tap('Book');
    expect(find.text('Entry 1'), findsOneWidget);
    await tap('Synthetic • Patient 1');
    await tap('Synthetic • Patient 2');
    expect(find.text('Entry 2'), findsOneWidget);
    expect(find.text('Entry 1'), findsNothing);
    await tap('Care');
    expect(find.text('Help 2'), findsOneWidget);
    await tap('Progress');
    expect(find.textContaining('0 completed'), findsOneWidget);
    await tap('Team');
    expect(find.text('Pair a device'), findsNothing);
    expect(find.textContaining('Patients manage invitations'), findsOneWidget);
    await t.pumpWidget(const SizedBox());
  });
}
