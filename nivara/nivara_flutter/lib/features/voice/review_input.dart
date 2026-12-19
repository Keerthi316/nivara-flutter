// Match the generated Serverpod app's Material import.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

abstract interface class VoicePort {
  Future<bool> permission();
  Future<void> record();
  Future<String> transcribe();
  Future<void> play(String replyId);
  Future<void> cancel();
}

class ReviewInput extends StatefulWidget {
  final VoicePort? voice;
  final String? replyId;
  final Future<void> Function(String) send;
  const ReviewInput({super.key, this.voice, this.replyId, required this.send});
  @override
  State<ReviewInput> createState() => _ReviewState();
}

class _ReviewState extends State<ReviewInput> {
  final editor = TextEditingController();
  int generation = 0;
  String status = '';
  bool recording = false, busy = false, sending = false;
  Future<void> run(Future<void> Function() work) async {
    final id = ++generation;
    setState(() {
      busy = true;
      status = '';
    });
    try {
      await work();
    } catch (_) {
      if (mounted && id == generation) {
        recording = false;
        status = 'Unavailable. You can type or retry.';
      }
    } finally {
      if (mounted && id == generation) {
        setState(() {
          busy = false;
          sending = false;
        });
      }
    }
  }

  Future<void> capture() async {
    final id = generation;
    final port = widget.voice!;
    if (recording) {
      recording = false;
      final text = await port.transcribe();
      if (mounted && id == generation) {
        editor.text = text;
        status = 'Review before sending';
      }
    } else {
      final granted = await port.permission();
      if (!mounted || id != generation) return;
      if (!granted) {
        status = 'Microphone unavailable. You can type.';
        return;
      }
      await port.record();
      if (mounted && id == generation) recording = true;
    }
  }

  @override
  void dispose() {
    generation++;
    widget.voice?.cancel().catchError((Object _) {});
    editor.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      TextField(
        controller: editor,
        enabled: !busy && !recording,
        decoration: const InputDecoration(
          labelText: 'Type or edit your response',
        ),
      ),
      if (status.isNotEmpty) Text(status),
      Wrap(
        children: [
          if (widget.voice != null) ...[
            TextButton(
              onPressed: busy ? null : () => run(capture),
              child: Text(recording ? 'Stop and review' : 'Speak'),
            ),
            if (widget.replyId != null)
              TextButton(
                onPressed: busy || recording
                    ? null
                    : () => run(() => widget.voice!.play(widget.replyId!)),
                child: const Text('Listen'),
              ),
            if ((busy || recording) && !sending)
              TextButton(
                onPressed: () {
                  recording = false;
                  run(widget.voice!.cancel);
                },
                child: const Text('Cancel'),
              ),
          ],
          FilledButton(
            onPressed: busy || recording
                ? null
                : () {
                    final text = editor.text.trim();
                    if (text.isEmpty) return;
                    sending = true;
                    run(() async {
                      await widget.send(text);
                      if (mounted) editor.clear();
                    });
                  },
            child: const Text('Send'),
          ),
        ],
      ),
    ],
  );
}
