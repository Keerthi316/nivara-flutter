part of '../app/app.dart';

class Album extends StatefulWidget {
  final bool embedded;
  final String? initial;
  const Album({super.key, this.embedded = false, this.initial});
  @override
  State<Album> createState() => _AlbumState();
}

class _AlbumState extends State<Album> {
  late String filter = widget.initial ?? 'All';
  String search = '';
  @override
  Widget build(BuildContext c) => Reactive((m) {
    final list = m.repo.memories.where(
      (x) =>
          (filter == 'All' || x.kind == filter) &&
          '${c.tr(x.name)} ${c.tr(x.story)}'.toLowerCase().contains(
            search.toLowerCase(),
          ),
    );
    final items = <Widget>[
      Wrap(
        spacing: 8,
        children: [
          button(
            c,
            'Family',
            () => setState(() => filter = 'People'),
            icon: Icons.people,
            quiet: true,
          ),
          button(
            c,
            'Music',
            () => c.push('/music'),
            icon: Icons.music_note,
            quiet: true,
          ),
          button(c, 'Add', () => c.push('/edit'), icon: Icons.add, quiet: true),
        ],
      ),
      if (m.caregiver)
        button(
          c,
          'Story intake',
          () => c.push('/intake'),
          icon: Icons.auto_awesome,
        ),
      gap,
      TextField(
        decoration: InputDecoration(
          prefixIcon: const Icon(Icons.search),
          labelText: c.tr('Search'),
        ),
        onChanged: (v) => setState(() => search = v.trim()),
      ),
      gap,
      choices(
        c,
        ['All', ...categories],
        filter,
        (x) => setState(() => filter = x),
      ),
      gap,
      if (list.isEmpty) Text(c.tr('Nothing here yet')),
      LayoutBuilder(
        builder: (ctx, b) {
          final n = b.maxWidth > 580
              ? 3
              : b.maxWidth > 320 && MediaQuery.textScalerOf(c).scale(16) < 20
              ? 2
              : 1;
          return Wrap(
            spacing: 12,
            runSpacing: 16,
            children: [
              for (final e in list)
                SizedBox(
                  width: (b.maxWidth - 12 * (n - 1)) / n,
                  child: Material(
                    borderRadius: BorderRadius.circular(22),
                    clipBehavior: Clip.antiAlias,
                    color: c.colors.surface,
                    child: InkWell(
                      onTap: () => c.push('/memory', extra: e),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          photo(e.pic, height: 155, memory: e),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                title(c, e.name, size: 20),
                                Text(
                                  c.tr(
                                    e.relation.isEmpty ? e.kind : e.relation,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    ];
    return widget.embedded ? body(items) : screen(c, 'Memories', items);
  });
}

class MemoryPage extends StatelessWidget {
  final Memory memory;
  const MemoryPage(this.memory, {super.key});
  @override
  Widget build(BuildContext c) => Reactive((m) {
    final e = memory;
    return screen(c, e.kind, [
      InteractiveViewer(
        maxScale: 4,
        child: photo(
          e.pic,
          memory: e,
          height: MediaQuery.sizeOf(c).width.clamp(200, 390).toDouble(),
          label: c.tr(e.name),
        ),
      ),
      gap,
      title(c, e.name),
      if (e.relation.isNotEmpty) Text(c.tr(e.relation)),
      if (e.date.isNotEmpty) Text(e.date),
      gap,
      Text(c.tr(e.story), style: Theme.of(c).textTheme.bodyLarge),
      gap,
      if (e.audio != null)
        button(
          c,
          'Music',
          () => c.push('/music', extra: e.audio),
          icon: Icons.play_arrow,
        ),
      gap,
      button(c, 'Edit', () => c.push('/edit', extra: e), icon: Icons.edit),
      button(
        c,
        'Delete',
        () async {
          if (await confirm(c, 'Delete?') && c.mounted) {
            m.change(() => m.repo.memories.remove(e));
            c.pop();
          }
        },
        icon: Icons.delete_outline,
        quiet: true,
      ),
    ]);
  });
}

Future<Uint8List?> pickPhoto(BuildContext c) async {
  try {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1200,
      maxHeight: 1200,
      requestFullMetadata: false,
    );
    return await file?.readAsBytes();
  } catch (_) {
    if (c.mounted) toast(c, 'Photo unavailable');
    return null;
  }
}

class Editor extends StatefulWidget {
  final Object? original;
  const Editor(this.original, {super.key});
  @override
  State<Editor> createState() => _EditorState();
}

class _EditorState extends State<Editor> {
  final form = GlobalKey<FormState>();
  late final old = widget.original is Draft
      ? (widget.original as Draft).memory
      : widget.original as Memory?;
  late final fields = [
    for (final text in [old?.name, old?.story, old?.relation, old?.date])
      TextEditingController(text: text),
  ];
  late String kind = old?.kind ?? 'People';
  late int pic = old?.pic ?? 0;
  late Uint8List? bytes = old?.bytes;
  late int? audio = old?.audio;
  late bool included = old?.included ?? false;
  @override
  void dispose() {
    for (final f in fields) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext c) => screen(c, old == null ? 'Add' : 'Edit', [
    photo(pic, memory: Memory('', '', pic, '', bytes: bytes)),
    gap,
    Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (int i = 0; i < 9; i++)
          Semantics(
            button: true,
            label: '${c.tr("Photo")} ${i + 1}',
            child: GestureDetector(
              onTap: () => setState(() {
                bytes = null;
                pic = i;
              }),
              child: photo(i, size: 52),
            ),
          ),
      ],
    ),
    button(
      c,
      'Photo',
      () async {
        final x = await pickPhoto(c);
        if (x != null && mounted) setState(() => bytes = x);
      },
      icon: Icons.photo_library,
      quiet: true,
    ),
    choices(c, categories, kind, (x) => setState(() => kind = x)),
    gap,
    Form(
      key: form,
      child: Column(
        children: [
          field(c, 'Name', fields[0]),
          field(c, 'Story', fields[1], lines: 3, required: false),
          if (kind == 'People')
            field(c, 'Relationship', fields[2], required: false),
          if (kind == 'Stories')
            field(
              c,
              'Date',
              fields[3],
              required: false,
              validate: (x) => x.isEmpty || validDate(x) ? null : 'YYYY-MM-DD',
            ),
        ],
      ),
    ),
    Text(c.tr('Audio')),
    choices(
      c,
      ['None', ...tracks],
      audio == null ? 'None' : tracks[audio!],
      (x) => setState(() => audio = x == 'None' ? null : tracks.indexOf(x)),
    ),
    SwitchListTile(
      title: Text(c.tr('Include in games')),
      value: included,
      onChanged: (x) => setState(() => included = x),
    ),
    button(c, 'Save', () {
      if (!form.currentState!.validate()) return;
      final e = old ?? Memory('', '', 0, '');
      e
        ..kind = kind
        ..name = fields.first.text.trim()
        ..story = fields[1].text.trim()
        ..relation = kind == 'People' ? fields[2].text.trim() : ''
        ..date = kind == 'Stories' ? fields[3].text.trim() : ''
        ..included = included
        ..audio = audio
        ..pic = pic
        ..bytes = bytes;
      if (old == null) c.model.repo.memories.add(e);
      c.model.change();
      c.pop();
    }, icon: Icons.check),
  ]);
}

bool validDate(String x) =>
    DateTime.tryParse(x)?.toIso8601String().split('T').first == x;

class Intake extends StatefulWidget {
  const Intake({super.key});
  @override
  State<Intake> createState() => _IntakeState();
}

class _IntakeState extends State<Intake> {
  final fields = List.generate(6, (_) => TextEditingController());
  final form = GlobalKey<FormState>();
  Uint8List? bytes;
  bool review = false;
  @override
  void dispose() {
    for (final f in fields) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext c) => Reactive((m) {
    final drafts = m.repo.drafts;
    return screen(c, 'Story intake', [
      Text(c.tr('Demo AI · review each suggestion.')),
      gap,
      if (!review) ...[
        Form(
          key: form,
          child: Column(
            children: [
              for (final (i, k) in [
                'Story',
                'Family',
                'Relationship',
                'Date',
                'Interests',
                'Places',
              ].indexed)
                field(
                  c,
                  k,
                  fields[i],
                  required: i == 0,
                  lines: i == 0 ? 5 : 1,
                  validate: (x) =>
                      i != 3 || x.isEmpty || validDate(x) ? null : 'YYYY-MM-DD',
                ),
            ],
          ),
        ),
        if (bytes != null) Image.memory(bytes!, height: 150),
        button(
          c,
          'Photo',
          () async {
            final x = await pickPhoto(c);
            if (mounted) setState(() => bytes = x);
          },
          quiet: true,
          icon: Icons.photo,
        ),
        button(c, 'Review', () {
          if (!form.currentState!.validate()) return;
          final v = fields.map((t) => t.text.trim()).toList();
          final sentences = v.first
              .split(RegExp(r'[.!?।\n]+'))
              .map((x) => x.trim())
              .where((x) => x.isNotEmpty);
          drafts.clear();
          for (final s in sentences) {
            final type =
                RegExp(
                  r'\b(keys|cup|radio|watch|glasses)\b',
                  caseSensitive: false,
                ).hasMatch(s)
                ? 'Things'
                : 'Stories';
            drafts.add(
              Draft(
                Memory(
                  s.split(' ').take(5).join(' '),
                  type,
                  type == 'Things' ? 6 : 7,
                  s,
                  date: v[3],
                  included: false,
                  bytes: bytes,
                ),
                s,
              ),
            );
          }
          if (v[1].isNotEmpty) {
            drafts.add(
              Draft(
                Memory(
                  v[1],
                  'People',
                  1,
                  v[0],
                  relation: v[2],
                  included: false,
                ),
                '${v[1]} ${v[2]}',
              ),
            );
          }
          if (v[4].isNotEmpty) {
            drafts.add(
              Draft(Memory(v[4], 'Stories', 8, v[0], included: false), v[4]),
            );
          }
          if (v[5].isNotEmpty) {
            drafts.add(
              Draft(Memory(v[5], 'Places', 4, v[0], included: false), v[5]),
            );
          }
          if (drafts.isEmpty) {
            toast(c, 'Required');
            return;
          }
          setState(() => review = true);
        }),
      ] else ...[
        for (final d in drafts) ...[
          panel(c, [
            Text('${c.tr(d.memory.kind)} • ${c.tr(d.status)}'),
            title(c, d.memory.name, size: 21),
            Text('“${d.quote}”'),
            if (d.status == 'Pending') ...[
              Text(c.tr('Uncertain · please check')),
              if (m.repo.memories.any(
                    (e) => e.name.toLowerCase() == d.memory.name.toLowerCase(),
                  ) ||
                  drafts.any(
                    (x) =>
                        x != d &&
                        x.memory.name.toLowerCase() ==
                            d.memory.name.toLowerCase(),
                  ))
                Text(c.tr('Possible duplicate')),
              button(
                c,
                'Edit',
                () => c.push('/edit', extra: d),
                quiet: true,
                icon: Icons.edit,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(c.tr('Include in games')),
                value: d.memory.included,
                onChanged: (value) => setState(() => d.memory.included = value),
              ),
              button(c, 'Approve', () => m.decide(d, true), icon: Icons.check),
              button(
                c,
                'Reject',
                () => m.decide(d, false),
                icon: Icons.close,
                quiet: true,
              ),
            ],
          ]),
          gap,
        ],
        button(
          c,
          'Back',
          () => setState(() => review = false),
          icon: Icons.arrow_back,
        ),
      ],
    ]);
  });
}

class Music extends StatefulWidget {
  final int start;
  const Music(this.start, {super.key});
  @override
  State<Music> createState() => _MusicState();
}

class _MusicState extends State<Music> {
  late int index = widget.start;
  final player = AudioPlayer();
  Duration position = Duration.zero;
  bool playing = false;
  @override
  void initState() {
    super.initState();
    player.onPositionChanged.listen((p) {
      if (mounted) setState(() => position = p);
    });
    player.onPlayerStateChanged.listen((s) {
      if (mounted) setState(() => playing = s == PlayerState.playing);
    });
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  Future<void> play(int i) async {
    try {
      if (i != index) {
        await player.stop();
        if (!mounted) return;
        setState(() {
          index = i;
          position = Duration.zero;
        });
      }
      if (player.state == PlayerState.playing) {
        await player.pause();
      } else if (player.state == PlayerState.paused) {
        await player.resume();
      } else {
        await player.play(AssetSource('$index.wav'));
      }
    } catch (_) {
      if (mounted) toast(context, 'Unavailable');
    }
  }

  @override
  Widget build(BuildContext c) => Reactive(
    (m) => screen(c, 'My music', [
      photo(index == 0 ? 5 : 4, height: 250),
      gap,
      title(c, tracks[index]),
      gap,
      LinearProgressIndicator(
        value: (position.inMilliseconds / 24000).clamp(0, 1),
      ),
      Text('${position.inSeconds} / 24 s'),
      gap,
      button(
        c,
        playing ? 'Pause' : 'Play',
        () => play(index),
        icon: playing ? Icons.pause : Icons.play_arrow,
      ),
      gap,
      for (final (i, t) in tracks.indexed)
        row(
          c,
          t,
          Icons.music_note,
          () => play(i),
          leading: photo(i == 0 ? 5 : 4, size: 50),
          end: IconButton(
            tooltip: c.tr('Favourite'),
            icon: Icon(
              m.repo.favourites.contains(i)
                  ? Icons.favorite
                  : Icons.favorite_border,
            ),
            onPressed: () => m.change(() {
              if (!m.repo.favourites.remove(i)) m.repo.favourites.add(i);
            }),
          ),
        ),
    ]),
  );
}
