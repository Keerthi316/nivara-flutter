import 'dart:io';

// Run after Flutter resolves the workspace and before Cloud zips it.
void main() {
  final lock = File('../pubspec.lock').readAsStringSync();
  final argon = RegExp(
    r'^  serverpod_argon2:\r?\n(?:    [^\n]*\n)+',
    multiLine: true,
  ).firstMatch(lock)?.group(0);
  if (argon == null ||
      !argon.contains('source: hosted') ||
      !argon.contains('name: serverpod_argon2')) {
    throw StateError(
      'Disable the Windows pubspec_overrides.yaml and run '
      'flutter pub get in nivara_flutter before deploying.',
    );
  }
  for (final name in [
    'index.html',
    'flutter_bootstrap.js',
    'main.dart.js',
    'game_voice.js',
    'assets/AssetManifest.bin',
    'assets/assets/family.png',
  ]) {
    if (File('web/app/$name').lengthSync() == 0) {
      throw StateError('Empty web asset: $name');
    }
  }
  final js = File('web/app/main.dart.js').readAsStringSync();
  if (!js.contains('https://nivara.api.serverpod.space/') ||
      js.contains('sk-or-v1-')) {
    throw StateError(
      'Check the API URL and remove private keys from the web build.',
    );
  }
}
