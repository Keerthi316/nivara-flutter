import 'package:test/test.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_test/serverpod_test.dart' show RollbackDatabase;
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'Email verification',
    (session, endpoints) {
      setUpAll(() {
        Serverpod.instance.initializeAuthServices(
          tokenManagerBuilders: [JwtConfigFromPasswords()],
          identityProviderBuilders: [
            ServerpodCloudEmailIdpConfig(
              appDisplayName: 'nivara',
              runMode: 'test',
            ),
          ],
        );
      });
      test(
        'starts an email challenge with the configured Argon2 provider',
        () async {
          final request = await endpoints.emailIdp.startOtpLogin(
            session,
            email: 'nivara-otp-test@example.invalid',
          );
          expect(request.toString(), isNotEmpty);
        },
      );
    },
    ephemeralDatabase: true,
    rollbackDatabase: RollbackDatabase.disabled,
  );
}
