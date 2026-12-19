part of '../app/app.dart';

String timeLabel(BuildContext c, int n) =>
    TimeOfDay(hour: n ~/ 60, minute: n % 60).format(c);

class Routine extends StatefulWidget {
  final bool embedded;
  const Routine({super.key, this.embedded = false});
  @override
  State<Routine> createState() => _RoutineState();
}

class _RoutineState extends State<Routine> {
  DateTime day = DateTime.now();
  Future<void> edit(BuildContext c, [Task? old]) async {
    final m = c.model;
    String kind = old?.kind ?? kinds.first, repeat = old?.repeat ?? 'Daily';
    int time = old?.minutes ?? 540;
    final name = TextEditingController(text: old?.name);
    final form = GlobalKey<FormState>();
    final result = await showDialog<Task>(
      context: c,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, update) => AlertDialog(
          title: Text(c.tr('Daily care')),
          content: SingleChildScrollView(
            child: Form(
              key: form,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  field(c, 'Name', name),
                  choices(c, kinds, kind, (x) => update(() => kind = x)),
                  gap,
                  button(
                    c,
                    timeLabel(c, time),
                    () async {
                      final t = await showTimePicker(
                        context: ctx,
                        initialTime: TimeOfDay(
                          hour: time ~/ 60,
                          minute: time % 60,
                        ),
                      );
                      if (t != null && ctx.mounted) {
                        update(() => time = t.hour * 60 + t.minute);
                      }
                    },
                    icon: Icons.schedule,
                    quiet: true,
                  ),
                  gap,
                  choices(
                    c,
                    ['Once', 'Daily', 'Weekly'],
                    repeat,
                    (x) => update(() => repeat = x),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(c.tr('Cancel')),
            ),
            FilledButton(
              onPressed: () {
                if (form.currentState!.validate()) {
                  Navigator.pop(
                    ctx,
                    Task(
                      name.text.trim(),
                      kind,
                      time,
                      repeat: repeat,
                      day: old?.day ?? day,
                    ),
                  );
                }
              },
              child: Text(c.tr('Save')),
            ),
          ],
        ),
      ),
    );
    if (result == null) return;
    if (!c.mounted) return;
    await guarded(c, () async {
      final d = result.day;
      await client.companion.schedule(
        m.id,
        old?.id,
        result.name,
        result.kind,
        result.repeat,
        DateTime(
          d.year,
          d.month,
          d.day,
          result.minutes ~/ 60,
          result.minutes % 60,
        ).toUtc(),
      );
      await m.reload();
    });
  }

  @override
  Widget build(BuildContext c) => Reactive((m) {
    final list = m.tasks(day);
    final done = list.where((x) => x.done(day)).length;
    final items = <Widget>[
      Row(
        children: [
          IconButton(
            tooltip: c.tr('Previous'),
            onPressed: () =>
                setState(() => day = day.subtract(const Duration(days: 1))),
            icon: const Icon(Icons.chevron_left),
          ),
          Expanded(
            child: Text(
              DateFormat.yMMMEd(m.language).format(day),
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(
            tooltip: c.tr('Next'),
            onPressed: () =>
                setState(() => day = day.add(const Duration(days: 1))),
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
      gap,
      LinearProgressIndicator(
        value: list.isEmpty ? 0 : done / list.length,
        minHeight: 10,
      ),
      gap,
      Text('$done / ${list.length} · ${c.tr("Completed")}'),
      gap,
      if (m.caregiver) button(c, 'Add', () => edit(c), icon: Icons.add),
      gap,
      if (list.isEmpty) Text(c.tr('Nothing here yet')),
      for (final t in list) ...[
        panel(c, [
          Text(
            '${timeLabel(c, t.minutes)}  ·  ${c.tr(t.kind)}  ·  ${c.tr(t.repeat)}',
          ),
          CheckboxListTile(
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
            value: t.done(day),
            title: Text(c.tr(t.name)),
            subtitle: Text(c.tr(t.done(day) ? 'Completed' : 'Pending')),
            onChanged: (x) => guarded(c, () async {
              await m.toggle(t, day);
              if (x == true && c.mounted) toast(c, 'Well done!');
            }),
          ),
          if (m.caregiver)
            Wrap(
              children: [
                button(
                  c,
                  'Edit',
                  () => edit(c, t),
                  icon: Icons.edit,
                  quiet: true,
                ),
                button(
                  c,
                  'Delete',
                  () async {
                    if (await confirm(c, 'Delete?')) {
                      if (c.mounted) {
                        await guarded(c, () async {
                          await client.companion.removeReminder(m.id, t.id!);
                          await m.reload();
                        });
                      }
                    }
                  },
                  icon: Icons.delete_outline,
                  quiet: true,
                ),
              ],
            ),
        ]),
        gap,
      ],
      Text(c.tr('Take a break.')),
    ];
    return widget.embedded ? body(items) : screen(c, 'Routine', items);
  });
}

class Alerts extends StatefulWidget {
  final bool embedded;
  const Alerts({super.key, this.embedded = false});
  @override
  State<Alerts> createState() => _AlertsState();
}

class _AlertsState extends State<Alerts> {
  String filter = 'All';
  @override
  Widget build(BuildContext c) => Reactive((m) {
    final rows = m.repo.notices.where(
      (x) => filter == 'All' || x.state == filter,
    );
    final items = <Widget>[
      choices(
        c,
        ['All', 'Unread', 'Read', 'Resolved', 'Dismissed'],
        filter,
        (x) => setState(() => filter = x),
      ),
      gap,
      if (rows.isEmpty) Text(c.tr('Nothing here yet')),
      for (final n in rows)
        row(
          c,
          n.title,
          n.state == 'Unread'
              ? Icons.notifications_active
              : Icons.notifications_none,
          () {
            if (n.state == 'Unread') guarded(c, () => m.alert(n, 'Read'));
            showModalBottomSheet<void>(
              context: c,
              showDragHandle: true,
              builder: (ctx) => SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      title(c, n.title),
                      gap,
                      Text(c.tr(n.detail)),
                      gap,
                      for (final a in ['Resolved', 'Dismissed', 'Unread'])
                        button(
                          c,
                          a,
                          () {
                            guarded(c, () => m.alert(n, a));
                            Navigator.pop(ctx);
                          },
                          quiet: a != 'Resolved',
                          icon: Icons.check_circle_outline,
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
          sub: n.state,
        ),
    ];
    return widget.embedded ? body(items) : screen(c, 'Alerts', items);
  });
}
