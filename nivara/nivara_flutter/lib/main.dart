import 'client.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'shared/demo.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  final prefs = await SharedPreferences.getInstance();
  runApp(
    ProviderScope(
      overrides: [demo.overrideWith((ref) => Demo(prefs))],
      child: const Nivara(),
    ),
  );
}
