# Windows development adapter

This local package adapts the BSD-licensed serverpod_argon2 0.1.0 Dart API and PHC codec. See LICENSE. PointyCastle 4.0.0 handles Argon2 v1.3 instead of a native library. The adapter forwards the original type, salt, secret, associated data, memory, iterations, lanes and output length. Serverpod still controls challenge generation, verification and token storage.

The workspace pubspec_overrides.yaml selects this adapter for local development. Exclude that override from production builds and resolve dependencies again to use the standard Serverpod package. Do not change Windows Application Control for this project.
