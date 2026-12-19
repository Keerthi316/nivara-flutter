part of '../app/app.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});
  @override
  Widget build(BuildContext c) => Scaffold(
    body: SafeArea(
      child: body([
        Row(
          children: [
            const Icon(Icons.spa_rounded, color: clay, size: 34),
            const SizedBox(width: 8),
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: title(c, 'NIVARA', size: 25),
              ),
            ),
            IconButton(
              tooltip: c.tr('Language'),
              onPressed: () => c.push('/language'),
              icon: const Icon(Icons.language),
            ),
          ],
        ),
        gap,
        ClipRRect(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(150),
            bottom: Radius.circular(28),
          ),
          child: photo(
            7,
            height: min(430, MediaQuery.sizeOf(c).height * .43),
            label: c.tr('Family'),
          ),
        ),
        gap,
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: title(c, 'A little closer, every day.', size: 39),
        ),
        gap,
        Text(
          c.tr('Memories, music and gentle routines.'),
          style: Theme.of(c).textTheme.bodyLarge,
        ),
        gap,
        button(c, 'Get started', () => c.push('/roles')),
        demoLabel(c),
      ]),
    ),
  );
}

class Access extends StatefulWidget {
  final String page;
  const Access(this.page, {super.key});
  @override
  State<Access> createState() => _AccessState();
}

class _AccessState extends State<Access> {
  @override
  Widget build(BuildContext c) => Reactive((m) {
    final p = widget.page;
    if (p == 'roles') {
      return screen(c, 'Choose your space', [
        gap,
        photo(8),
        gap,
        row(c, 'Patient', Icons.wb_sunny_outlined, () {
          m.change(() => m.caregiver = false);
          c.push('/pair');
        }, sub: 'Memories and routines'),
        row(c, 'Caregiver', Icons.volunteer_activism_outlined, () {
          m.change(() => m.caregiver = true);
          c.push('/login');
        }, sub: 'Care and progress'),
        demoLabel(c),
      ]);
    }
    if (p == 'language') {
      return screen(c, 'Language', [
        for (final x in languages.entries)
          row(
            c,
            x.value,
            Icons.translate,
            () {
              m.language = x.key;
              m.save();
              c.pop();
            },
            end: Icon(
              m.language == x.key ? Icons.check_circle : Icons.circle_outlined,
            ),
          ),
      ]);
    }
    if (p == 'settings' || p == 'access') {
      final settings = <Widget>[
        if (p == 'settings') ...[
          row(
            c,
            m.caregiver ? m.carer : m.name,
            Icons.person,
            () => m.caregiver ? manage(c) : c.push('/language'),
            leading: photo(m.caregiver ? 1 : 0, size: 52),
            sub: m.caregiver ? 'Caregiver' : 'Patient',
          ),
          row(
            c,
            'Language',
            Icons.translate,
            () => c.push('/language'),
            sub: languages[m.language],
          ),
        ],
        panel(c, [
          title(c, 'Text size', size: 21),
          Slider(
            min: 1,
            max: 1.6,
            divisions: 6,
            value: m.scale,
            onChanged: (x) {
              m.scale = x;
              m.save();
            },
          ),
          title(c, 'Theme', size: 21),
          choices(c, ['Light', 'Dark', 'High contrast'], m.theme, (x) {
            m.theme = x;
            m.save();
          }),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(c.tr('Reduced motion')),
            value: m.reduced,
            onChanged: (x) {
              m.reduced = x;
              m.save();
            },
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(c.tr('Simple mode')),
            value: m.simple,
            onChanged: (x) {
              m.simple = x;
              m.save();
            },
          ),
        ]),
        gap,
        if (p == 'access')
          button(c, 'Continue', () => c.go('/hub/0'))
        else ...[
          row(c, 'Switch role', Icons.swap_horiz, () {
            leave(c, true);
          }),
          button(
            c,
            'Log out',
            () async {
              if (await confirm(c, 'Log out?') && c.mounted) {
                await leave(c, false);
              }
            },
            quiet: true,
            icon: Icons.logout,
          ),
        ],
        demoLabel(c),
      ];
      return p == 'settings'
          ? body(settings)
          : screen(c, 'Accessibility', settings);
    }
    if (p == 'login') {
      return Scaffold(
        appBar: AppBar(title: Text(c.tr('Caregiver'))),
        body: SafeArea(child: SignInScreen(child: const PatientSelect())),
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(c.tr('Patient'))),
      body: const SafeArea(
        child: SignInScreen(child: PatientSelect(patient: true)),
      ),
    );
  });
}
