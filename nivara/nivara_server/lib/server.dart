import 'dart:io';

import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/generated/serverpod.dart';

// Cloud manages its own configuration and excludes config/production.yaml.
ServerpodConfig nivaraConfig(ServerpodConfig config) {
  if (config.runMode != 'production') return config;
  return config.copyWith(
    webServer:
        config.webServer ??
        ServerConfig(
          port: 8082,
          publicHost: 'nivara.serverpod.space',
          publicScheme: 'https',
          publicPort: 443,
        ),
    allowedOrigins: {
      ...?config.allowedOrigins,
      'https://nivara.serverpod.space',
    }.toList(),
  );
}

void registerFlutterApp(Serverpod pod) {
  final app = Directory('web/app');
  // Local App Studio sessions may use Flutter's own development server.
  if (pod.config.webServer == null ||
      !File('web/app/index.html').existsSync()) {
    if (pod.config.runMode == 'production') {
      throw StateError(
        'Missing web server or web/app/index.html. Run flutter_build.',
      );
    }
    return;
  }
  pod.webServer.addRoute(FlutterRoute(app, enableWasmHeaders: false));
}

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod. The generated Serverpod class is already connected
  // with your project's generated code.
  final pod = Serverpod(args, configOverride: nivaraConfig);

  // Local Windows builds select the Dart Argon2 provider via the workspace
  // override. Email and JWT settings stay identical across providers.
  // Token managers will be used to validate and issue authentication keys,
  // and the identity providers will be the authentication options available for users.
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      // Use JWT for authentication keys towards the server.
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      // Configure the email identity provider for email/password authentication.
      // The default setup works with Serverpod Cloud without configuration. In
      // development the verification codes are logged to the console, and in
      // staging and production they are sent through the Serverpod Cloud email
      // service. If you want to use a custom provider for sending emails, use
      // `EmailIdpConfigFromPasswords`.
      ServerpodCloudEmailIdpConfig(
        appDisplayName: 'nivara',
      ),
    ],
  );

  // Configure cloud storage.
  // This setup works with Serverpod Cloud without extra configuration.
  // If you want to use a custom provider for cloud storage, replace these
  // with your preferred provider.
  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  registerFlutterApp(pod);
  // Start the server.
  await pod.start();
}
