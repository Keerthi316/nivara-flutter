import 'dart:convert';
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

  Widget card(String value, bool timeline) {
    final data = jsonDecode(value) as Map;
    final photo = data['photo'] as String?;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (photo != null)
          SizedBox.square(
            dimension: timeline ? 108 : 64,
            child: widget.media(photo),
          )
        else if (data['name'].toString().toLowerCase() == 'watering can')
          const CustomPaint(size: Size(74, 56), painter: _WateringCan())
        else
          Text(data['icon'] as String, style: const TextStyle(fontSize: 36)),
        Text(data['name'] as String, textAlign: TextAlign.center),
        if (timeline) ...[
          Text(
            data['date'] as String,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          if (data['detail'] != '') Text(data['detail'] as String),
        ],
      ],
    );
  }

  Widget button(String label, String action) =>
      OutlinedButton(onPressed: () => move(action), child: Text(label));
  @override
  Widget build(BuildContext context) {
    final v = widget.view;
    final choices = (v['choices'] as List?)?.cast<String>() ?? [];
    final pairs = widget.game == 'pairs', timeline = widget.game == 'timeline';
    final shown = (v['shown'] as List?)?.length == 2;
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
              else if (done) ...[
                if (pairs)
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final x in choices)
                        SizedBox(width: 96, child: card(x, false)),
                    ],
                  ),
                button('Finish', 'finish'),
              ] else if (paused)
                button('Resume', 'resume')
              else ...[
                if (v['media'] case final String id)
                  SizedBox(height: 220, child: widget.media(id)),
                if (v['hint'] != null) Text(v['hint'].toString()),
                if (shown)
                  const Text(
                    'Almost! Look at both cards, then try another pair.',
                  ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final (i, x) in choices.indexed)
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.all(6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          backgroundColor:
                              selected.contains(i) ||
                                  (v['used'] as List).contains(i)
                              ? Theme.of(context).colorScheme.secondaryContainer
                              : pairs && x.isEmpty
                              ? Theme.of(context).colorScheme.primaryContainer
                              : null,
                          disabledForegroundColor: Theme.of(
                            context,
                          ).colorScheme.onSurface,
                        ),
                        onPressed:
                            v['preview'] == true ||
                                shown ||
                                (v['used'] as List).contains(i) ||
                                (v['shown'] as List).contains(i)
                            ? null
                            : () {
                                if (pairs || widget.game == 'recall') {
                                  selected
                                    ..clear()
                                    ..add(i);
                                  move(pairs ? 'flip' : 'answer');
                                } else {
                                  setState(() {
                                    if (!selected.remove(i)) {
                                      if (widget.game == 'family') {
                                        selected.clear();
                                      }
                                      selected.add(i);
                                    }
                                  });
                                }
                              },
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: pairs ? 104 : 52,
                            maxWidth: pairs
                                ? 86
                                : timeline
                                ? 200
                                : 230,
                            minWidth: pairs ? 80 : 86,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (selected.contains(i) && !pairs)
                                Text('#${selected.indexOf(i) + 1}'),
                              if (x.isEmpty)
                                Icon(
                                  Icons.local_florist_outlined,
                                  semanticLabel: 'Turn over card ${i + 1}',
                                  size: 32,
                                )
                              else if (pairs || timeline)
                                card(x, timeline)
                              else
                                Text(x, textAlign: TextAlign.center),
                              if ((v['used'] as List).contains(i))
                                const Icon(Icons.check_circle, size: 18),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
                if (widget.game == 'recall') ...[
                  if (widget.voice != null)
                    const Text(
                      'Optional voice controls use browser speech services, which may process audio or questions online.',
                    ),
                  ReviewInput(
                    key: ValueKey(v['index']),
                    voice: widget.voice,
                    replyId: v['prompt'] as String?,
                    send: (t) {
                      selected.clear();
                      return move('answer', t);
                    },
                  ),
                ] else if (v['preview'] == true)
                  button('Turn cards back over', 'begin')
                else if (shown)
                  button('Try again', 'hide')
                else if (!pairs &&
                    selected.length ==
                        (timeline
                            ? choices.length
                            : widget.game == 'scene'
                            ? (v['level'] == 1 ? 2 : 3)
                            : 1))
                  button('Check', 'answer'),
                Wrap(
                  children: [
                    if (v['canHint'] == true && !shown && v['preview'] != true)
                      button('Hint', 'hint'),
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

class _WateringCan extends CustomPainter {
  const _WateringCan();
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xff277864)
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawOval(const Rect.fromLTWH(4, 18, 24, 25), paint);
    canvas.drawOval(const Rect.fromLTWH(22, 6, 24, 23), paint);
    canvas.drawLine(const Offset(43, 42), const Offset(65, 17), paint);
    canvas.drawLine(const Offset(60, 13), const Offset(70, 21), paint);
    paint.style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(15, 17, 36, 34),
        const Radius.circular(6),
      ),
      paint,
    );
    paint.color = const Color(0xffffda80);
    canvas.drawCircle(const Offset(33, 34), 6, paint);
  }

  @override
  bool shouldRepaint(_WateringCan oldDelegate) => false;
}
