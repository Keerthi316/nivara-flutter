import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';
import '../ai/review.dart';
import 'access.dart';

class CompanionEndpoint extends Endpoint {
  Future<List<PatientMemory>> album(Session s, String token) async {
    final d = await device(s, token);
    return [
      for (final e in await entries(s, d.patientId))
        if (e.included)
          PatientMemory(
            id: e.id!,
            name: e.name,
            kind: e.kind,
            detail: e.detail,
            date: e.date,
            relationship: e.relationship,
            audioTrack: e.audioTrack,
          ),
    ];
  }

  Future<List<CareNotice>> routine(Session s, String token) async {
    final d = await device(s, token);
    return CareNotice.db.find(
      s,
      where: (t) => t.patientId.equals(d.patientId) & t.kind.equals('reminder'),
    );
  }

  Future<void> schedule(
    Session s,
    int patient,
    int? id,
    String title,
    String category,
    String recurrence,
    DateTime at,
  ) async {
    if (title.trim().isEmpty ||
        title.length > 200 ||
        !['Once', 'Daily', 'Weekly'].contains(recurrence)) {
      fail('validation');
    }
    await s.db.transaction((tx) async {
      await access(s, patient, minimum: 1, tx: tx);
      if (id == null) {
        await CareNotice.db.insertRow(
          s,
          CareNotice(
            patientId: patient,
            kind: 'reminder',
            title: title,
            category: category,
            recurrence: recurrence,
            at: at.toUtc(),
            status: 'pending',
          ),
          transaction: tx,
        );
      } else {
        final row = await CareNotice.db.findById(
          s,
          id,
          transaction: tx,
          lockMode: LockMode.forUpdate,
        );
        if (row == null || row.patientId != patient || row.kind != 'reminder') {
          fail();
        }
        await CareNotice.db.updateRow(
          s,
          row
            ..title = title
            ..category = category
            ..recurrence = recurrence
            ..at = at.toUtc(),
          transaction: tx,
        );
      }
    });
  }

  Future<void> removeReminder(Session s, int patient, int id) async {
    await access(s, patient, minimum: 1);
    await CareNotice.db.deleteWhere(
      s,
      where: (t) =>
          t.patientId.equals(patient) &
          t.id.equals(id) &
          t.kind.equals('reminder'),
    );
  }

  Future<void> complete(
    Session s,
    int patient,
    String? token,
    int id,
    String day,
    bool done,
  ) async {
    if (exactDate(day) == null) fail('validation');
    await s.db.transaction((tx) async {
      if (token == null) {
        await access(s, patient, minimum: 1, tx: tx);
      } else if ((await device(s, token, tx: tx)).patientId != patient) {
        fail();
      }
      final row = await CareNotice.db.findById(
        s,
        id,
        transaction: tx,
        lockMode: LockMode.forUpdate,
      );
      if (row == null || row.patientId != patient || row.kind != 'reminder') {
        fail();
      }
      final dates = {...?row.daysDone};
      if (done) {
        dates.add(day);
      } else {
        dates.remove(day);
      }
      row.daysDone = dates.toList();
      if ((row.recurrence ?? 'Once') == 'Once') {
        row.status = done ? 'done' : 'pending';
      }
      await CareNotice.db.updateRow(s, row, transaction: tx);
    });
  }

  Future<void> alertState(Session s, int patient, int id, String status) async {
    await access(s, patient, minimum: 1);
    if (!['open', 'read', 'resolved', 'dismissed'].contains(status)) {
      fail('validation');
    }
    final row = await CareNotice.db.findById(s, id);
    if (row == null || row.patientId != patient || row.kind != 'help') fail();
    await CareNotice.db.updateRow(s, row..status = status);
  }

  Future<String> ask(
    Session s,
    int patient,
    String? token,
    String question,
  ) async {
    if (question.trim().isEmpty || question.length > 1500) fail('validation');
    final String owner;
    if (token == null) {
      await access(s, patient);
      owner = actor(s);
    } else {
      final d = await device(s, token);
      if (d.patientId != patient) fail();
      owner = 'device-${d.id}';
    }
    final scope = (owner: owner, patient: '$patient', thread: 'companion');
    final text = normalized(question);
    final reminders = RegExp(r'remind|routine|today|schedule').hasMatch(text);
    final reply = await Conversation(scope).ask(
      scope,
      question,
      reminders ? Tool.reminders : Tool.memories,
      (_, tool) async {
        if (tool == Tool.reminders) {
          final notices = await CareNotice.db.find(
            s,
            where: (t) =>
                t.patientId.equals(patient) &
                t.kind.equals('reminder') &
                t.status.equals('pending'),
            orderBy: (t) => t.at,
          );
          return [for (final r in notices) 'Reminder: ${r.title}'];
        }
        final facts = await entries(s, patient);
        return [
          for (final e in facts)
            if ((token == null || e.included) &&
                (text.contains(normalized(e.name)) ||
                    presentMatch(text, e.relationship) ||
                    presentMatch(text, e.familiarName) ||
                    e.kind == 'person' && text.contains('family')))
              [
                e.name,
                e.relationship,
                e.location,
                e.date,
                e.detail,
              ].whereType<String>().where((x) => x.isNotEmpty).join(' · '),
        ];
      },
    );
    return reply.text;
  }
}

bool presentMatch(String text, String? field) =>
    field != null &&
    field.trim().isNotEmpty &&
    text.contains(normalized(field));
