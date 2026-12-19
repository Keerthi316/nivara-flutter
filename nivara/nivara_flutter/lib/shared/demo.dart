import 'package:nivara_client/nivara_client.dart';
import '../client.dart';
import '../features/caregiver/device_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

const codes = ['pairs', 'timeline', 'family', 'scene', 'recall'];
const memoryKinds = [
  'person',
  'event',
  'place',
  'object',
  'interest',
  'routine',
];
const alertLabels = {
  'open': 'Unread',
  'resolved': 'Resolved',
  'read': 'Read',
  'dismissed': 'Dismissed',
};
const categories = [
  'People',
  'Stories',
  'Places',
  'Things',
  'Interests',
  'Routine',
];
const kinds = [
  'Medicine',
  'Water',
  'Meal',
  'Appointment',
  'Movement',
  'Activity',
];
const games = [
  'Memory Match',
  'Memory Timeline',
  'Family Member Recognition',
  'Match It',
  'Speak & Recall',
];
const instructions = [
  'Turn over two cards to match familiar objects',
  'Oldest first',
  'Who is this?',
  'Choose the objects you use for an activity',
  'Listen, speak, type or choose an answer',
];
const tracks = ['Morning light', 'By the lake'];

class Memory {
  BookEntry? record;
  int? id;
  String name, kind, story, relation, date;
  int pic;
  Uint8List? bytes;
  bool included;
  int? audio;
  Memory(
    this.name,
    this.kind,
    this.pic,
    this.story, {
    this.relation = '',
    this.date = '',
    this.included = true,
    this.audio,
    this.bytes,
  });
}

class Task {
  int? id;
  String name, kind, repeat;
  int minutes;
  DateTime day;
  final completed = <String>{};
  Task(
    this.name,
    this.kind,
    this.minutes, {
    this.repeat = 'Daily',
    DateTime? day,
  }) : day = day ?? DateTime.now();
  String key(DateTime d) => '${d.year}-${d.month}-${d.day}';
  bool visible(DateTime d) =>
      !DateTime(
        d.year,
        d.month,
        d.day,
      ).isBefore(DateTime(day.year, day.month, day.day)) &&
      (repeat == 'Daily' ||
          (repeat == 'Weekly' ? day.weekday == d.weekday : key(d) == key(day)));
  bool done(DateTime d) => completed.contains(key(d));
}

class Notice {
  int? id;
  String title, detail, state = 'Unread';
  Notice(this.title, this.detail);
}

class Draft {
  Memory memory;
  String quote, status = 'Pending';
  Draft(this.memory, this.quote);
}

typedef Score = ({
  int game,
  bool completed,
  int hints,
  int attempts,
  int hits,
  double seconds,
  DateTime at,
});

class DemoRepository {
  final memories = <Memory>[];
  final tasks = <Task>[];
  final notices = <Notice>[];
  final scores = <Score>[];
  final chat = <({bool mine, String text})>[];
  final favourites = <int>{};
}

final demo = ChangeNotifierProvider<Demo>((ref) => Demo());

class Demo extends ChangeNotifier {
  late final device = DeviceRepository();
  CareProfile? profile;
  int get id => profile!.id!;
  int epoch = 0;
  int? suggestion;
  void clear() {
    epoch++;
    profile = null;
    repo = DemoRepository();
    name = '';
    mood = '';
    suggestion = null;
    notifyListeners();
  }

  Future<void> load(CareProfile selected, {required bool asCaregiver}) async {
    final generation = ++epoch;
    final same = profile?.id == selected.id && caregiver == asCaregiver;
    final data = DemoRepository();
    final pid = selected.id!;
    final p = asCaregiver
        ? (await client.care.patients()).firstWhere((x) => x.id == pid)
        : await device.restore();
    if (p.id != pid) throw StateError('Patient changed');
    final rows = asCaregiver ? await client.care.book(pid) : <BookEntry>[];
    final album = asCaregiver
        ? [
            for (final e in rows)
              PatientMemory(
                id: e.id!,
                kind: e.kind,
                name: e.name,
                detail: e.detail,
                relationship: e.relationship,
                date: e.date,
                audioTrack: e.audioTrack,
              ),
          ]
        : await device.album();
    for (final e in album) {
      final i = memoryKinds.indexOf(e.kind);
      if (i < 0) continue;
      final original = rows.where((x) => x.id == e.id).firstOrNull;
      final item =
          Memory(
              e.name,
              categories[i],
              -1,
              e.detail,
              relation: e.relationship ?? '',
              date: e.date ?? '',
              included: original?.included ?? true,
              audio: e.audioTrack,
            )
            ..record = original
            ..id = e.id;
      data.memories.add(item);
    }
    final notices = asCaregiver
        ? await client.care.notices(pid)
        : await device.routine();
    for (final n in notices) {
      final d = n.at.toLocal();
      if (n.kind == 'reminder') {
        final task = Task(
          n.title,
          n.category ?? 'Activity',
          d.hour * 60 + d.minute,
          day: d,
          repeat: n.recurrence ?? 'Once',
        )..id = n.id;
        if (n.status == 'done') task.completed.add(task.key(d));
        for (final day in n.daysDone ?? <String>[]) {
          task.completed.add(task.key(DateTime.parse(day)));
        }
        data.tasks.add(task);
      } else {
        data.notices.add(
          Notice(n.title, d.toString())
            ..id = n.id
            ..state = alertLabels[n.status] ?? 'Unread',
        );
      }
    }
    if (asCaregiver) {
      final end = DateTime.now().toUtc();
      for (final score in await client.care.progress(
        pid,
        end.subtract(const Duration(days: 30)),
        end,
      )) {
        final index = codes.indexOf(score.game);
        if (index < 0 && score.game != 'reveal') continue;
        data.scores.add((
          game: index,
          completed: score.completed,
          hints: score.hints,
          attempts: score.attempts,
          hits: (score.attempts * score.accuracy).round(),
          seconds:
              score.durationMs /
              1000 /
              (score.attempts == 0 ? 1 : score.attempts),
          at: score.at.toLocal(),
        ));
      }
    }
    if (generation != epoch) return;
    if (same) {
      data.chat.addAll(repo.chat);
      data.favourites.addAll(repo.favourites);
    }
    caregiver = asCaregiver;
    name = p.preferredName;
    profile = p;
    repo = data;
    notifyListeners();
  }

  Future<void> reload() => load(profile!, asCaregiver: caregiver);
  Future<void> recommend(String value) async {
    final current = epoch;
    final next = await device.recommend(value, simple, codes[favourite]);
    if (current == epoch) {
      mood = value;
      suggestion = next == null ? null : codes.indexOf(next.game);
      notifyListeners();
    }
  }

  Future<void> toggle(Task task, DateTime date) async {
    final day = DateTime(
      date.year,
      date.month,
      date.day,
    ).toIso8601String().split('T').first;
    if (caregiver) {
      await client.companion.complete(
        id,
        null,
        task.id!,
        day,
        !task.done(date),
      );
    } else {
      await device.complete(id, task.id!, day, !task.done(date));
    }
    await reload();
  }

  Future<void> alert(Notice n, String state) async {
    await client.companion.alertState(
      id,
      n.id!,
      alertLabels.entries.firstWhere((x) => x.value == state).key,
    );
    n.state = state;
    notifyListeners();
  }

  DemoRepository repo = DemoRepository();
  SharedPreferences? prefs;
  String language = 'en',
      theme = 'Light',
      mood = '',
      name = '',
      carer = 'Caregiver';
  bool caregiver = false, simple = false, reduced = false;
  double scale = 1;
  int favourite = 0;
  Demo([this.prefs]) {
    language = prefs?.getString('language') ?? 'en';
    theme = prefs?.getString('theme') ?? 'Light';
    simple = prefs?.getBool('simple') ?? false;
    reduced = prefs?.getBool('reduced') ?? false;
    scale = prefs?.getDouble('scale') ?? 1;
    const old = ['pairs', 'timeline', '', 'family', 'scene', 'recall'];
    final i = prefs?.getInt('favourite') ?? 0;
    final code =
        prefs?.getString('favouriteGame') ??
        (i >= 0 && i < old.length ? old[i] : 'pairs');
    favourite = codes.contains(code) ? codes.indexOf(code) : 0;
  }
  void change([void Function()? action]) {
    action?.call();
    notifyListeners();
  }

  void save() {
    prefs?.setString('language', language);
    prefs?.setString('theme', theme);
    prefs?.setBool('simple', simple);
    prefs?.setBool('reduced', reduced);
    prefs?.setDouble('scale', scale);
    prefs?.setString('favouriteGame', codes[favourite]);
    notifyListeners();
  }

  List<Task> tasks(DateTime date) =>
      repo.tasks.where((t) => t.visible(date)).toList()
        ..sort((a, b) => a.minutes.compareTo(b.minutes));
}
