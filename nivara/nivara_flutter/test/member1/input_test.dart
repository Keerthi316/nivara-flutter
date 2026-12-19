// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nivara/features/voice/review_input.dart';

class FakeVoice implements VoicePort {
  bool allowed = false;
  @override
  Future<bool> permission() async => allowed;
  @override
  Future<void> record() async {}
  @override
  Future<String> transcribe() async => 'draft';
  @override
  Future<void> play(String id) async {}
  @override
  Future<void> cancel() async {}
}

void main() {
  testWidgets('denial retains typing and transcript needs confirmation', (
    t,
  ) async {
    final voice = FakeVoice();
    final sent = <String>[];
    await t.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ReviewInput(
            voice: voice,
            send: (s) async {
              sent.add(s);
            },
          ),
        ),
      ),
    );
    Future<void> tap(String text) async {
      await t.tap(find.text(text));
      await t.pumpAndSettle();
    }

    await tap('Speak');
    expect(find.textContaining('unavailable'), findsOneWidget);
    await t.enterText(find.byType(TextField), 'typed');
    await tap('Send');
    voice.allowed = true;
    await tap('Speak');
    await tap('Stop and review');
    expect(find.text('draft'), findsOneWidget);
    expect(sent, ['typed']);
    await t.enterText(find.byType(TextField), 'edited');
    await tap('Send');
    expect(sent, ['typed', 'edited']);
  });
}
