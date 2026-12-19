# NIVARA local development

Use the generated workspace under nivara. The original Spring project is a read-only functional reference. There is no Cloud deployment in this workflow. Use only synthetic inputs. A native device and server must be on a trusted local test network. Keep real records off this HTTP setup.

## Windows PowerShell

Use App Studio's installed Flutter and Serverpod CLI 4.2.0. The local SDK may need these PATH entries. Run from the repository root.

~~~powershell
$env:FLUTTER_ROOT="$HOME/develop/flutter"
$env:Path="$env:FLUTTER_ROOT/bin;$HOME/AppData/Local/Dart/install/bin;$env:Path"
$env:PUB_CACHE="$HOME/AppData/Local/Pub/Cache"
$dart="$env:FLUTTER_ROOT/bin/cache/dart-sdk/bin/dart.exe"
Set-Location nivara/nivara_server
./local_postgres.ps1 -Bin "$PWD/.serverpod/pgsql/bin"
serverpod runner start --no-docker
Invoke-WebRequest http://localhost:8180/readyz | Select-Object StatusCode
& $dart analyze lib test
& $dart test -j 1 -r expanded
Set-Location ../nivara_flutter
& $dart analyze lib test
& $dart "$env:FLUTTER_ROOT/bin/cache/flutter_tools.snapshot" --no-version-check test --no-pub test/caregiver_test.dart test/member1
flutter devices
flutter run --dart-define=SERVER_URL=http://10.0.2.2:8180/
~~~

The final command targets an Android emulator. Use localhost on an iOS simulator on the server Mac. Use the development host LAN address on a physical device with appropriate network access. The app reads SERVER_URL through the single generated client bootstrap. API and Insights use ports 8180 and 8181 because 8080 was occupied.

## Database and credentials

Windows policy blocked the packaged embedded database initializer. Serverpod 4.2.0 queried pg_index.indnullsnotdistinct, absent on the available PostgreSQL 14 instance. Use an installed PostgreSQL 16 bin directory with local_postgres.ps1. Separate loopback-only data directories live under the ignored .serverpod directory on 8090 (development) and 18090 (tests). Each isolated cluster uses its postgres database. Never point tests at development. The script reads the existing local config/passwords.yaml database entries without echoing them. Use App Studio-generated local secrets for new machines. Never add secrets to Git. No custom credential values belong in Flutter.

For schema changes edit the source .spy.yaml models. The runner generates code. Without MCP, use serverpod generate and serverpod create-migration in nivara_server. For a standalone migration run use dart bin/main.dart --role maintenance --apply-migrations. Never hand-edit generated client, schema or test tools.

OPENROUTER_API_KEY and OPENROUTER_MODEL are optional server process environment variables. Without both, choose manual memory entry. Real provider testing requires explicit consent. Never send photos through extraction. Gnani is unconfigured.

## Manual acceptance checklist

1. Sign in with a synthetic caregiver account. Restore the session, sign out and verify access is cleared.
2. Load synthetic Lakshmi Rao twice. Confirm one patient, 23 book entries, five reminders and private media. Switch accounts and verify access is denied without a grant.
3. Add a memory, attach a JPEG and check the preview. Submit a paragraph with explicit sharing consent. Correct selected candidates, approve them and verify the book before enabling a game.
4. Pair via Member 2's device view. Verify help and reminder responses, all six game results, repeated finish, stale album recovery and post-revocation denial.
5. Restart locally, verify persisted records, then repeat on Android and iOS. Verify notification delivery separately. Polling while the caregiver dashboard is active is the only implemented alert transport.

## Verification report

The original CLI generated migration 20261219111013473. The bundled initializer was blocked by Windows Application Control. The standalone PostgreSQL 16.16 distribution was verified against the EDB SHA-256 checksum and initialized in two separate local directories. The fallback HTTP adapter loaded after the native adapter was unavailable. Development migrations applied and GET /readyz returned 200. From nivara_flutter run dart tool/local_smoke.dart to check the live generated greeting, unauthenticated caregiver denial and invalid device rejection.

The server suite passed 30 tests, including three new PostgreSQL integration cases, 26 Member 1 cases and the existing greeting test. The synthetic extraction test substitutes provider output only in test mode. The demo integration case verifies 23 entries, five reminders, 20 available levels, a sample tune, six distinct game results, scoped photo retrieval and album invalidation. Some endpoint rounds use skip. Game unit tests use correct answers. The Flutter suite passed two widget tests with fake adapters, including patient switching and transcript confirmation. Server and Flutter lib/test analysis passed.

Manual acceptance remains open. No Android device or emulator, Mac or iOS simulator was available. Browser and desktop targets do not establish native behavior. No live provider, verified email round trip, push, actual camera, physical device, concurrency stress or server restart persistence test was performed. Current limits include transient draft and round storage, no scheduler for recurring reminders, no escalation or dismiss workflow, no persistent conversation service, no native remote push, simplified profile fields, limited audit metadata and no general song upload. Roles are enforced at the server. No account directory lookup is performed before granting access. Review the proposed contract before connecting patient navigation.

## Changed areas

- nivara_server/lib/src/care and nivara_server/test/integration/care_test.dart contain models, access checks, operations and endpoint tests.
- nivara_server/demo contains only synthetic data and the two original supplied photo sheets. The demo loader is explicit and limited to development or test.
- nivara_server/config/development.yaml, config/test.yaml, local_postgres.ps1, pubspec.yaml and migrations configure local operation.
- The CLI regenerated nivara_client, server bindings and test helpers.
- nivara_flutter/lib/features/caregiver, lib/main.dart, lib/client.dart, lib/screens/sign_in_screen.dart, test/caregiver_test.dart, tool/local_smoke.dart, assets/config.json, ios/Runner/Info.plist and package metadata support the caregiver app and device handoff.
