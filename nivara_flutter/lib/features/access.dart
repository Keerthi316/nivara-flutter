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
  final form = GlobalKey<FormState>();
  final name = TextEditingController(),
      email = TextEditingController(),
      password = TextEditingController();
  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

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
            () => c.push('/setup'),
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
            m.change(() => m.caregiver = !m.caregiver);
            c.go('/hub/0');
          }),
          button(
            c,
            'Log out',
            () async {
              if (await confirm(c, 'Log out?') && c.mounted) c.go('/');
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
    final pair = p == 'pair',
        register = p == 'register',
        forgot = p == 'forgot',
        setup = p == 'setup';
    if (setup && name.text.isEmpty && form.currentState == null) {
      name.text = m.caregiver ? m.carer : m.name;
    }
    final header = pair
        ? 'Pair device'
        : register
        ? 'Register'
        : forgot
        ? 'Forgot password'
        : setup
        ? 'Profile'
        : 'Sign in';
    return screen(c, header, [
      Center(child: photo(m.caregiver ? 1 : 0, size: 110)),
      demoLabel(c),
      if (pair)
        Text('${c.tr('Demo code')} · 246810', textAlign: TextAlign.center)
      else if (!setup)
        Text(c.tr('Use fictional details only.')),
      gap,
      Form(
        key: form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (register || setup) field(c, 'Name', name),
            if (pair)
              field(
                c,
                'Demo code',
                password,
                validate: (s) => s == '246810' ? null : c.tr('Check the code'),
              )
            else if (!setup) ...[
              field(
                c,
                'Email',
                email,
                validate: (s) => RegExp(r'^\S+@\S+\.\S+$').hasMatch(s)
                    ? null
                    : c.tr('Check your email'),
              ),
              if (!forgot)
                field(
                  c,
                  'Password',
                  password,
                  password: true,
                  validate: (s) =>
                      s.length >= 6 ? null : c.tr('At least 6 characters'),
                ),
            ],
            button(c, forgot ? 'Preview reset' : 'Continue', () {
              if (!form.currentState!.validate()) return;
              if (forgot) {
                toast(c, 'Demo only. No email sent.');
                c.pop();
                return;
              }
              if (setup || register) {
                if (m.caregiver) {
                  m.carer = name.text.trim();
                } else {
                  m.name = name.text.trim();
                }
                m.change();
              }
              if (setup) {
                c.push('/access');
              } else {
                c.push('/setup');
              }
            }),
          ],
        ),
      ),
      if (p == 'login') ...[
        button(
          c,
          'Register',
          () => c.push('/register'),
          quiet: true,
          icon: Icons.person_add_alt,
        ),
        button(
          c,
          'Forgot password',
          () => c.push('/forgot'),
          quiet: true,
          icon: Icons.help_outline,
        ),
      ],
      if (!setup && !forgot)
        button(
          c,
          'Explore demo',
          () => c.go('/hub/0'),
          quiet: true,
          icon: Icons.play_circle_outline,
        ),
      if (setup)
        row(
          c,
          'Language',
          Icons.language,
          () => c.push('/language'),
          sub: languages[m.language],
        ),
    ]);
  });
}
