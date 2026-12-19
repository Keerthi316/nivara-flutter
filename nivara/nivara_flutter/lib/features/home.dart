part of '../app/app.dart';

class Hub extends StatefulWidget {
  final int page;
  const Hub(this.page, {super.key});
  @override
  State<Hub> createState() => _HubState();
}

class _HubState extends State<Hub> {
  late final Timer clock;
  @override
  void initState() {
    super.initState();
    clock = Timer.periodic(const Duration(seconds: 30), (_) async {
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
      final m = context.model;
      try {
        await m.reload();
      } on CareError catch (e) {
        if (mounted && ['denied', 'unpaired'].contains(e.code)) {
          context.go('/');
          m.clear();
        }
      } catch (_) {
        if (mounted) toast(context, 'Unavailable');
      }
    });
  }

  @override
  void dispose() {
    clock.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext c) => Reactive((m) {
    final care = m.caregiver;
    final tabs = [
      'Home',
      'Memories',
      care ? 'Daily care' : 'Routine',
      care ? 'Alerts' : 'Games',
      'Profile',
    ];
    final icons = [
      Icons.home_rounded,
      Icons.auto_stories_outlined,
      Icons.event_available_outlined,
      care ? Icons.notifications_outlined : Icons.extension_outlined,
      Icons.person_outline,
    ];
    final i = widget.page;
    final wide = MediaQuery.sizeOf(c).width > 640;
    final compact =
        !wide &&
        (MediaQuery.textScalerOf(c).scale(16) > 18 ||
            m.language != 'en' ||
            MediaQuery.sizeOf(c).width < 360);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(i == 0 ? 'NIVARA' : c.tr(tabs[i])),
        actions: [
          if (i == 0)
            IconButton(
              tooltip: 'Refresh',
              icon: const Icon(Icons.refresh),
              onPressed: () => guarded(c, m.reload),
            ),
          if (i == 0)
            IconButton(
              tooltip: c.tr('Language'),
              onPressed: () => c.push('/language'),
              icon: const Icon(Icons.language),
            ),
          if (i == 0)
            IconButton(
              tooltip: c.tr('Profile'),
              onPressed: () => c.go('/hub/4'),
              icon: const Icon(Icons.tune),
            ),
        ],
      ),
      body: SafeArea(
        child: switch (i) {
          1 => const Album(embedded: true),
          2 => const Routine(embedded: true),
          3 => care ? const Alerts(embedded: true) : const Library(),
          4 => const Access('settings'),
          _ => dashboard(c, m),
        },
      ),
      bottomNavigationBar: compact
          ? Material(
              color: c.colors.surface,
              child: SafeArea(
                top: false,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (int j = 0; j < 5; j++)
                      Expanded(
                        child: Semantics(
                          selected: j == i,
                          button: true,
                          child: InkWell(
                            onTap: () => c.go('/hub/$j'),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 10,
                                horizontal: 1,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 4,
                                      horizontal: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: i == j
                                          ? c.colors.primaryContainer
                                          : null,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Icon(
                                      icons[j],
                                      color: i == j
                                          ? c.colors.onPrimaryContainer
                                          : c.colors.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    c.tr(tabs[j]),
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: i == j
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            )
          : NavigationBar(
              selectedIndex: i,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              onDestinationSelected: (n) => c.go('/hub/$n'),
              destinations: [
                for (int j = 0; j < 5; j++)
                  NavigationDestination(
                    icon: Icon(icons[j]),
                    label: c.tr(tabs[j]),
                    tooltip: c.tr(tabs[j]),
                  ),
              ],
            ),
    );
  });
  Widget dashboard(BuildContext c, Demo m) {
    final now = DateTime.now(), care = m.caregiver;
    final tasks = m.tasks(now);
    final done = tasks.where((t) => t.done(now)).length;
    final remaining = tasks.where((t) => !t.done(now));
    final next =
        remaining
            .where((t) => t.minutes >= now.hour * 60 + now.minute)
            .firstOrNull ??
        remaining.firstOrNull;
    final game =
        m.suggestion ??
        (m.mood == 'Calm'
            ? 1
            : m.mood == 'Tired'
            ? 3
            : m.favourite);
    final greeting = now.hour < 12
        ? 'Good morning'
        : now.hour < 17
        ? 'Good afternoon'
        : 'Good evening';
    return body([
      Row(
        children: [
          CircleAvatar(
            radius: 35,
            child: Icon(
              care ? Icons.volunteer_activism : Icons.person,
              size: 34,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(DateFormat.MMMEd(m.language).add_jm().format(now)),
                title(
                  c,
                  '${c.tr(greeting)}, ${care ? m.carer : m.name}',
                  size: 28,
                ),
              ],
            ),
          ),
        ],
      ),
      gap,
      if (care) ...[
        row(
          c,
          m.name,
          Icons.person,
          () => c.push('/progress'),
          sub: 'Care and progress',
          leading: const Icon(Icons.person),
        ),
      ] else ...[
        row(
          c,
          'My caregivers',
          Icons.group_outlined,
          () => caregivers(c),
          sub: 'Generate code or manage access',
        ),
        title(c, 'How are you?', size: 21),
        choices(
          c,
          ['Happy', 'Calm', 'Tired'],
          m.mood,
          (x) => guarded(c, () => m.recommend(x)),
        ),
        if (m.mood.isNotEmpty)
          Text(
            c.tr(switch (m.mood) {
              'Happy' => 'Let’s play!',
              'Calm' => 'A quiet memory awaits.',
              _ => 'Take a break.',
            }),
          ),
        gap,
      ],
      panel(c, [
        Text(
          c.tr(care ? 'Daily care' : 'Today'),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        gap,
        LinearProgressIndicator(
          value: tasks.isEmpty ? 0 : done / tasks.length,
          color: gold,
          backgroundColor: Colors.white24,
          minHeight: 9,
          borderRadius: BorderRadius.circular(8),
        ),
        gap,
        Text(
          '$done / ${tasks.length}  ·  ${c.tr("Completed")}',
          style: const TextStyle(color: Colors.white),
        ),
        if (next != null)
          Text(
            '${c.tr("Next reminder")} · ${timeLabel(c, next.minutes)}\n${c.tr(next.name)}',
            style: const TextStyle(color: Colors.white, fontSize: 20),
          ),
        gap,
        FilledButton.tonal(
          onPressed: () => c.go('/hub/2'),
          child: Text(c.tr(care ? 'Manage care' : 'My routine')),
        ),
      ], color: forest),
      gap,
      if (care) ...[
        row(
          c,
          'Story intake',
          Icons.auto_awesome,
          () => c.push('/intake'),
          sub: 'Demo AI',
        ),
        row(
          c,
          'Memories',
          Icons.collections_outlined,
          () => c.go('/hub/1'),
          leading: photo(7, size: 52),
        ),
        row(
          c,
          'Progress',
          Icons.bar_chart,
          () => c.push('/progress'),
          sub:
              '${m.repo.scores.where((s) => s.completed).length} ${c.tr("Completed")}',
        ),
        row(
          c,
          'Alerts',
          Icons.notifications_outlined,
          () => c.go('/hub/3'),
          sub:
              '${m.repo.notices.where((x) => x.state == "Unread").length} ${c.tr("Unread")}',
        ),
      ] else ...[
        row(
          c,
          games[game],
          Icons.extension,
          () => c.push('/game/$game'),
          sub: 'Suggested activity',
          leading: Icon(gameIcons[game], size: 40),
        ),
        if (!m.simple && game != m.favourite)
          row(
            c,
            games[m.favourite],
            Icons.favorite,
            () => c.push('/game/${m.favourite}'),
            sub: 'Favourite',
          ),
        row(
          c,
          'My memories',
          Icons.photo,
          () => c.go('/hub/1'),
          leading: photo(8, size: 52),
        ),
        if (!m.simple)
          row(c, 'My music', Icons.library_music, () => c.push('/music')),
      ],
      if (care)
        row(
          c,
          'Connect to another patient',
          Icons.person_add,
          () => c.go('/login'),
        ),
      if (care)
        row(
          c,
          'Patients & devices',
          Icons.devices,
          () => manage(c),
          sub: 'Team and patient details',
        )
      else
        button(c, 'Request help', () async {
          if (await confirm(c, 'Request help?') && c.mounted) {
            await guarded(c, () async {
              await m.device.help();
              if (c.mounted) toast(c, 'Help request recorded');
            });
          }
        }, icon: Icons.volunteer_activism),
      gap,
      row(c, 'Assistant', Icons.chat_bubble_outline, () => c.push('/chat')),
      row(c, 'Voice', Icons.mic_none, () => c.push('/voice')),
      demoLabel(c),
    ]);
  }
}

class Progress extends StatelessWidget {
  const Progress({super.key});
  @override
  Widget build(BuildContext c) {
    final scores = c.model.repo.scores;
    int total(int Function(Score) f) => scores.fold(0, (a, b) => a + f(b));
    final attempts = total((x) => x.attempts);
    final days = [
      for (int i = 6; i >= 0; i--) DateTime.now().subtract(Duration(days: i)),
    ];
    return screen(c, 'Progress', [
      demoLabel(c),
      panel(c, [
        title(c, c.model.name),
        gap,
        for (final stat in [
          ('Completed', scores.where((x) => x.completed).length.toString()),
          ('Abandoned', scores.where((x) => !x.completed).length.toString()),
          (
            'Accuracy',
            attempts == 0
                ? '—'
                : '${(100 * total((x) => x.hits) / attempts).round()}%',
          ),
          ('Hints', total((x) => x.hints).toString()),
          (
            'Response time',
            scores.isEmpty
                ? '—'
                : '${(scores.map((x) => x.seconds).reduce((a, b) => a + b) / scores.length).toStringAsFixed(1)} s',
          ),
        ])
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(c.tr(stat.$1)),
            trailing: Text(stat.$2),
          ),
      ]),
      gap,
      panel(c, [
        title(c, 'Last 7 days', size: 22),
        gap,
        for (final day in days)
          Builder(
            builder: (ctx) {
              final count = scores
                  .where((x) => DateUtils.isSameDay(day, x.at))
                  .length;
              return Row(
                children: [
                  Expanded(
                    child: Text(DateFormat.MMMd(c.model.language).format(day)),
                  ),
                  Expanded(
                    flex: 2,
                    child: LinearProgressIndicator(
                      minHeight: 12,
                      value: count / max(1, scores.length),
                      color: clay,
                    ),
                  ),
                  Text('  $count'),
                ],
              );
            },
          ),
      ]),
      gap,
      for (final s in scores.reversed)
        ListTile(
          title: Text(
            s.game < 0 ? 'Reveal & Remember (retired)' : c.tr(games[s.game]),
          ),
          subtitle: Text(c.tr(s.completed ? 'Completed' : 'Abandoned')),
          trailing: Text('${s.hits}/${s.attempts}'),
        ),
    ]);
  }
}
