# NIVARA web deployment

The API and website use separate listeners. Serverpod 4.2.0 checks both the
web configuration and the registered app in `Features.enableWebServer`.
Previously no app was registered, so the API could pass health checks while
the web proxy had no listener. Cloud manages the YAML configuration and
excludes local production.yaml. Editing that file alone cannot fix the site.

## Changed files

Paths below are relative to nivara/nivara_server.

- `config/production.yaml` names the HTTPS API and website. Their internal
  ports are 8080 and 8082. Public HTTPS uses port 443.
- `config/development.yaml` adds local port 8182 alongside the API on 8180.
- `lib/server.dart` preserves Cloud's supplied listener, provides a production
  fallback and allows the website origin. FlutterRoute serves only web/app
  and falls back to index.html for client routes. The JS build does not
  require WASM isolation headers. Existing JWT bearer authentication stays
  enabled. Serverpod permits wildcard HTTP CORS for non-cookie clients.
- `pubspec.yaml` passes the production SERVER_URL to both web build scripts.
  The existing Flutter getServerUrl reads it ahead of assets/config.json.
  Local App Studio and native builds retain their existing settings.
- `scloud.yaml` runs `tool/check_cloud.dart` after generation and compilation.
  It checks the hosted lock entry, key assets, API URL and OpenRouter key prefix.
- `test/integration/web_app_test.dart` tests config and the release app with
  local ephemeral HTTP ports, without touching patient records.
- This guide is `../WEB_DEPLOYMENT.md`.

## Build and validate

From the repository root in PowerShell, ensure the local-only
`nivara/pubspec_overrides.yaml` is inactive. Keep private settings on the
server. Never pass API keys through Flutter defines or assets.

    Set-Location nivara/nivara_flutter
    flutter pub get --enforce-lockfile
    flutter test --no-pub
    Set-Location ../nivara_server
    serverpod run flutter_build
    dart tool/check_cloud.dart
    dart analyze lib/server.dart tool test/integration/web_app_test.dart
    dart test test/ai test/integration/web_app_test.dart
    serverpod cloud deploy nivara --wet-run --output=.dart_tool/nivara-check.zip

The HTTP test skips if the bundle is absent, so run the build first.
The staged release app targets the live API, even if served from a local
server. For local data use start_local.ps1 and the Flutter development app.
For Android or iOS production builds, pass the same public
`--dart-define=SERVER_URL=https://nivara.api.serverpod.space/` to Flutter.

## Deploy and check

From nivara/nivara_server after validating the archive, run
`serverpod cloud deploy nivara`. Check the following with HTTP GET.

- https://nivara.serverpod.space/ should return HTML containing flutter_bootstrap.js.
- https://nivara.serverpod.space/hub/3 should return the same shell. Account
  access is still enforced by the app and API.
- https://nivara.serverpod.space/main.dart.js should return JavaScript.
- https://nivara.api.serverpod.space/ should still return OK.

Check sign-in with an authorized test account. A successful shell response
does not verify email delivery, patient data, or mobile device behavior.

## Local Windows only

Keep the existing tool/argon2_dart adapter and pubspec_overrides.windows.bak
separate from releases. For Windows development only, copy that backup to
pubspec_overrides.yaml in nivara if no override already exists, then run
flutter pub get in nivara_flutter. Before release, move the local override
out of the workspace and run flutter pub get again to restore hosted
serverpod_argon2 0.1.0. Review the lock diff before deploying.

References: [Serverpod FlutterRoute](https://docs.serverpod.dev/concepts/web-server/flutter-web)
and [server ports](https://docs.serverpod.dev/concepts/server-fundamentals/your-serverpod-project).
