import 'dart:js_interop';
import 'review_input.dart';

@JS('nivaraSpeech.available')
external bool get _available;
@JS('nivaraSpeech.start')
external void _start();
@JS('nivaraSpeech.stop')
external JSPromise<JSString> _stop();
@JS('nivaraSpeech.listen')
external void _listen(String question);
@JS('nivaraSpeech.cancel')
external void _cancel();

VoicePort createGameVoice() => _BrowserVoice();

class _BrowserVoice implements VoicePort {
  @override
  Future<bool> permission() async => _available;
  @override
  Future<void> record() async => _start();
  @override
  Future<String> transcribe() async {
    final value = (await _stop().toDart).toDart;
    if (value.isEmpty) throw StateError('No speech captured');
    return value;
  }

  @override
  Future<void> play(String replyId) async => _listen(replyId);
  @override
  Future<void> cancel() async => _cancel();
}
