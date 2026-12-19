import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

const categories = ['People', 'Stories', 'Places', 'Things'];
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
  'Reveal & Remember',
  'Family recognition',
  'Match It',
  'Speak & Recall',
];
const instructions = [
  'Find pairs',
  'Oldest first',
  'Uncover the picture',
  'Who is this?',
  'Choose the matching picture',
  'Name this picture',
];
const tracks = ['Morning light', 'By the lake'];

class Memory {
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
  final memories = [
    Memory(
      'Nila',
      'People',
      1,
      'We make flower patterns together.',
      relation: 'Daughter',
    ),
    Memory('Dev', 'People', 2, 'We walk by the lake.', relation: 'Husband'),
    Memory('Ishan', 'People', 3, 'We listen to music.', relation: 'Son'),
    Memory('By the lake', 'Places', 4, 'We walk by the lake.', audio: 1),
    Memory('Veranda', 'Places', 5, 'Our quiet corner.'),
    Memory('Radio', 'Things', 6, 'We listen to music.', audio: 0),
    Memory(
      'Flower festival',
      'Stories',
      7,
      'We make flower patterns together.',
      date: '2018-08-24',
    ),
    Memory(
      'Family picnic',
      'Stories',
      8,
      'A picnic under the big tree.',
      date: '2023-02-12',
    ),
    Memory(
      'Boat ride',
      'Stories',
      4,
      'Our quiet morning on the lake.',
      date: '2021-06-05',
    ),
  ];
  final tasks = [
    Task('Breakfast', 'Meal', 480),
    Task('Water', 'Water', 600),
    Task('Walk', 'Movement', 660),
    Task('Music', 'Activity', 900),
    Task('Medicine', 'Medicine', 1080),
    Task('Appointment', 'Appointment', 1140, repeat: 'Weekly'),
  ];
  final notices = [
    Notice('Water', 'Time for water.'),
    Notice('Family picnic', 'New memory'),
    Notice('Walk', 'Completed')..state = 'Read',
  ];
  final scores = <Score>[
    for (int i = 1; i <= 6; i++)
      (
        game: i % 6,
        completed: i != 3,
        hints: i % 3,
        attempts: 5,
        hits: i == 3 ? 1 : 4,
        seconds: 3 + i / 2,
        at: DateTime.now().subtract(Duration(days: i)),
      ),
  ];
  final drafts = <Draft>[];
  final chat = <({bool mine, String text})>[];
  final favourites = <int>{};
}

final demo = ChangeNotifierProvider<Demo>((ref) => Demo());

class Demo extends ChangeNotifier {
  final repo = DemoRepository();
  SharedPreferences? prefs;
  String language = 'en',
      theme = 'Light',
      mood = '',
      name = 'Tara',
      carer = 'Nila';
  bool caregiver = false, simple = false, reduced = false;
  double scale = 1;
  int favourite = 0;
  Demo([this.prefs]) {
    language = prefs?.getString('language') ?? 'en';
    theme = prefs?.getString('theme') ?? 'Light';
    simple = prefs?.getBool('simple') ?? false;
    reduced = prefs?.getBool('reduced') ?? false;
    scale = prefs?.getDouble('scale') ?? 1;
    favourite = prefs?.getInt('favourite') ?? 0;
    repo.tasks.first.completed.add(repo.tasks.first.key(DateTime.now()));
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
    prefs?.setInt('favourite', favourite);
    notifyListeners();
  }

  List<Task> tasks(DateTime date) =>
      repo.tasks.where((t) => t.visible(date)).toList()
        ..sort((a, b) => a.minutes.compareTo(b.minutes));
  void toggle(Task t, DateTime d) {
    final k = t.key(d);
    if (!t.completed.remove(k)) t.completed.add(k);
    notifyListeners();
  }

  void decide(Draft d, bool accept) {
    if (d.status != 'Pending') return;
    d.status = accept ? 'Approved' : 'Rejected';
    if (accept) repo.memories.add(d.memory);
    notifyListeners();
  }
}
