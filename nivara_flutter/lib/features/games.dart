part of '../app/app.dart';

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
          leading: photo([8, 4, 5, 1, 6, 3][i], size: 52),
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
  int get g => widget.game;
  final uncovered = <int>{};
  final input = TextEditingController();
  final watch = Stopwatch();
  final used = <int>{}, open = <int>{};
  List<Memory> deck = [], choicesList = [];
  int step = 0, hints = 0, hits = 0, tries = 0;
  bool paused = false,
      started = false,
      finished = false,
      hint = false,
      miss = false;
  late Demo m;
  int get total => g == 0 ? deck.length ~/ 2 : deck.length;
  @override
  void initState() {
    super.initState();
    m = context.model;
    prepare();
  }

  void prepare() {
    final data = m.repo.memories.where((x) => x.included).toList();
    if (g == 1) {
      final dated = data.where((e) => validDate(e.date)).toList()
        ..sort((a, b) => a.date.compareTo(b.date));
      deck = {for (final x in dated) x.date: x}.values.take(4).toList();
    } else {
      final source = data.where(
        (e) => g == 3
            ? e.kind == 'People'
            : (g == 4 || g == 2)
            ? e.kind != 'People'
            : true,
      );
      final unique = <Object, Memory>{};
      for (final x in source) {
        unique.putIfAbsent(x.bytes ?? x.pic, () => x);
      }
      deck = unique.values.take(3).toList();
      if (g == 0) deck = [...deck, ...deck]..shuffle();
    }
    choicesList = deck.toList()..shuffle();
  }

  void record(bool done) {
    if (!started || finished) return;
    watch.stop();
    final score = (
      game: g,
      completed: done,
      hints: hints,
      attempts: tries,
      hits: hits,
      seconds: watch.elapsedMilliseconds / 1000 / max(1, tries),
      at: DateTime.now(),
    );
    m.repo.scores.add(score);
    if (done) m.change();
  }

  @override
  void dispose() {
    record(false);
    input.dispose();
    super.dispose();
  }

  void answer(bool ok) {
    setState(() {
      tries++;
      miss = !ok;
      if (!ok) return;
      hits++;
      step++;
      uncovered.clear();
      hint = false;
      input.clear();
      if (step == total) {
        record(true);
        finished = true;
      } else if (g != 1) {
        choicesList.shuffle();
      }
    });
  }

  void flip(int i) {
    if (open.length == 2 || used.contains(i) || open.contains(i)) return;
    setState(() => open.add(i));
    if (open.length == 2) {
      final ok = deck[open.first] == deck[i];
      if (ok) {
        used.addAll(open);
        open.clear();
      }
      answer(ok);
    }
  }

  @override
  Widget build(BuildContext c) {
    if (total < 2) {
      return screen(c, games[g], [
        Text(c.tr('Add more eligible memories.')),
        gap,
        button(c, 'Memories', () => c.go('/hub/1')),
      ]);
    }
    if (!started) {
      return screen(c, games[g], [
        photo(deck.first.pic, memory: deck.first, height: 240),
        gap,
        title(c, instructions[g]),
        gap,
        Text(c.tr('Take your time.')),
        gap,
        button(
          c,
          'Play',
          () => setState(() {
            started = true;
            watch.start();
          }),
          icon: Icons.play_arrow,
        ),
      ]);
    }
    if (finished) {
      return screen(c, games[g], [
        const Icon(Icons.local_florist, size: 100, color: gold),
        title(c, 'Well done!'),
        gap,
        Text('$step / $total · ${c.tr("Hints")} $hints'),
        gap,
        button(
          c,
          'Play again',
          () => c.pushReplacement('/game/$g'),
          icon: Icons.replay,
        ),
        button(
          c,
          'Games',
          () => c.go('/hub/3'),
          quiet: true,
          icon: Icons.extension,
        ),
      ]);
    }
    if (paused) {
      return screen(c, 'Pause', [
        title(c, 'Take a break.'),
        gap,
        button(
          c,
          'Resume',
          () => setState(() {
            paused = false;
            watch.start();
          }),
          icon: Icons.play_arrow,
        ),
        button(c, 'Exit', () => c.pop(), quiet: true, icon: Icons.close),
      ]);
    }
    final target = deck[step];
    final label = c.tr(target.name);
    return screen(
      c,
      games[g],
      [
        Text('$step / $total'),
        gap,
        LinearProgressIndicator(value: step / total),
        gap,
        title(c, instructions[g], size: 23),
        gap,
        if (g == 0) ...[
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            childAspectRatio: 1.35,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            children: [
              for (final (i, x) in deck.indexed)
                Semantics(
                  button: true,
                  label: '${c.tr("Photo")} ${i + 1}',
                  child: InkWell(
                    onTap: () => flip(i),
                    child: used.contains(i) || open.contains(i) || hint
                        ? photo(x.pic, memory: x, label: c.tr(x.name))
                        : Container(
                            decoration: BoxDecoration(
                              color: forest,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(
                              Icons.spa_outlined,
                              size: 42,
                              color: ivory,
                            ),
                          ),
                  ),
                ),
            ],
          ),
          if (open.length == 2)
            button(
              c,
              'Try again',
              () => setState(() {
                open.clear();
                miss = false;
                hint = false;
              }),
              icon: Icons.refresh,
            ),
        ] else if (g == 1) ...[
          for (final x in choicesList.where(
            (e) => !deck.take(step).contains(e),
          ))
            row(
              c,
              x.name,
              Icons.history,
              () => answer(x == target),
              sub: x.date,
              leading: photo(x.pic, memory: x, size: 50),
            ),
        ] else if (g == 4) ...[
          title(c, label),
          gap,
          for (final x in choicesList)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GestureDetector(
                onTap: () => answer(x == target),
                child: photo(
                  x.pic,
                  height: 104,
                  memory: x,
                  label: c.tr(x.name),
                ),
              ),
            ),
        ] else ...[
          if (g == 2)
            Stack(
              children: [
                photo(target.pic, memory: target, height: 210),
                if (!hint)
                  Positioned.fill(
                    child: Row(
                      children: [
                        for (int i = 0; i < 4; i++)
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(() => uncovered.add(i)),
                              child: ColoredBox(
                                color: i != 1 && !uncovered.contains(i)
                                    ? forest
                                    : Colors.transparent,
                                child: const SizedBox.expand(),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            )
          else
            photo(target.pic, memory: target, height: 210),
          gap,
          if (g == 5) ...[
            field(c, 'Name', input),
            button(
              c,
              'Check',
              () => answer(
                [label, target.name].any(
                  (x) => x.toLowerCase() == input.text.trim().toLowerCase(),
                ),
              ),
              icon: Icons.check,
            ),
            button(
              c,
              'Voice',
              () async {
                final result = await c.push<String>('/voice', extra: label);
                if (result != null) input.text = result;
              },
              quiet: true,
              icon: Icons.mic,
            ),
          ] else
            for (final x in choicesList)
              button(
                c,
                x.name,
                () => answer(x == target),
                quiet: true,
                icon: Icons.circle_outlined,
              ),
        ],
        if (miss) Text(c.tr('Try again'), textAlign: TextAlign.center),
        if (hint && g != 0)
          Text(
            '${c.tr("Hint")} · ${g == 3
                ? c.tr(target.relation)
                : g == 1
                ? target.date
                : label}',
            textAlign: TextAlign.center,
          ),
        button(
          c,
          hint ? 'Hide' : 'Hint',
          () => setState(() {
            hint = !hint;
            if (hint) hints++;
          }),
          icon: Icons.lightbulb_outline,
          quiet: true,
        ),
      ],
      actions: [
        IconButton(
          tooltip: c.tr('Pause'),
          onPressed: () => setState(() {
            paused = true;
            watch.stop();
          }),
          icon: const Icon(Icons.pause_circle_outline),
        ),
      ],
    );
  }
}
