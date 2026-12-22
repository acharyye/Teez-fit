import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/data/daily_repository.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/data/export.dart';
import 'package:gym_app/data/settings.dart';

void main() {
  late AppDatabase db;
  late DailyRepository repo;
  late DateTime clock;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    clock = DateTime(2026, 12, 1, 7, 40); // Tuesday
    repo = DailyRepository(db, clock: () => clock);
  });
  tearDown(() => db.close());

  test('morning check-in: Done applies the three defaults only', () async {
    await repo.saveMorning(const MorningAnswers(energy: 2, sleepQuality: 4));
    final m = await db.select(db.morningCheckins).getSingle();
    expect(m.date, '2026-12-01');
    expect((m.energy, m.sleepQuality), (2, 4));
    // No default for mood and stress: missing means missing.
    expect(m.mood, isNull);
    expect(m.stress, isNull);
    expect((m.soreness, m.illness, m.alcoholPrevDayUnits), (0, 'none', 0));
    expect(m.checkinLate, isFalse);
    expect(m.phase, 'calibration');
  });

  test('a check-in after 12:00 is kept and flagged late', () async {
    clock = DateTime(2026, 12, 1, 12, 5);
    await repo.saveMorning(const MorningAnswers(energy: 1, soreness: 2));
    final m = await db.select(db.morningCheckins).getSingle();
    expect(m.checkinLate, isTrue);
    expect(m.soreness, 2);
  });

  test('evening check-in stores the scheduled supplements, pre-ticked', () async {
    const settings = Settings(
      supplements: [
        Supplement(id: 'creatine', name: 'Creatine', dose: 5, unit: 'g'),
        Supplement(id: 'omega3', name: 'Omega-3'),
        Supplement(
          id: 'vitamin_d',
          name: 'Vitamin D',
          weekly: true,
          weekday: 2,
        ),
        Supplement(id: 'other_weekly', name: 'X', weekly: true),
      ],
    );
    clock = DateTime(2026, 12, 1, 21, 3);
    final ok = await repo.saveEvening(
      date: '2026-12-01',
      protein: 'partly',
      settings: settings,
      proteinTarget: 125,
      notTaken: {'omega3'},
    );
    expect(ok, isTrue);
    final e = await db.select(db.eveningCheckins).getSingle();
    expect(
      (e.proteinTargetHit, e.proteinTargetG, e.source),
      ('partly', 125, 'app'),
    );
    final s = await db.select(db.supplementIntakes).get();
    // Vitamin D is due on Tuesday; a weekly one without a day is not asked.
    expect(
      {for (final x in s) x.supplementId: x.taken},
      {'creatine': true, 'omega3': false, 'vitamin_d': true},
    );
    expect(s.firstWhere((x) => x.supplementId == 'creatine').dose, 5);

    // A second answer for the same day (e.g. from the notification) is ignored.
    expect(
      await repo.saveEvening(
        date: '2026-12-01',
        protein: 'yes',
        settings: settings,
        proteinTarget: 125,
        source: 'notification',
      ),
      isFalse,
    );
    // Undo removes the check-in with its supplement rows.
    await repo.deleteEvening('2026-12-01');
    expect(await db.select(db.supplementIntakes).get(), isEmpty);
  });

  test('caffeine and meal events; last meal for the start sheet', () async {
    clock = DateTime(2026, 12, 1, 8, 15);
    await repo.logCaffeine();
    final id = await repo.logCaffeine(cups: 2, type: 'espresso');
    await repo.deleteCaffeine(id);
    final c = await db.select(db.caffeineEvents).getSingle();
    expect((c.amount, c.type, c.date), (1, 'coffee', '2026-12-01'));

    expect(await repo.lastMealBefore(DateTime(2026, 12, 1, 18)), isNull);
    clock = DateTime(2026, 12, 1, 12, 30);
    await repo.logMeal('meal');
    clock = DateTime(2026, 12, 1, 16, 10);
    await repo.logMeal('snack');
    final start = DateTime(2026, 12, 1, 18, 0);
    final m = (await repo.lastMealBefore(start))!;
    expect(m.size, 'snack');
    expect(lastMealBucket(m.at, start), '1-2h');
    expect(lastMealBucket(DateTime(2026, 12, 1, 17, 30), start), '<1h');
    expect(lastMealBucket(DateTime(2026, 12, 1, 15, 30), start), '2-3h');
    expect(lastMealBucket(DateTime(2026, 12, 1, 12), start), '3h+');
    // More than 12 h ago doesn't pre-fill.
    expect(await repo.lastMealBefore(DateTime(2026, 12, 2, 6)), isNull);
  });

  test('missed session: one record per day, replaceable', () async {
    await repo.recordMissed(
      date: '2026-11-30',
      plannedDay: 'push',
      reason: 'tired',
    );
    await repo.recordMissed(
      date: '2026-11-30',
      plannedDay: 'push',
      reason: 'travel',
      note: 'flight',
    );
    final m = await db.select(db.missedSessions).getSingle();
    expect((m.reason, m.note, m.phase), ('travel', 'flight', 'dry_run'));
  });

  test('protein target is factor × 7-day weight, rounded to 5 g', () {
    expect(proteinTargetG(1.7, 72.4), 125); // 123.08
    expect(proteinTargetG(1.7, 63.1), 105); // 107.27
    expect(proteinTargetG(2.0, 71.3), 145); // 142.6
    expect(proteinTargetG(1.7, null), isNull);
  });

  test('supplements and reminders round-trip through settings JSON', () async {
    final s = const Settings().copyWith(
      supplements: const [
        Supplement(
          id: 'vitamin_d',
          name: 'Vitamin D',
          dose: 2000,
          unit: 'IU',
          weekly: true,
          weekday: 7,
        ),
      ],
      reminders: const ReminderTimes(morning: 6 * 60 + 45, enabled: false),
    );
    await db.saveSettings(s);
    final back = await db.loadSettings();
    final v = back.supplements.single;
    expect(
      (v.name, v.dose, v.unit, v.weekly, v.weekday),
      ('Vitamin D', 2000.0, 'IU', true, 7),
    );
    expect(v.doseText, '2000 IU');
    expect(back.reminders.morning, 405);
    expect(back.reminders.enabled, isFalse);
    expect(back.reminders.evening, 21 * 60);
    expect(s.toJson()['reminders'], containsPair('morning', '06:45'));
    // Defaults (decision #16): four supplements, doses empty.
    final d = (const Settings()).supplements;
    expect(d.map((x) => x.id), ['creatine', 'omega3', 'chia', 'vitamin_d']);
    expect(d.every((x) => x.dose == null), isTrue);
  });

  test('the export contains the new daily tables', () async {
    await repo.saveMorning(const MorningAnswers(energy: 3));
    await repo.logCaffeine();
    final zip = ZipDecoder().decodeBytes(await exportBundle(db));
    final names = zip.files.map((f) => f.name).toSet();
    expect(
      names,
      containsAll([
        'morning_checkins.csv',
        'caffeine_events.csv',
        'meal_events.csv',
        'evening_checkins.csv',
        'supplement_intakes.csv',
        'missed_sessions.csv',
      ]),
    );
    final csv = utf8.decode(
      zip.files.firstWhere((f) => f.name == 'morning_checkins.csv').content,
    );
    expect(csv, contains('2026-12-01T07:40:00'));
  });
}
