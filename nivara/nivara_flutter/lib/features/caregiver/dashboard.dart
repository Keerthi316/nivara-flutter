import 'dart:async';
import 'dart:typed_data';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nivara_client/nivara_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import '../../client.dart';
import '../../shared/demo.dart' show codes, games;

class Dashboard extends StatefulWidget {
  final EndpointCare? endpoint;
  final CareProfile? initialPatient;
  const Dashboard({super.key, this.endpoint, this.initialPatient});
  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  late final api = widget.endpoint ?? client.care;
  List<CareProfile> patients = [];
  CareProfile? patient;
  List<BookEntry> book = [];
  List<CareGrant> team = [];

  List<CareNotice> notices = [];
  List<CareScore> scores = [];
  int page = 0, days = 7;
  String? error;
  String user = '';
  bool busy = false;
  Timer? timer;
  @override
  void initState() {
    super.initState();
    patient = widget.initialPatient;
    run(() async {});
    timer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (!busy && mounted && ModalRoute.of(context)?.isCurrent == true) {
        run(() async {});
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    PaintingBinding.instance.imageCache.clear();
    super.dispose();
  }

  Future<void> run(Future<void> Function() work) async {
    if (busy) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await work();
      if (!mounted) return;
      user = await api.identity();
      patients = await api.patients();
      patient =
          patients.where((x) => x.id == patient?.id).firstOrNull ??
          patients.firstOrNull;
      if (patient != null) {
        final id = patient!.id!;
        book = await api.book(id);
        team = await api.team(id);

        notices = (await api.notices(id)).reversed.toList();
        final end = DateTime.now().toUtc();
        scores = (await api.progress(
          id,
          end.subtract(Duration(days: days)),
          end,
        )).reversed.toList();
      }
    } catch (e) {
      error = e is CareError
          ? switch (e.code) {
              'denied' => 'Access denied. Check your caregiver role.',
              'stale' || 'staleOrInvalid' =>
                'The record changed. Refresh and review again.',
              'lastOwner' => 'Keep at least one owner.',
              'duplicate' =>
                'This name already exists. Review the memory book.',
              'invalidPhoto' || 'tooLarge' =>
                'Choose a JPEG up to 1 MiB and 1024 pixels per side.',
              _ => 'Request declined (${e.code}).',
            }
          : 'Could not connect. Check your connection and sign-in.';
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<Map<String, String>?> form(
    String title,
    Map<String, String> fields, {
    String confirm = 'Save',
    Set<String> checks = const {},
  }) async {
    final values = {...fields};
    return showDialog<Map<String, String>>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, update) => AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final k in fields.keys)
                  if (checks.contains(k))
                    CheckboxListTile(
                      title: Text(k),
                      value: values[k] == 'true',
                      onChanged: (x) => update(() => values[k] = '$x'),
                    )
                  else
                    TextFormField(
                      initialValue: fields[k],
                      decoration: InputDecoration(labelText: k),
                      maxLines: k == 'Story' ? 6 : null,
                      onChanged: (x) => values[k] = x.trim(),
                    ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, values),
              child: Text(confirm),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> profile([CareProfile? p]) async {
    final v = await form('Patient profile', {
      'Name': p?.fullName ?? '',
      'Preferred name': p?.preferredName ?? '',
      'Language': p?.language ?? 'en',
      'Time zone': p?.timezone ?? 'Asia/Kolkata',
    });
    if (v != null) {
      patient = await api.saveProfile(
        p?.id,
        v['Name']!,
        v['Preferred name']!,
        v['Language']!,
        v['Time zone']!,
      );
    }
  }

  Future<void> edit([BookEntry? e]) async {
    final p = patient!;
    final v = await form(
      'Memory book',
      {
        'Kind (person, event, object, place, routine, interest)':
            e?.kind ?? 'person',
        'Name': e?.name ?? '',
        'Details': e?.detail ?? '',
        'Relationship': e?.relationship ?? '',
        'Familiar name': e?.familiarName ?? '',
        'Date': e?.date ?? '',
        'Location': e?.location ?? '',
        'Activity items': e?.items.join(', ') ?? '',
        'Linked entry IDs': e?.links.join(', ') ?? '',
        'Use in games': '${e?.included ?? false}',
        'Allow AI sharing': '${e?.sharing ?? false}',
        if (e != null) 'Archive': 'false',
      },
      checks: {'Use in games', 'Allow AI sharing', 'Archive'},
    );
    if (v == null) return;
    await api.save(
      BookEntry(
        id: e?.id,
        patientId: p.id!,
        kind: v.values.first,
        name: v['Name']!,
        detail: v['Details']!,
        relationship: v['Relationship'],
        familiarName: v['Familiar name'],
        date: v['Date'],
        location: v['Location'],
        items: split(v['Activity items']!),
        links: split(v['Linked entry IDs']!).map(int.parse).toList(),
        included: v['Use in games'] == 'true',
        sharing: v['Allow AI sharing'] == 'true',
        approvedBy: user,
        archived: v['Archive'] == 'true',
      ),
      p.version,
    );
  }

  List<String> split(String x) =>
      x.split(',').map((v) => v.trim()).where((v) => v.isNotEmpty).toList();
  Future<void> story() async {
    final id = patient!.id!;
    final input = await form(
      'Tell a family story',
      {
        'Story': '',
        'Edited transcript': '',
        'Share this text with OpenRouter': 'false',
      },
      checks: {'Share this text with OpenRouter'},
      confirm: 'Extract',
    );
    if (input == null) return;
    final draft = await api.extract(
      id,
      input['Story']!,
      input['Edited transcript']!,
      input.values.last == 'true',
    );
    if (!mounted) return;
    if (draft.candidates.isEmpty) {
      await message(
        draft.status,
        'No facts added. You can enter memories manually.',
      );
      return;
    }
    final decisions = <Decision>[];
    for (final (i, c) in draft.candidates.indexed) {
      if (!mounted) return;
      final fields = {
        ...c.fields,
        for (final k in switch (c.kind) {
          'event' => ['date', 'place'],
          'person' => ['relationship', 'familiarName'],
          'object' => ['usualLocation'],
          'routine' => ['time'],
          _ => <String>[],
        })
          k: c.fields[k] ?? '',
      };
      final v = await form(
        '${c.kind} • ${(c.confidence * 100).round()}%\n“${c.excerpt}”\n${c.warnings.join(', ')}',
        {
          ...fields,
          if (['interest', 'routine'].contains(c.kind))
            'Items': c.items.join(', '),
          'Use in games': 'false',
        },
        checks: {'Use in games'},
        confirm: 'Select',
      );
      if (v == null) continue;
      decisions.add(
        Decision(
          index: i,
          fields: {
            for (final k in fields.keys)
              if (v[k]!.isNotEmpty) k: v[k]!,
          },
          items: split(v['Items'] ?? ''),
          included: v['Use in games'] == 'true',
        ),
      );
    }
    if (decisions.isNotEmpty &&
        mounted &&
        await form(
              'Approve ${decisions.length} selected memories?',
              {},
              confirm: 'Approve',
            ) !=
            null) {
      await api.approve(id, draft.key, decisions);
    }
  }

  Future<void> message(String title, String text) async {
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: SelectableText(text),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> photo(BookEntry e) async {
    final current = await api.image(e.patientId, e.id!);
    if (!mounted) return;
    final source = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(e.name),
        content: current == null
            ? const Text('No photo')
            : Image.memory(Uint8List.sublistView(current)),
        actions: [
          for (final label in [
            'Camera',
            'Gallery',
            if (current != null) 'Remove',
          ])
            TextButton(
              onPressed: () => Navigator.pop(ctx, label),
              child: Text(label),
            ),
        ],
      ),
    );
    if (source == null) return;
    if (source == 'Remove') {
      await api.photo(e.patientId, e.id!, 'jpg', null);
      return;
    }
    final file = await ImagePicker().pickImage(
      source: source == 'Camera' ? ImageSource.camera : ImageSource.gallery,
      maxHeight: 1024,
      maxWidth: 1024,
      imageQuality: 85,
      requestFullMetadata: false,
    );
    if (file == null || !mounted) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Link to ${e.name}?'),
        content: Image.memory(bytes),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Upload'),
          ),
        ],
      ),
    );
    if (ok == true) {
      await api.photo(
        e.patientId,
        e.id!,
        file.name.split('.').last,
        ByteData.sublistView(bytes),
      );
    }
  }

  Widget button(String title, Future<void> Function() work) =>
      OutlinedButton(onPressed: () => run(work), child: Text(title));
  List<Widget> content(CareProfile p) {
    final id = p.id!;
    switch (page) {
      case 1:
        return [
          Wrap(
            children: [
              button('Add memory', () => edit()),
              button('Extract from story', story),
            ],
          ),
          if (book.isEmpty) const Text('No approved memories yet.'),
          for (final e in book)
            ListTile(
              title: Text(e.name),
              subtitle: Text(
                '#${e.id} • ${e.kind} • ${e.included ? "In games" : "Private"}\n${e.source ?? e.detail}',
              ),
              onTap: () => run(() => edit(e)),
              trailing: IconButton(
                icon: const Icon(Icons.photo),
                onPressed: () => run(() => photo(e)),
              ),
            ),
        ];
      case 2:
        return [
          button('Schedule reminder', () async {
            final v = await form('One-time reminder', {
              'Title': '',
              'Local date and time (YYYY-MM-DD HH:MM)': '',
            });
            if (v != null) {
              await api.remind(
                id,
                v.values.first,
                DateTime.parse(v.values.last).toUtc(),
              );
            }
          }),
          if (notices.isEmpty) const Text('No alerts or reminders.'),
          for (final n in notices)
            ListTile(
              title: Text(n.title),
              subtitle: Text('${n.at.toLocal()} • ${n.status}'),
              trailing: n.status == 'open'
                  ? button('Resolve', () => api.resolve(id, n.id!))
                  : null,
            ),
        ];
      case 3:
        return [
          Wrap(
            children: [
              for (final n in [1, 7, 30, 90])
                ChoiceChip(
                  label: Text('$n days'),
                  selected: n == days,
                  onSelected: (_) => run(() async {
                    days = n;
                  }),
                ),
            ],
          ),
          Text(
            '${scores.where((x) => x.completed).length} completed • ${scores.where((x) => !x.completed).length} abandoned',
          ),
          const Text('Engagement only. No clinical interpretation.'),
          for (final x in scores)
            ListTile(
              title: Text(
                '${codes.contains(x.game)
                    ? games[codes.indexOf(x.game)]
                    : x.game == 'reveal'
                    ? 'Reveal & Remember (retired)'
                    : x.game} • Level ${x.level}',
              ),
              subtitle: Text(
                '${x.at.toLocal()} • ${x.completed ? "Completed" : "Abandoned"}\n${x.attempts} attempts • ${x.hints} hints • ${(x.accuracy * 100).round()}% • ${x.durationMs ~/ 1000}s',
              ),
            ),
        ];
      case 4:
        return [
          const Text('Patients manage invitations from My caregivers.'),
          SelectableText('Your account ID\n$user'),
          for (final x in team)
            ListTile(
              title: SelectableText(x.actor),
              subtitle: Text(x.role),
            ),
        ];
      default:
        return [
          Text(p.fullName, style: Theme.of(context).textTheme.headlineMedium),
          Text('${p.language} • ${p.timezone}'),
          button('Edit profile', () => profile(p)),
          for (final x in [
            ('Open alerts', notices.where((n) => n.status == 'open').length),
            (
              'Due reminders',
              notices
                  .where(
                    (n) =>
                        n.status == 'pending' && !n.at.isAfter(DateTime.now()),
                  )
                  .length,
            ),
            ('Approved memories', book.length),
            ('Sessions in $days days', scores.length),
          ])
            Card(
              child: ListTile(title: Text(x.$1), trailing: Text('${x.$2}')),
            ),
        ];
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('NIVARA'),
      actions: [
        IconButton(
          onPressed: busy ? null : () => run(() async {}),
          icon: const Icon(Icons.refresh),
        ),
        if (widget.initialPatient == null)
          IconButton(
            onPressed: () async {
              await client.auth.signOutDevice();
            },
            icon: const Icon(Icons.logout),
          ),
      ],
    ),
    body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            if (busy)
              const LinearProgressIndicator()
            else if (error != null) ...[
              Text(error!),
              button('Refresh', () async {}),
            ] else ...[
              if (patients.isNotEmpty)
                DropdownButton<int>(
                  isExpanded: true,
                  value: patient?.id,
                  items: [
                    for (final p in patients)
                      DropdownMenuItem(
                        value: p.id,
                        child: Text(
                          '${p.synthetic ? "Synthetic • " : ""}${p.fullName}',
                        ),
                      ),
                  ],
                  onChanged: (id) => run(() async {
                    PaintingBinding.instance.imageCache.clear();
                    patient = patients.firstWhere((x) => x.id == id);
                  }),
                ),
              if (patient != null)
                ...content(patient!)
              else
                const Text('Connect using a patient invitation.'),
            ],
          ],
        ),
      ),
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: page,
      onDestinationSelected: (i) => setState(() => page = i),
      destinations: [
        for (final x in [
          ('Home', Icons.home),
          ('Book', Icons.book),
          ('Care', Icons.notifications),
          ('Progress', Icons.insights),
          ('Team', Icons.people),
        ])
          NavigationDestination(icon: Icon(x.$2), label: x.$1),
      ],
    ),
  );
}
