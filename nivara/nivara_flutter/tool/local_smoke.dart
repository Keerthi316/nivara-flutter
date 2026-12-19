import 'dart:io';
import 'package:nivara_client/nivara_client.dart';

Future<void> main() async {
  final api = Client('http://127.0.0.1:8180/');
  try {
    final reply = await api.greeting.hello('local');
    if (reply.message != 'Hello local') throw StateError('Unexpected greeting');
    try {
      await api.care.patients();
      throw StateError('Anonymous access allowed');
    } on ServerpodClientUnauthorized {
      stdout.writeln('Caregiver authentication enforced');
    }
    try {
      await api.device.profile('invalid-synthetic-input');
      throw StateError('Invalid pairing accepted');
    } on CareError catch (e) {
      if (e.code != 'denied') rethrow;
      stdout.writeln('Invalid device denied');
    }
  } finally {
    api.close();
  }
}
