part of '../app/app.dart';

const gameIcons = [
  Icons.grid_view_rounded,
  Icons.timeline,
  Icons.family_restroom,
  Icons.category,
  Icons.record_voice_over,
];
String difficulty(String code, int level) {
  final label = level <= 3
      ? ['Easy', 'Medium', 'Hard'][level - 1]
      : 'Level $level';
  return switch (code) {
    'pairs' => '$label · ${[3, 4, 6][level - 1]} pairs',
    'timeline' => '$label · ${[2, 3, 5][level - 1]} events',
    'recall' => [
      'Name a picture',
      'Find a belonging',
      'Places and relationships',
      'Remember a name',
      'Everyday activities',
    ][level - 1],
    _ => label,
  };
}

class Library extends StatelessWidget {
  const Library({super.key});
  @override
  Widget build(BuildContext c) => Reactive(
    (m) => body([
      for (final (i, g) in games.indexed)
        row(
          c,
          g,
          Icons.extension,
          () => c.push('/game/$i'),
          sub: instructions[i],
          leading: Icon(gameIcons[i], size: 40),
          end: IconButton(
            tooltip: c.tr('Favourite'),
            onPressed: () {
              m.favourite = i;
              m.save();
            },
            icon: Icon(
              i == m.favourite ? Icons.star : Icons.star_border,
              color: i == m.favourite ? gold : null,
            ),
          ),
        ),
      demoLabel(c),
    ]),
  );
}

class Play extends StatefulWidget {
  final int game;
  const Play(this.game, {super.key});
  @override
  State<Play> createState() => _PlayState();
}

class _PlayState extends State<Play> {
  PlayView? round;
  late final speech = createGameVoice();
  @override
  void dispose() {
    speech?.cancel();
    super.dispose();
  }

  late final m = context.model;
  late Future<List<Difficulty>> library = m.device.library();
  bool busy = false;
  String? error;
  int get g => widget.game;
  Future<void> start(Difficulty d) async {
    if (busy) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      round = await m.device.start(d, m.language);
    } catch (e) {
      error = problem(e);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> send(
    int revision,
    String action,
    List<int> picks,
    String text,
  ) async {
    final current = round!;
    if (revision != current.revision || busy) return;
    busy = true;
    try {
      final key = jsonEncode([revision, action, picks, text]);
      final next = await m.device.move(current, key, action, picks, text);
      if (mounted) setState(() => round = next);
    } on CareError catch (e) {
      if (e.code == 'stale') {
        final latest = await m.device.move(
          current,
          'refresh',
          'refresh',
          [],
          '',
        );
        if (mounted) setState(() => round = latest);
      } else {
        if (mounted) setState(() => error = problem(e));
        rethrow;
      }
    } finally {
      busy = false;
    }
  }

  @override
  Widget build(BuildContext c) {
    final v = round;
    if (v == null) {
      return screen(c, games[g], [
        Icon(gameIcons[g], size: 72, color: c.colors.primary),
        gap,
        title(c, instructions[g]),
        gap,
        Text(c.tr('Take your time.')),
        TextButton.icon(
          onPressed: busy
              ? null
              : () => setState(() => library = m.device.library()),
          icon: const Icon(Icons.refresh),
          label: const Text('Refresh game levels'),
        ),
        gap,
        if (error != null) Text(error!),
        FutureBuilder<List<Difficulty>>(
          future: library,
          builder: (c, s) {
            if (s.hasError) return Text(problem(s.error!));
            if (!s.hasData || busy) return const LinearProgressIndicator();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final d in s.data!.where((x) => x.game == codes[g])) ...[
                  button(
                    c,
                    '${c.tr("Play")} · ${difficulty(d.game, d.level)}',
                    d.reason == null ? () => start(d) : null,
                    icon: Icons.play_arrow,
                  ),
                  if (d.reason != null) Text(d.reason!),
                  gap,
                ],
              ],
            );
          },
        ),
      ]);
    }
    if (v.closed) {
      return screen(c, games[g], [
        title(c, v.done ? 'Well done!' : 'Exit'),
        gap,
        button(c, 'Play again', () => setState(() => round = null)),
        button(c, 'Games', () => c.go('/hub/3'), quiet: true),
      ]);
    }
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (popped, _) async {
        if (popped || busy) return;
        if (error != null) {
          c.go('/hub/3');
          return;
        }
        if (await confirm(c, v.done ? 'Confirm' : 'Exit') && c.mounted) {
          await guarded(
            c,
            () => send(v.revision, v.done ? 'finish' : 'abandon', [], ''),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(c.tr(games[g]))),
        body: SafeArea(
          child: Column(
            children: [
              if (error != null) Text(error!),
              Text('${min(v.index + 1, v.total)} / ${v.total}'),
              Expanded(
                child: RoundPanel(
                  key: ValueKey(v.key),
                  game: v.game,
                  voice: v.game == 'recall' ? speech : null,
                  view: v.toJson(),
                  send: send,
                  media: (id) => id.startsWith('tune:')
                      ? Tune(int.parse(id.split(':').last))
                      : PrivatePhoto(int.parse(id)),
                  restart: () => setState(() => round = null),
                  onClosed: () {},
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Tune extends StatefulWidget {
  final int id;
  const Tune(this.id, {super.key});
  @override
  State<Tune> createState() => _TuneState();
}

class _TuneState extends State<Tune> {
  final player = AudioPlayer();
  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext c) => Center(
    child: button(
      c,
      'Play',
      () => guarded(c, () async {
        final pcm = await c.model.device.tune(widget.id);
        final size = pcm.lengthInBytes;
        final wav = ByteData(44 + size);
        for (final e in {0: 'RIFF', 8: 'WAVEfmt ', 36: 'data'}.entries) {
          wav.buffer.asUint8List().setAll(e.key, e.value.codeUnits);
        }
        for (final e in {
          4: size + 36,
          16: 16,
          24: 16000,
          28: 32000,
          40: size,
        }.entries) {
          wav.setUint32(e.key, e.value, Endian.little);
        }
        for (final e in {20: 1, 22: 1, 32: 2, 34: 16}.entries) {
          wav.setUint16(e.key, e.value, Endian.little);
        }
        wav.buffer.asUint8List().setAll(44, Uint8List.sublistView(pcm));
        if (mounted) {
          await player.play(
            BytesSource(wav.buffer.asUint8List(), mimeType: 'audio/wav'),
          );
        }
      }),
      icon: Icons.music_note,
    ),
  );
}
