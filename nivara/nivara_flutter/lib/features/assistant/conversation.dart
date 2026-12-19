// Match the generated Serverpod app's Material import.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../voice/review_input.dart';

typedef Message = ({String text, bool mine, bool fallback, String id});

class ConversationPanel extends StatelessWidget {
  final List<Message> history;
  final Future<void> Function(String) send;
  final VoicePort? voice;
  final String threadId;
  const ConversationPanel({
    super.key,
    required this.threadId,
    required this.history,
    required this.send,
    this.voice,
  });
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Expanded(
        child: ListView(
          reverse: true,
          children: [
            for (final m in history.reversed)
              ListTile(
                title: Text(m.text),
                subtitle: Text(
                  m.mine
                      ? 'You'
                      : m.fallback
                      ? 'Assistant • fallback'
                      : 'Assistant',
                ),
              ),
          ],
        ),
      ),
      ReviewInput(
        key: ValueKey(threadId),
        send: send,
        voice: voice,
        replyId: history.where((m) => !m.mine).lastOrNull?.id,
      ),
    ],
  );
}
