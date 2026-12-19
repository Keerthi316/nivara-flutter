part of '../app/app.dart';

class Chat extends StatefulWidget {
  const Chat({super.key});
  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final input = TextEditingController();
  bool busy = false;
  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  Future<void> send() async {
    final text = input.text.trim();
    if (text.isEmpty || busy) return;
    final repo = context.model.repo;
    setState(() {
      busy = true;
      repo.chat.add((mine: true, text: text));
      input.clear();
    });
    final m = context.model;
    try {
      final response = await (m.caregiver
          ? client.companion.ask(m.id, null, text)
          : m.device.ask(m.id, text));
      repo.chat.add((mine: false, text: response));
    } catch (e) {
      if (mounted) {
        input.text = text;
        toast(context, problem(e));
      }
    }
    if (mounted) setState(() => busy = false);
  }

  @override
  Widget build(BuildContext c) {
    final chat = c.model.repo.chat;
    return Scaffold(
      appBar: AppBar(title: Text(c.tr('Assistant'))),
      body: SafeArea(
        child: Column(
          children: [
            const Text('Memory lookup · verified records only'),
            Expanded(
              child: ListView(
                reverse: true,
                padding: const EdgeInsets.all(16),
                children: [
                  if (busy) const LinearProgressIndicator(),
                  if (chat.isEmpty) Center(child: title(c, 'How are you?')),
                  for (final x in chat.reversed)
                    Align(
                      alignment: x.mine
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.sizeOf(c).width * .76,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          color: x.mine ? forest : c.colors.surface,
                        ),
                        child: Text(
                          x.mine ? x.text : c.tr(x.text),
                          style: TextStyle(
                            color: x.mine ? Colors.white : c.colors.onSurface,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  IconButton(
                    tooltip: c.tr('Voice'),
                    onPressed: () async {
                      final r = await c.push<String>('/voice');
                      if (mounted && r != null) input.text = r;
                    },
                    icon: const Icon(Icons.mic),
                  ),
                  Expanded(
                    child: TextField(
                      controller: input,
                      decoration: InputDecoration(labelText: c.tr('Message')),
                      onSubmitted: (_) => send(),
                    ),
                  ),
                  IconButton.filled(
                    tooltip: c.tr('Send'),
                    onPressed: busy ? null : send,
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Voice extends StatefulWidget {
  const Voice({super.key});
  @override
  State<Voice> createState() => _VoiceState();
}

class _VoiceState extends State<Voice> {
  Timer? timer;
  int state = 0;
  void stage(int i) {
    timer?.cancel();
    setState(() => state = i);
    if (i >= 1 && i <= 3) {
      timer = Timer(const Duration(milliseconds: 1800), () => stage(i + 1));
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext c) {
    final sample = GoRouterState.of(c).extra as String? ?? c.tr('My memories');
    final active = state > 0 && state < 4;
    return screen(c, 'Voice', [
      demoLabel(c),
      Text(c.tr('Simulation · microphone off'), textAlign: TextAlign.center),
      gap,
      Center(
        child: Semantics(
          liveRegion: true,
          child: title(
            c,
            [
              'Voice',
              'Listening',
              'Processing',
              'Speaking',
              'Review',
              'Unavailable',
            ][state],
          ),
        ),
      ),
      gap,
      Center(
        child: SizedBox.square(
          dimension: 170,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (active && !c.model.reduced)
                const CircularProgressIndicator(strokeWidth: 6),
              Padding(
                padding: const EdgeInsets.all(14),
                child: IconButton.filled(
                  tooltip: c.tr(active ? 'Stop' : 'Voice'),
                  onPressed: () => stage(active ? 0 : 1),
                  icon: Icon(active ? Icons.stop : Icons.mic, size: 72),
                ),
              ),
            ],
          ),
        ),
      ),
      gap,
      if (state == 4) ...[
        Text(sample, textAlign: TextAlign.center),
        gap,
        button(c, 'Use text', () => c.pop(sample)),
      ],
      button(
        c,
        active ? 'Stop' : 'Try again',
        () => stage(active ? 0 : 1),
        icon: active ? Icons.stop : Icons.replay,
        quiet: true,
      ),
      if (!active)
        button(
          c,
          'Simulate error',
          () => stage(5),
          quiet: true,
          icon: Icons.error_outline,
        ),
    ]);
  }
}
