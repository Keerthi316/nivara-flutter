import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

Never fail([String code = 'denied']) => throw CareError(code: code);
String actor(Session s) =>
    s.authenticated?.userIdentifier ?? fail('unauthenticated');
DateTime now() => DateTime.now().toUtc();
String randomKey([int count = 32]) {
  final random = Random.secure();
  return base64Url
      .encode(List.generate(count, (_) => random.nextInt(256)))
      .replaceAll('=', '');
}

String hash(String value) => sha256.convert(utf8.encode(value)).toString();
const roles = ['VIEWER', 'EDITOR', 'OWNER'];
Future<CareProfile> access(
  Session s,
  int id, {
  int minimum = 0,
  Transaction? tx,
}) async {
  final profile =
      await CareProfile.db.findById(
        s,
        id,
        transaction: tx,
        lockMode: tx == null ? null : LockMode.forUpdate,
      ) ??
      fail();
  final grant = await CareGrant.db.findFirstRow(
    s,
    where: (t) => t.patientId.equals(id) & t.actor.equals(actor(s)),
    transaction: tx,
  );
  if (grant == null || roles.indexOf(grant.role) < minimum) fail();
  return profile;
}

Future<CareDevice> device(Session s, String token, {Transaction? tx}) async {
  final d = await CareDevice.db.findFirstRow(
    s,
    where: (t) => t.digest.equals(hash(token)),
    transaction: tx,
    lockMode: tx == null ? null : LockMode.forUpdate,
  );
  if (d == null || !d.paired || d.revoked || !d.expires.isAfter(now())) fail();
  return d;
}

Future<void> bump(Session s, CareProfile p, Transaction tx) async {
  p.version++;
  await CareProfile.db.updateRow(s, p, transaction: tx);
}

Future<List<BookEntry>> entries(Session s, int id, {Transaction? tx}) =>
    BookEntry.db.find(
      s,
      where: (t) => t.patientId.equals(id) & t.archived.equals(false),
      transaction: tx,
    );
Future<BookEntry> entry(
  Session s,
  int patient,
  int id, {
  Transaction? tx,
}) async {
  final e = await BookEntry.db.findById(s, id, transaction: tx);
  if (e == null || e.patientId != patient || e.archived) fail();
  return e;
}
