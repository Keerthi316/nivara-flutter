// Match the generated Serverpod app's Material import.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../voice/review_input.dart';

typedef Move =
    Future<void> Function(
      int revision,
      String action,
      List<int> choices,
      String text,
    );

/// Parent supplies the latest server view and a private media renderer.
/// Key by session ID. Restart must close the previous session first.
class RoundPanel extends StatefulWidget {
  final String game;
  final Map<String, Object?> view;
  final Move send;
  final Widget Function(String) media;
  final VoidCallback restart, onClosed;
  final VoicePort? voice;
  const RoundPanel({
    super.key,
    required this.game,
    required this.view,
    required this.send,
    required this.media,
    required this.restart,
    required this.onClosed,
    this.voice,
  });
  @override
  State<RoundPanel> createState() => _RoundState();
}

class _RoundState extends State<RoundPanel> {
  final selected = <int>[];
  bool busy = false;
  String error = '';
  @override
  void didUpdateWidget(RoundPanel old) {
    super.didUpdateWidget(old);
    if (old.view['revision'] != widget.view['revision']) selected.clear();
    if (old.view['closed'] != true && widget.view['closed'] == true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) widget.onClosed();
      });
    }
  }

  Future<void> move(String action, [String text = '']) async {
    if (busy) return;
    setState(() {
      busy = true;
      error = '';
    });
    try {
      await widget.send(
        widget.view['revision'] as int,
        action,
        selected.toList(),
        text,
      );
    } catch (_) {
      if (mounted) setState(() => error = 'Could not update. Please retry.');
      if (text.isNotEmpty) rethrow;
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Widget button(String label, String action) =>
      OutlinedButton(onPressed: () => move(action), child: Text(label));
  @override
  Widget build(BuildContext context) {
    final v = widget.view;
    final choices = (v['choices'] as List?)?.cast<String>() ?? [];
    final pairs = widget.game == 'pairs', timeline = widget.game == 'timeline';
    final covered = v['covered'] as int? ?? 0;
    final shown = (v['shown'] as List?)?.isNotEmpty ?? false;
    final paused = v['paused'] == true,
        done = v['done'] == true,
        closed = v['closed'] == true;
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: AbsorbPointer(
        absorbing: busy,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              (v['reason'] ??
                      v['prompt'] ??
                      (paused
                          ? 'Paused'
                          : done
                          ? 'Well done!'
                          : 'Session ended'))
                  .toString(),
              style: TextStyle(
                fontFamily: 'PlayfairDisplay',
                fontSize: 26,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            if (error.isNotEmpty) Text(error),
            if (v['mode'] != null) Text(v['mode'].toString()),
            if (v['reason'] == null) ...[
              if (closed)
                TextButton(
                  onPressed: widget.restart,
                  child: const Text('Restart'),
                )
              else if (done)
                button('Finish', 'finish')
              else if (paused)
                button('Resume', 'resume')
              else ...[
                if (v['media'] case final String id)
                  SizedBox(
                    height: 220,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        widget.media(id),
                        if (covered > 0)
                          Column(
                            children: [
                              for (var r = 0; r < 3; r++)
                                Expanded(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      for (var c = 0; c < 3; c++)
                                        Expanded(
                                          child: ColoredBox(
                                            color: (3 * r + c) * 5 % 9 < covered
                                                ? const Color(0xffd4a23a)
                                                : Colors.transparent,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                      ],
                    ),
                  ),
                if (v['hint'] != null) Text(v['hint'].toString()),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final (i, x) in choices.indexed)
                      OutlinedButton(
                        onPressed:
                            v['preview'] == true ||
                                shown ||
                                (v['used'] as List).contains(i)
                            ? null
                            : () => setState(() {
                                if (!selected.remove(i)) selected.add(i);
                              }),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (selected.contains(i))
                              Text('#${selected.toList().indexOf(i) + 1}'),
                            if (x.isEmpty)
                              const Icon(Icons.question_mark)
                            else if (pairs || timeline)
                              SizedBox.square(
                                dimension: 68,
                                child: widget.media(x),
                              )
                            else
                              Text(x),
                          ],
                        ),
                      ),
                  ],
                ),
                if (widget.game == 'recall')
                  ReviewInput(
                    voice: widget.voice,
                    send: (t) => move('answer', t),
                  )
                else if (v['preview'] == true)
                  button('Begin', 'begin')
                else if (shown)
                  button('Try again', 'hide')
                else if (selected.isNotEmpty)
                  button('Check', 'answer'),
                Wrap(
                  children: [
                    if (v['canHint'] == true && !shown) button('Hint', 'hint'),
                    if (!pairs) button('Skip', 'skip'),
                    button('Pause', 'pause'),
                  ],
                ),
              ],
              if (!closed && !done) button('Exit', 'abandon'),
            ],
          ],
        ),
      ),
    );
  }
}
