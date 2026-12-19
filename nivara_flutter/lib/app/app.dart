import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:image_picker/image_picker.dart';
import 'package:audioplayers/audioplayers.dart';

import '../shared/demo.dart';
part '../core/ui.dart';
part '../features/access.dart';
part '../features/home.dart';
part '../features/care.dart';
part '../features/album.dart';
part '../features/games.dart';
part '../features/assistant.dart';

const languages = {
  'en': 'English',
  'te': 'తెలుగు',
  'hi': 'हिन्दी',
  'ta': 'தமிழ்',
  'kn': 'ಕನ್ನಡ',
  'ml': 'മലയാളം',
  'mr': 'मराठी',
  'bn': 'বাংলা',
};

class Words extends LocalizationsDelegate<Map<String, String>> {
  const Words();
  @override
  bool isSupported(Locale locale) => languages.containsKey(locale.languageCode);
  @override
  bool shouldReload(Words old) => false;
  @override
  Future<Map<String, String>> load(Locale locale) async {
    final data = jsonDecode(
      await rootBundle.loadString(
        'lib/core/localization/app_${locale.languageCode}.arb',
        cache: false,
      ),
    ) as Map;
    final en = jsonDecode(
      await rootBundle.loadString(
        'lib/core/localization/app_en.arb',
        cache: false,
      ),
    ) as Map;
    return {for (final key in en.keys) en[key]: data[key] ?? en[key]};
  }
}

extension UI on BuildContext {
  String tr(String key) =>
      Localizations.of<Map<String, String>>(this, Map<String, String>)?[key] ??
      key;
  ColorScheme get colors => Theme.of(this).colorScheme;
  Demo get model => ProviderScope.containerOf(this, listen: false).read(demo);
}

final routerProvider = Provider((ref) {
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (c, s) => const Welcome()),
      for (final name in [
        'roles',
        'login',
        'register',
        'forgot',
        'pair',
        'setup',
        'language',
        'access',
        'settings',
      ])
        GoRoute(path: '/$name', builder: (c, s) => Access(name)),
      GoRoute(
        path: '/hub/:page',
        builder: (c, s) => Hub(int.parse(s.pathParameters['page']!)),
      ),
      GoRoute(
        path: '/album',
        builder: (c, s) => Album(initial: s.extra as String?),
      ),
      GoRoute(
        path: '/memory',
        builder: (c, s) => MemoryPage(s.extra as Memory),
      ),
      GoRoute(path: '/edit', builder: (c, s) => Editor(s.extra)),
      GoRoute(path: '/intake', builder: (c, s) => const Intake()),
      GoRoute(path: '/music', builder: (c, s) => Music(s.extra as int? ?? 0)),
      GoRoute(path: '/routine', builder: (c, s) => const Routine()),
      GoRoute(path: '/alerts', builder: (c, s) => const Alerts()),
      GoRoute(path: '/progress', builder: (c, s) => const Progress()),
      GoRoute(
        path: '/game/:id',
        builder: (c, s) =>
            Play(int.parse(s.pathParameters['id']!), key: ValueKey(s.uri.path)),
      ),
      GoRoute(path: '/chat', builder: (c, s) => const Chat()),
      GoRoute(path: '/voice', builder: (c, s) => const Voice()),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

class Nivara extends ConsumerWidget {
  const Nivara({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final m = ref.watch(demo);
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'NIVARA',
      routerConfig: ref.watch(routerProvider),
      locale: Locale(m.language),
      supportedLocales: languages.keys.map((x) => Locale(x)),
      localizationsDelegates: const [
        Words(),
        ...GlobalMaterialLocalizations.delegates,
      ],
      theme: design(m),
      themeAnimationDuration: m.reduced
          ? Duration.zero
          : const Duration(milliseconds: 180),
      builder: (c, child) {
        final media = MediaQuery.of(c);
        return MediaQuery(
          data: media.copyWith(
            disableAnimations: m.reduced || media.disableAnimations,
            textScaler: TextScaler.linear(
              media.textScaler.scale(16) / 16 * m.scale,
            ),
          ),
          child: child!,
        );
      },
    );
  }
}
