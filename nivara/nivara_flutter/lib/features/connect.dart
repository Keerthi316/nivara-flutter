part of '../app/app.dart';

String problem(Object e) => e is CareError
    ? switch (e.code) {
        'unpaired' => 'Sign in again to open your profile.',
        'alreadyConnected' =>
          'Open the patient listed above. You already have access.',
        'ownInvitation' =>
          'You are signed in as the patient. Log out and sign in with a different caregiver email. The invitation is still valid.',
        'expired' =>
          'This review expired. Go back to the story and review it again.',
        'staleOrInvalid' =>
          'Check the dates, names and duplicate entries. If the album changed, review the story again.',
        'invalidCode' => 'This code has expired or was already used.',
        'denied' => 'Access denied. Check your sign-in or pairing.',
        'stale' ||
        'albumChanged' => 'This information changed. Refresh and retry.',
        'duplicate' => 'A memory with this name already exists.',
        'invalidPhoto' ||
        'tooLarge' => 'Choose a JPEG under 1 MiB and 1024 pixels per side.',
        _ => 'Request declined (${e.code}).',
      }
    : 'Cannot complete this request. Check your connection and retry.';
Future<void> guarded(BuildContext c, Future<void> Function() work) async {
  try {
    await work();
  } catch (e) {
    if (c.mounted) toast(c, problem(e));
  }
}

Future<void> leave(BuildContext c, bool switching) async {
  final m = c.model;
  await guarded(c, () async {
    if (client.auth.isAuthenticated) await client.auth.signOutDevice();
    if (!m.caregiver) {
      await m.device.forget();
    }
    if (!c.mounted) return;
    PaintingBinding.instance.imageCache.clear();
    c.go(switching ? '/roles' : '/');
    m.clear();
  });
}

Future<void> manage(BuildContext c) async {
  await c.push('/manage');
  if (c.mounted) {
    await guarded(c, c.model.reload);
  }
}

class PatientSelect extends StatefulWidget {
  final bool patient;
  const PatientSelect({super.key, this.patient = false});
  @override
  State<PatientSelect> createState() => _SelectState();
}

class _SelectState extends State<PatientSelect> {
  final invitation = TextEditingController();
  @override
  void dispose() {
    invitation.dispose();
    super.dispose();
  }

  List<CareProfile> patients = [];
  bool busy = false;
  String? error;
  @override
  void initState() {
    super.initState();
    fetch();
  }

  Future<void> fetch([Future<CareProfile> Function()? select]) async {
    if (busy) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      if (select == null) {
        patients = widget.patient
            ? await client.care.ownedProfiles()
            : await client.care.patients();
      } else {
        final p = await select();
        if (!mounted) return;
        final m = context.model;
        if (widget.patient) {
          await m.device.pair(await client.care.issue(p.id!));
        }
        await m.load(p, asCaregiver: !widget.patient);
        if (mounted) context.go('/hub/0');
      }
    } catch (e) {
      error = problem(e);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> create() async {
    final name = TextEditingController();
    final lang = context.model.language;
    final value = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Your name'),
        content: TextField(
          controller: name,
          decoration: InputDecoration(labelText: c.tr('Name')),
        ),
        actions: [
          button(c, 'Save', () {
            if (name.text.trim().isNotEmpty) Navigator.pop(c, name.text.trim());
          }),
        ],
      ),
    );
    if (value != null && mounted) {
      await fetch(
        () => client.care.saveProfile(null, value, value, lang, 'Asia/Kolkata'),
      );
    }
  }

  @override
  Widget build(BuildContext c) => body([
    title(c, widget.patient ? 'My patient profile' : 'Connect to a patient'),
    if (!widget.patient && patients.isNotEmpty)
      const Text(
        'Already connected. Tap a name below to open the patient. No new code is needed.',
      ),
    gap,
    if (busy)
      const LinearProgressIndicator()
    else ...[
      if (error != null) ...[Text(error!), button(c, 'Try again', fetch)],
      for (final p in patients)
        row(
          c,
          p.fullName,
          Icons.person,
          () => fetch(() async => p),
          sub: p.synthetic ? 'Synthetic family' : p.preferredName,
        ),
      if (widget.patient && patients.isEmpty)
        button(c, 'Create my patient profile', create, icon: Icons.person_add),
      if (!widget.patient) ...[
        const Text(
          'To add a different patient, enter a new code from their My caregivers screen.',
        ),
        gap,
        field(c, 'Invitation code', invitation),
        button(c, 'Connect', () {
          final code = invitation.text.trim();
          if (code.isNotEmpty) fetch(() => client.care.joinPatient(code));
        }),
      ],
      button(
        c,
        'Log out',
        () => leave(c, false),
        quiet: true,
        icon: Icons.logout,
      ),
    ],
  ]);
}

Future<void> caregivers(BuildContext c) async {
  final id = c.model.id;
  await guarded(c, () async {
    final team = (await client.care.team(
      id,
    )).where((g) => g.role != 'OWNER').toList();
    if (!c.mounted) return;
    String? code;
    bool busy = false;
    await showDialog<void>(
      context: c,
      builder: (dialog) => StatefulBuilder(
        builder: (d, update) {
          Future<void> run(Future<void> Function() work) async {
            if (busy) return;
            update(() => busy = true);
            await guarded(c, work);
            if (d.mounted) update(() => busy = false);
          }

          return AlertDialog(
            title: const Text('My caregivers'),
            scrollable: true,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Each code lets one caregiver view and edit your memories and routines and see progress. Share only with someone you trust. Codes expire in 10 minutes.',
                ),
                gap,
                if (code != null) ...[
                  SelectableText(
                    code!,
                    style: Theme.of(d).textTheme.titleLarge,
                  ),
                  TextButton(
                    onPressed: () =>
                        Clipboard.setData(ClipboardData(text: code!)),
                    child: const Text('Copy code'),
                  ),
                ],
                FilledButton(
                  onPressed: busy
                      ? null
                      : () => run(() async {
                          code = await client.care.inviteCaregiver(id);
                        }),
                  child: Text(
                    code == null ? 'Generate code' : 'Generate another code',
                  ),
                ),
                gap,
                Text('Connected caregivers (${team.length})'),
                for (final g in team) ...[
                  SelectableText(g.actor),
                  TextButton(
                    onPressed: busy
                        ? null
                        : () => run(() async {
                            if (await confirm(d, 'Remove this caregiver?')) {
                              await client.care.grant(id, g.actor, null);
                              team.remove(g);
                            }
                          }),
                    child: const Text('Remove'),
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(d),
                child: const Text('Close'),
              ),
            ],
          );
        },
      ),
    );
  });
}

class PrivatePhoto extends StatefulWidget {
  final int id;
  const PrivatePhoto(this.id, {super.key});
  @override
  State<PrivatePhoto> createState() => _PhotoState();
}

class _PhotoState extends State<PrivatePhoto> {
  late Future<ByteData?> data = read();
  Future<ByteData?> read() async {
    final m = context.model;
    return m.caregiver
        ? client.care.image(m.id, widget.id)
        : m.device.photo(widget.id);
  }

  @override
  void didUpdateWidget(PrivatePhoto old) {
    super.didUpdateWidget(old);
    if (old.id != widget.id) data = read();
  }

  @override
  Widget build(BuildContext c) => FutureBuilder<ByteData?>(
    future: data,
    builder: (c, s) {
      if (s.connectionState != ConnectionState.done) {
        return const Center(child: CircularProgressIndicator());
      }
      if (s.data == null) {
        return Icon(Icons.image_outlined, color: c.colors.primary);
      }
      return Image.memory(Uint8List.sublistView(s.data!), fit: BoxFit.cover);
    },
  );
}
