import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/data/settings.dart';
import 'package:gym_app/notifications/planner.dart';

void main() {
  const settings = Settings();
  // Monday 30 Nov 2026 (Push), 06:00.
  final monday = DateTime(2026, 11, 30, 6);

  List<PlannedReminder> on(ReminderPlan p, String date) =>
      p.schedule.where((r) => r.date == date).toList();

  test('a training day: morning 07:30, evening and missed merged at 21:00', () {
    final p = planReminders(
      settings: settings,
      now: monday,
      today: const DayStatus(),
      proteinTarget: 125,
    );
    final today = on(p, '2026-11-30');
    expect(today.map((r) => (r.kind, r.at)), [
      (ReminderKind.morning, DateTime(2026, 11, 30, 7, 30)),
      (ReminderKind.eveningMissed, DateTime(2026, 11, 30, 21)),
    ]);
    final ev = today.last;
    expect(ev.title, contains('no Push session'));
    expect(ev.body, startsWith('Protein ≈ 125 g today?'));
    expect(ev.hasProteinActions, isTrue);
    expect(ev.payload, 'eveningMissed:2026-11-30:125');
    expect(p.cancelShown, isEmpty);
  });

  test('a week ahead, with at most 3 a day', () {
    final p = planReminders(
      settings: settings,
      now: monday,
      today: const DayStatus(),
    );
    final dates = p.schedule.map((r) => r.date).toSet();
    expect(dates, hasLength(7));
    for (final d in dates) {
      expect(on(p, d).length, lessThanOrEqualTo(maxRemindersPerDay));
    }
    // Saturday is a rest day: a plain evening check-in, no missed session.
    expect(on(p, '2026-12-05').map((r) => r.kind), [
      ReminderKind.morning,
      ReminderKind.evening,
    ]);
    expect(
      p.schedule,
      orderedEquals([...p.schedule]..sort((a, b) => a.at.compareTo(b.at))),
    );
  });

  test('a session today: the evening check-in is not merged', () {
    final p = planReminders(
      settings: settings,
      now: DateTime(2026, 11, 30, 19),
      today: const DayStatus(morningDone: true, sessionStarted: true),
    );
    expect(on(p, '2026-11-30').map((r) => r.kind), [ReminderKind.evening]);
    expect(p.cancelShown, [
      reminderId('2026-11-30', ReminderKind.morning),
      reminderId('2026-11-30', ReminderKind.missed),
      reminderId('2026-11-30', ReminderKind.training),
    ]);
  });

  test('evening done early on a missed day: missed fires alone at 21:30', () {
    final p = planReminders(
      settings: settings,
      now: DateTime(2026, 11, 30, 19, 30),
      today: const DayStatus(morningDone: true, eveningDone: true),
    );
    final today = on(p, '2026-11-30');
    expect(today.map((r) => (r.kind, r.at)), [
      (ReminderKind.missed, DateTime(2026, 11, 30, 21, 30)),
    ]);
    expect(today.single.title, 'No Push session logged today');
    expect(today.single.hasProteinActions, isFalse);
    expect(
      p.cancelShown,
      containsAll([
        reminderId('2026-11-30', ReminderKind.evening),
        reminderId('2026-11-30', ReminderKind.eveningMissed),
      ]),
    );
  });

  test('past times are not scheduled; custom times are used', () {
    final s = settings.copyWith(
      reminders: const ReminderTimes(morning: 6 * 60 + 45, evening: 20 * 60),
    );
    final p = planReminders(
      settings: s,
      now: DateTime(2026, 11, 30, 20, 30),
      today: const DayStatus(),
    );
    expect(on(p, '2026-11-30'), isEmpty);
    expect(on(p, '2026-12-01').first.at, DateTime(2026, 12, 1, 6, 45));
  });

  test('reminders switched off: nothing is scheduled', () {
    final p = planReminders(
      settings: settings.copyWith(
        reminders: const ReminderTimes(enabled: false),
      ),
      now: monday,
      today: const DayStatus(),
    );
    expect(p.schedule, isEmpty);
  });

  test('without supplements due or a weight average, the text adapts', () {
    final p = planReminders(
      settings: settings.copyWith(supplements: const []),
      now: DateTime(2026, 12, 5, 6), // Saturday
      today: const DayStatus(),
    );
    final ev = on(p, '2026-12-05').last;
    expect(ev.body, 'Protein target hit today?');
    expect(ev.payload, 'evening:2026-12-05');
  });

  test('ids are unique per day and kind; payloads parse back', () {
    final ids = {
      for (final d in ['2026-11-30', '2026-12-31', '2027-01-01'])
        for (final k in ReminderKind.values) reminderId(d, k),
    };
    expect(ids, hasLength(3 * ReminderKind.values.length));
    expect(ids.every((i) => i < 1 << 31), isTrue);
    final p = parsePayload('evening:2026-12-01:120')!;
    expect(
      (p.kind, p.date, p.proteinTarget),
      (ReminderKind.evening, '2026-12-01', 120),
    );
    expect(parsePayload('morning:2026-12-01')!.proteinTarget, isNull);
    expect(parsePayload('junk'), isNull);
    expect(parsePayload(null), isNull);
  });

  test('equal inputs give equal signatures', () {
    ReminderPlan plan() => planReminders(
      settings: settings,
      now: monday,
      today: const DayStatus(),
    );
    expect(plan().signature, plan().signature);
    final other = planReminders(
      settings: settings,
      now: monday,
      today: const DayStatus(morningDone: true),
    );
    expect(other.signature, isNot(plan().signature));
  });

  test('morning: 15 min after an early weigh-in, never later than 07:30', () {
    PlannedReminder morning(DateTime weighIn, DateTime now) => planReminders(
      settings: settings,
      now: now,
      today: DayStatus(weighIn: weighIn),
    ).schedule.firstWhere((r) => r.kind == ReminderKind.morning);
    expect(
      morning(DateTime(2026, 11, 30, 6, 40), DateTime(2026, 11, 30, 6, 45)).at,
      DateTime(2026, 11, 30, 6, 55),
    );
    // A weigh-in after 07:15 doesn't delay the set time.
    expect(
      morning(DateTime(2026, 11, 30, 7, 20), DateTime(2026, 11, 30, 7, 21)).at,
      DateTime(2026, 11, 30, 7, 30),
    );
    // Tomorrow is unaffected by today's weigh-in.
    final p = planReminders(
      settings: settings,
      now: monday,
      today: DayStatus(weighIn: DateTime(2026, 11, 30, 5, 50)),
    );
    expect(
      on(p, '2026-12-01').firstWhere((r) => r.kind == ReminderKind.morning).at,
      DateTime(2026, 12, 1, 7, 30),
    );
  });

  test('the morning reminder mentions a Fitbit gap over 24 h', () {
    final p = planReminders(
      settings: settings,
      now: monday,
      today: const DayStatus(),
      wearableLastSeen: DateTime(2026, 11, 29, 22),
    );
    final m = p.schedule.where((r) => r.kind == ReminderKind.morning);
    // Today 07:30 is 9.5 h after the last data: nothing to say yet.
    expect(m.first.body, isNot(contains('Fitbit')));
    // Tomorrow 07:30 it is 33 h.
    expect(m.elementAt(1).body, contains('No Fitbit data for 33 h'));
    // No wearable data ever: no warning (the Fitbit isn't set up yet).
    final none = planReminders(
      settings: settings,
      now: monday,
      today: const DayStatus(),
    );
    expect(none.schedule.any((r) => r.body.contains('Fitbit')), isFalse);
  });

  group('training reminder', () {
    final withTraining = settings.copyWith(
      reminders: const ReminderTimes(training: {DateTime.monday: 17 * 60}),
    );

    test('on its weekday before a planned session, with Start', () {
      final p = planReminders(
        settings: withTraining,
        now: monday,
        today: const DayStatus(),
      );
      final t = p.schedule.where((r) => r.kind == ReminderKind.training);
      // The 7-day window from Monday holds one Monday.
      expect(t.map((r) => (r.date, r.at, r.title)), [
        ('2026-11-30', DateTime(2026, 11, 30, 17), 'Push today'),
      ]);
      expect(t.first.payload, 'training:2026-11-30');
      expect(on(p, '2026-11-30').map((r) => r.kind), [
        ReminderKind.morning,
        ReminderKind.training,
        ReminderKind.eveningMissed,
      ]);
    });

    test('not once the session is started; a shown one is removed', () {
      final p = planReminders(
        settings: withTraining,
        now: DateTime(2026, 11, 30, 16),
        today: const DayStatus(morningDone: true, sessionStarted: true),
      );
      expect(
        on(p, '2026-11-30').where((r) => r.kind == ReminderKind.training),
        isEmpty,
      );
      expect(
        p.cancelShown,
        contains(reminderId('2026-11-30', ReminderKind.training)),
      );
    });

    test('settings keep the times', () {
      final j = withTraining.toJson();
      expect(Settings.fromJson(j).reminders.training, {
        DateTime.monday: 17 * 60,
      });
      expect(const Settings().reminders.training, isEmpty);
    });
  });
}
