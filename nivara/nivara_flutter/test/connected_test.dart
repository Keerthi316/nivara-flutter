// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nivara/app/app.dart';
import 'package:nivara/shared/demo.dart';
import 'package:nivara_client/nivara_client.dart';

import 'package:nivara/client.dart' show client;
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

void main() {
  setUpAll(() {
    client = Client('http://localhost:8180/')
      ..authSessionManager = FlutterAuthSessionManager();
  });
  for (final role in ['Patient', 'Caregiver']) {
    testWidgets('$role offers separate sign in and sign up', (t) async {
      await t.pumpWidget(const ProviderScope(child: Nivara()));
      await t.pumpAndSettle();
      for (final label in ['Get started', role]) {
        await t.ensureVisible(find.text(label));
        await t.tap(find.text(label));
        await t.pumpAndSettle();
      }
      expect(find.text('Pairing code'), findsNothing);
      expect(find.text('Sign in'), findsOneWidget);
      await t.tap(find.text('Sign up'));
      await t.pumpAndSettle();
      expect(find.text('Create your account'), findsOneWidget);
      expect(find.text('Explore demo'), findsNothing);
      expect(find.textContaining('246810'), findsNothing);
    });
  }
  testWidgets('merged shell uses selected profile and protected routes', (
    t,
  ) async {
    final box = ProviderContainer();
    addTearDown(box.dispose);
    await t.pumpWidget(
      UncontrolledProviderScope(container: box, child: const Nivara()),
    );
    await t.pumpAndSettle();
    final router = box.read(routerProvider);
    router.go('/hub/0');
    await t.pumpAndSettle();
    expect(find.text('Get started'), findsOneWidget);
    final m = box.read(demo);
    m.profile = CareProfile(
      id: 1,
      fullName: 'Example',
      preferredName: 'Example',
      language: 'en',
      timezone: 'Asia/Kolkata',
      version: 0,
      synthetic: true,
    );
    m.name = 'Example';
    m.change();
    router.go('/hub/0');
    await t.pumpAndSettle();
    expect(find.textContaining('Example'), findsOneWidget);
    router.go('/intake');
    await t.pumpAndSettle();
    expect(find.textContaining('OpenRouter'), findsNothing);
    m.change(() => m.caregiver = true);
    router.go('/intake');
    await t.pumpAndSettle();
    expect(
      find.text('Allow OpenRouter to process this text once'),
      findsOneWidget,
    );
    await t.pumpWidget(const SizedBox());
  });
}
