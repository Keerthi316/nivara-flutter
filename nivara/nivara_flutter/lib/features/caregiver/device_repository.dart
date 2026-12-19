import 'dart:typed_data';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:nivara_client/nivara_client.dart';
import '../../client.dart';

/// Patient navigation owns the choice to pair, restore or forget this device.
/// No account credential is converted to a patient token.
class DeviceRepository {
  static const _storage = FlutterSecureStorage();
  static const _key = 'nivara.paired.device.v1';
  final EndpointDevice _api;
  DeviceRepository() : _api = client.device;
  Future<void> forget() => _storage.delete(key: _key);
  Future<CareProfile> pair(String code) async {
    final token = await _api.pair(code.trim());
    final profile = await _api.profile(token);
    await _storage.write(key: _key, value: token);
    return profile;
  }

  Future<T> _request<T>(Future<T> Function(String token) call) async {
    final token = await _storage.read(key: _key);
    if (token == null) throw CareError(code: 'unpaired');
    try {
      return await call(token);
    } on CareError catch (e) {
      if (e.code == 'denied' && await _storage.read(key: _key) == token) {
        await forget();
      }
      rethrow;
    }
  }

  Future<List<PatientMemory>> album() => _request(client.companion.album);
  Future<List<CareNotice>> routine() => _request(client.companion.routine);
  Future<void> complete(int patient, int id, String day, bool done) =>
      _request((t) => client.companion.complete(patient, t, id, day, done));
  Future<String> ask(int patient, String question) =>
      _request((t) => client.companion.ask(patient, t, question));
  Future<CareProfile> restore() => _request(_api.profile);
  Future<void> help() => _request(_api.help);
  Future<List<CareNotice>> reminders() => _request(_api.reminders);
  Future<void> respond(int id, bool done) =>
      _request((t) => _api.respond(t, id, done));
  Future<ByteData> tune(int id) => _request((t) => _api.tune(t, id));
  Future<ByteData> photo(int id) => _request((t) => _api.photo(t, id));
  Future<List<Difficulty>> library() => _request(_api.library);
  Future<Difficulty?> recommend(String mood, bool simple, String? favourite) =>
      _request((t) => _api.recommend(t, mood, simple, favourite));
  Future<PlayView> start(Difficulty d, String language) =>
      _request((t) => _api.start(t, d.game, d.level, language));
  Future<PlayView> move(
    PlayView v,
    String request,
    String move,
    List<int> picks,
    String text,
  ) => _request(
    (t) => _api.action(t, v.key, v.revision, request, move, picks, text),
  );
}
