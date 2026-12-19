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
          if (m.caregiver)
            button(
              c,
              'Add',
              () => c.push('/edit'),
              icon: Icons.add,
              quiet: true,
            ),
        ],
      ),
      if (m.caregiver)
        button(
          c,
          'Story intake',
          () => c.push('/intake'),
          icon: Icons.auto_awesome,
        ),
      if (m.caregiver)
        button(
          c,
          'Bulk upload',
          () => c.push('/bulk-photos'),
          icon: Icons.add_photo_alternate_outlined,
          quiet: true,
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
      if (m.caregiver) ...[
        button(c, 'Edit', () async {
          final saved = await c.push<bool>('/edit', extra: e);
          if (saved == true && c.mounted) c.pop();
        }, icon: Icons.edit),
        button(
          c,
          'Archive',
          () async {
            if (await confirm(c, 'Delete?') && c.mounted) {
              await guarded(c, () async {
                await client.care.save(
                  e.record!.copyWith(archived: true),
                  m.profile!.version,
                );
                await m.reload();
              });
              if (!c.mounted) return;
              c.pop();
            }
          },
          icon: Icons.delete_outline,
          quiet: true,
        ),
      ],
    ]);
  });
}

Future<Uint8List?> pickPhoto(BuildContext c) async {
  try {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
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
  late final old = widget.original as Memory?;
  bool saving = false;
  late final location = TextEditingController(text: old?.record?.location);
  late final items = TextEditingController(text: old?.record?.items.join(", "));
  late final fields = [
    for (final text in [old?.name, old?.story, old?.relation, old?.date])
      TextEditingController(text: text),
  ];
  late String kind = old?.kind ?? 'People';
  late int pic = old?.pic ?? -1;
  late Uint8List? bytes = old?.bytes;
  late int? audio = old?.audio;
  late bool included = old?.included ?? false;
  @override
  void dispose() {
    location.dispose();
    items.dispose();
    for (final f in fields) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext c) => screen(c, old == null ? 'Add' : 'Edit', [
    photo(
      pic,
      memory: bytes == null ? old : Memory('', '', pic, '', bytes: bytes),
    ),
    gap,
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
    if (kind == 'Things')
      const Text(
        'Memory Match uses object photos. Choose an object alone, with no people in the picture.',
      ),
    if (kind == 'People')
      const Text(
        'For Family Member Recognition, add a portrait, name and relationship.',
      ),
    if (kind == 'Stories')
      const Text(
        'For Memory Timeline, add an event photo, description and full date.',
      ),
    if (kind == 'Interests' || kind == 'Routine')
      const Text(
        'For Match It, list the objects used for this activity. Check each item before enabling games.',
      ),
    gap,
    Form(
      key: form,
      child: Column(
        children: [
          field(c, 'Name', fields[0]),
          field(c, 'Story', fields[1], lines: 3, required: false),
          if (kind == 'People')
            field(c, 'Relationship', fields[2], required: false),
          if (kind == 'Stories' || kind == 'Things')
            field(c, 'Location', location, required: false),
          if (kind == 'Routine' || kind == 'Interests')
            field(c, 'Items (comma separated)', items, required: false),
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
    button(
      c,
      'Save',
      saving
          ? null
          : () async {
              if (!form.currentState!.validate()) return;
              final m = c.model;
              setState(() => saving = true);
              try {
                final entry = BookEntry(
                  id: old?.id,
                  patientId: m.id,
                  kind: memoryKinds[categories.indexOf(kind)],
                  name: fields[0].text.trim(),
                  detail: fields[1].text.trim(),
                  relationship: kind == 'People' ? fields[2].text.trim() : null,
                  date: kind == 'Stories' ? fields[3].text.trim() : null,
                  familiarName: old?.record?.familiarName,
                  location: location.text.trim(),
                  items: items.text
                      .split(',')
                      .map((x) => x.trim())
                      .where((x) => x.isNotEmpty)
                      .toList(),
                  links: old?.record?.links ?? [],
                  included: included,
                  sharing: old?.record?.sharing ?? false,
                  approvedBy: '',
                  archived: false,
                  audioTrack: audio,
                );
                final saved = await client.care.save(entry, m.profile!.version);
                if (bytes != null) {
                  try {
                    await client.care.photo(
                      m.id,
                      saved.id!,
                      'jpg',
                      ByteData.sublistView(bytes!),
                    );
                  } catch (_) {
                    if (c.mounted) {
                      toast(
                        c,
                        'Memory saved. Photo failed. Retry with a JPEG under 1 MiB.',
                      );
                    }
                  }
                }
                await m.reload();
                if (c.mounted) c.pop(true);
              } catch (e) {
                if (c.mounted) toast(c, problem(e));
              } finally {
                if (mounted) setState(() => saving = false);
              }
            },
      icon: Icons.check,
    ),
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
  final story = TextEditingController(), transcript = TextEditingController();
  StoryDraft? draft;
  bool consent = false, busy = false;
  final decisions = <int, Decision>{};
  final rejected = <int>{};
  bool get reviewing => draft?.candidates.isNotEmpty == true;

  void selectNew() {
    final seen = <String>{};
    setState(() {
      for (final (i, item) in draft!.candidates.indexed) {
        final name = (item.fields['name'] ?? '')
            .trim()
            .toLowerCase()
            .replaceAll(RegExp(r'\s+'), ' ');
        if (name.isEmpty ||
            rejected.contains(i) ||
            item.warnings.any(
              (w) =>
                  w.toLowerCase().contains('duplicate') ||
                  w.toLowerCase().contains('conflict'),
            ) ||
            !seen.add('${item.kind}/$name')) {
          continue;
        }
        decisions.putIfAbsent(
          i,
          () => Decision(
            index: i,
            fields: item.fields,
            items: item.items,
            included: true,
          ),
        );
      }
    });
  }

  Future<void> saveDraft() async {
    final current = draft!;
    final m = context.model;
    final selected = [
      for (final d in decisions.values)
        d.copyWith(
          fields: current.candidates[d.index].fields,
          items: current.candidates[d.index].items,
        ),
    ];
    final games = selected.where((d) => d.included).length;
    if (!await confirm(
          context,
          'Save ${selected.length} memories for ${m.name} and include $games in games?',
        ) ||
        !mounted) {
      return;
    }
    await client.care.approve(m.id, current.key, selected);
    if (!mounted) return;
    draft = null;
    decisions.clear();
    story.clear();
    transcript.clear();
    try {
      await m.reload();
    } catch (_) {
      if (mounted) {
        toast(context, 'Saved. Refresh Memories to see the updates.');
      }
      return;
    }
    if (!mounted) return;
    context.go('/hub/1');
    toast(
      context,
      'Saved ${selected.length} memories. $games included in games.',
    );
  }

  Widget controls(BuildContext c) => SafeArea(
    top: false,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (decisions.isEmpty)
            TextButton(
              onPressed: busy ? null : selectNew,
              child: const Text('Select new entries for games'),
            ),
          if (decisions.isNotEmpty)
            Text(
              '${decisions.length} selected · ${decisions.values.where((d) => d.included).length} for games',
            ),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: busy || decisions.isEmpty
                  ? null
                  : () => call(saveDraft),
              child: Text(
                busy ? 'Saving…' : 'Approve and save (${decisions.length})',
              ),
            ),
          ),
        ],
      ),
    ),
  );
  @override
  void dispose() {
    story.dispose();
    transcript.dispose();
    super.dispose();
  }

  Future<void> call(Future<void> Function() run) async {
    if (busy) return;
    setState(() => busy = true);
    await guarded(context, run);
    if (mounted) setState(() => busy = false);
  }

  @override
  Widget build(BuildContext c) {
    final m = c.model;
    return screen(c, reviewing ? 'Review memories' : 'Story intake', [
      if (!reviewing) ...[
        const Text(
          'Describe familiar people, events, belongings and everyday activities together. Mention specific objects, dates and places. Review the extracted details before enabling games.',
        ),
        field(c, 'Story', story, lines: 6),
        field(c, 'Edited transcript', transcript, lines: 2, required: false),
        CheckboxListTile(
          value: consent,
          title: const Text('Allow OpenRouter to process this text once'),
          subtitle: const Text(
            'Leave unchecked for local English review without sending text to OpenRouter.',
          ),
          onChanged: busy ? null : (x) => setState(() => consent = x == true),
        ),
        button(
          c,
          consent ? 'Review with OpenRouter' : 'Review locally',
          busy
              ? null
              : () => call(() async {
                  if (story.text.trim().isEmpty &&
                      transcript.text.trim().isEmpty) {
                    toast(c, 'Required');
                    return;
                  }
                  FocusScope.of(c).unfocus();
                  decisions.clear();
                  rejected.clear();
                  draft = null;
                  draft = await client.care.extract(
                    m.id,
                    story.text,
                    transcript.text,
                    consent,
                  );
                  consent = false;
                }),
        ),
      ],
      if (busy) const LinearProgressIndicator(),
      if (draft != null) ...[
        gap,
        Text(draft!.status),
        if (reviewing) ...[
          Text(
            '${draft!.candidates.length} suggestions. Check the details, then approve the ones you want to save. Add portraits and event photos in Memories for family and timeline games.',
          ),
          TextButton(
            onPressed: busy ? null : selectNew,
            child: const Text('Select all new entries for games'),
          ),
          TextButton(
            onPressed: busy ? null : () => setState(() => decisions.clear()),
            child: const Text('Clear selection'),
          ),
          TextButton(
            onPressed: busy
                ? null
                : () => setState(() {
                    draft = null;
                    decisions.clear();
                    rejected.clear();
                  }),
            child: const Text('Edit original story'),
          ),
        ],
        gap,
        for (final (i, item) in draft!.candidates.indexed) ...[
          panel(c, [
            title(c, item.kind, size: 21),
            Text('“${item.excerpt}”'),
            if (!draft!.status.startsWith('Local rules') ||
                item.warnings.isNotEmpty)
              Text(
                [
                  if (!draft!.status.startsWith('Local rules'))
                    '${(item.confidence * 100).round()}%',
                  ...item.warnings,
                ].join(' · '),
              ),
            for (final key in {
              'name',
              ...item.fields.keys,
              if (item.kind == 'person') ...['relationship', 'familiarName'],
              if (item.kind == 'event') ...['date', 'place'],
              if (item.kind == 'object') 'usualLocation',
              if (item.kind == 'routine') 'time',
            })
              TextFormField(
                key: ValueKey('${draft!.key}-$i-$key'),
                initialValue: item.fields[key],
                decoration: InputDecoration(labelText: key),
                onChanged: (v) {
                  if (v.trim().isEmpty) {
                    item.fields.remove(key);
                  } else {
                    item.fields[key] = v.trim();
                  }
                },
              ),
            if (['interest', 'routine'].contains(item.kind))
              TextFormField(
                key: ValueKey('--items'),
                initialValue: item.items.join(', '),
                decoration: const InputDecoration(labelText: 'Items'),
                onChanged: (v) => item.items = v
                    .split(',')
                    .map((x) => x.trim())
                    .where((x) => x.isNotEmpty)
                    .toList(),
              ),
            Text(
              c.tr(
                rejected.contains(i)
                    ? 'Rejected'
                    : decisions.containsKey(i)
                    ? 'Selected'
                    : 'Pending',
              ),
            ),
            CheckboxListTile(
              value: decisions.containsKey(i),
              title: const Text('Select for approval'),
              onChanged: (x) => setState(() {
                if (x == true) {
                  rejected.remove(i);
                  decisions[i] = Decision(
                    index: i,
                    fields: item.fields,
                    items: item.items,
                    included: false,
                  );
                } else {
                  decisions.remove(i);
                }
              }),
            ),
            if (decisions.containsKey(i))
              SwitchListTile(
                value: decisions[i]!.included,
                title: Text(c.tr('Include in games')),
                onChanged: (x) => setState(() => decisions[i]!.included = x),
              ),
            button(
              c,
              'Reject',
              () => setState(() {
                decisions.remove(i);
                rejected.add(i);
              }),
              quiet: true,
              icon: Icons.close,
            ),
          ]),
          gap,
        ],
      ],
      if (!reviewing)
        button(
          c,
          'Add memory manually',
          () => c.push('/edit'),
          quiet: true,
          icon: Icons.add,
        ),
    ], footer: reviewing ? controls(c) : null);
  }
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
