import 'dart:convert';
import 'dart:io';

import 'package:nivara_server/server.dart';
import 'package:nivara_server/src/generated/serverpod.dart';
import 'package:test/test.dart';

ServerConfig local() => ServerConfig(
  port: 0,
  publicHost: 'localhost',
  publicPort: 0,
  publicScheme: 'http',
);

void main() {
  test(
    'production web fallback preserves managed ports and trusted origins',
    () {
      final config = ServerpodConfig(apiServer: local(), runMode: 'production');
      expect(nivaraConfig(config).webServer!.port, 8082);
      final managed = nivaraConfig(
        config.copyWith(
          webServer: local(),
          allowedOrigins: ['https://example.org'],
        ),
      );
      expect(managed.webServer!.port, 0);
      expect(managed.allowedOrigins, contains('https://example.org'));
    },
  );

  test(
    'release bundle, SPA navigation and authenticated API preflight',
    () async {
      final pod = Serverpod(
        [],
        config: nivaraConfig(
          ServerpodConfig(
            runMode: 'production',
            apiServer: local(),
            webServer: local(),
          ),
        ),
      );
      registerFlutterApp(pod);
      await pod.start(runInGuardedZone: false);
      addTearDown(() => pod.shutdown(exitProcess: false));
      final client = HttpClient();
      addTearDown(() => client.close(force: true));
      Future<String> get(String path) async {
        final response = await (await client.get(
          'localhost',
          pod.webServer.port!,
          path,
        )).close();
        expect(response.statusCode, 200, reason: path);
        return utf8.decoder.bind(response).join();
      }

      final index = await get('/');
      expect(index, contains('<base href="/">'));
      expect(await get('/hub/3'), index);
      for (final path in [
        '/flutter_bootstrap.js',
        '/game_voice.js',
        '/manifest.json',
      ]) {
        expect(await get(path), isNot(contains('<!DOCTYPE html>')));
      }
      final js = await get('/main.dart.js');
      expect(js.contains('https://nivara.api.serverpod.space/'), isTrue);
      expect(js.contains('sk-or-v1-'), isFalse);
      const origin = 'https://nivara.serverpod.space';
      final req = await client.open(
        'OPTIONS',
        'localhost',
        pod.server.port,
        '/emailIdp',
      );
      req.headers.set('Origin', origin);
      req.headers.set('Access-Control-Request-Method', 'POST');
      req.headers.set(
        'Access-Control-Request-Headers',
        'authorization,content-type',
      );
      final res = await req.close();
      await res.drain<void>();
      expect(res.statusCode, inInclusiveRange(200, 299));
      // Serverpod defaults to wildcard CORS for bearer tokens, without cookies.
      expect(
        res.headers.value('access-control-allow-origin'),
        anyOf(origin, '*'),
      );
      expect(
        res.headers.value('access-control-allow-headers')?.toLowerCase(),
        contains('authorization'),
      );
    },
    skip: File('web/app/index.html').existsSync()
        ? false
        : 'Run serverpod run flutter_build first',
  );
}
