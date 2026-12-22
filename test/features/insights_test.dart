import 'package:drift/native.dart';
import 'package:engine/engine.dart' show TrainingDay, dayOf;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/app/app.dart';
import 'package:gym_app/app/providers.dart';
import 'package:gym_app/data/daily_repository.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/data/settings.dart';
import 'package:gym_app/data/training_repository.dart';
import 'package:gym_app/features/insights/insights_screen.dart';
import 'package:gym_app/features/insights/weekly.dart';
import 'package:gym_app/health/source.dart';
import 'package:gym_app/shared/nav_bar.dart';

import 'today_flow_test.dart' show FakeReminders, phone;

/// M5 done-when (spec 04 §8): the weekly view is correct on test data.
///
/// The test week is Mon 7 – Sun 13 Dec 2026, seen on Friday 11 Dec at
/// 20:00 (schedule: Mon Push, Tue Pull, Wed Legs, Thu Arms & Shoulders,
/// Fri Chest & Back).
void main() {
  late AppDatabase db;
  late DateTime now;
  final monday = dayOf(DateTime(2026, 12, 7));

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    now = DateTime(2026, 12, 11, 20);
    await seedWeek(db, (t) => now = t);
    now = DateTime(2026, 12, 11, 20);
  });

  test('chin-up hard sets count for the biceps (#50)', () async {
    // Friday: a weighted chin-up set, a lat pulldown set and a curl set.
    final training = TrainingRepository(
      db,
      clock: () => DateTime(2026, 12, 11, 18),
    );
    final s = await training.startSession(
      day: TrainingDay.armsShoulders,
      settings: const Settings(),
      isDeload: false,
    );
    for (final (i, ex) in [
      'chin_up',
      'lat_pulldown',
      'seated_curl_machine',
    ].indexed) {
      await training.logSet(
        session: s,
        exerciseId: ex,
        setIndex: 1,
        setType: 'working',
        side: 'both',
        loadKg: 10.0 + i,
        reps: 8,
        rir: 2,
        targetReps: 8,
      );
    }
    final c = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        clockProvider.overrideWithValue(() => now),
      ],
    );
    addTearDown(c.dispose);
    c.listen(weekInsightsProvider(monday), (_, _) {});
    final w = await c.read(weekInsightsProvider(monday).future);
    expect(w.hardSets['biceps'], 2);
    expect(w.hardSets['back'], 1);
    // The engine still pools chin-ups with the back (spec 01 §8).
    final chin = await (db.select(
      db.exercises,
    )..where((e) => e.id.equals('chin_up'))).getSingle();
    expect(chin.muscleGroup, 'back');
  });

  test('the numbers of the test week', () async {
    final c = ProviderContainer(
      overrides: [
        databaseProvider.overrideWithValue(db),
        clockProvider.overrideWithValue(() => now),
      ],
    );
    addTearDown(c.dispose);
    // Riverpod pauses providers nobody listens to.
    c.listen(weekInsightsProvider(monday), (_, _) {});
    final w = await c.read(weekInsightsProvider(monday).future);

    expect(w.days.map((d) => d.status), [
      DayStatus.done, // Mon Push
      DayStatus.missed, // Tue, tired
      DayStatus.done, // Wed Legs
      DayStatus.notLogged, // Thu
      DayStatus.upcoming, // Fri, still open
      DayStatus.rest,
      DayStatus.rest,
    ]);
    expect(w.days[1].missedReason, 'tired');

    // Working sets with a target: press 3, bench 3, squat 1, lunge L+R 2;
    // below target: press set 2 and the lunge's right side. The AMRAP set
    // is not a missed-set candidate.
    expect((w.missedSets, w.workingSets), (2, 9));
    // Hard sets (RIR ≤ 4): press 3, bench 2 (RIR 5 isn't), quads: the
    // AMRAP set (to failure) and one lunge set (L and R are one set).
    expect(w.hardSets, {'front_delts': 3, 'chest': 2, 'quads': 2});

    expect(w.readiness.map((r) => (r.trainingDay, r.deload)), [
      (TrainingDay.push, false),
      (TrainingDay.legs, false),
    ]);
    expect(w.readiness.first.rho, isNull, reason: 'first session');

    expect(w.hrv.week, 54); // Mon–Fri 50…58
    expect(w.hrv.baseline, 45);
    expect(w.hrv.diff, 9);
    expect(w.sleepMin.week, 420);
    expect(w.sleepMin.baseline, isNull);
    expect(w.restingHr.week, isNull);

    expect((w.mornings.n, w.mornings.of), (4, 5));
    // Friday's evening is still open: 3 of the 4 evenings before.
    expect((w.evenings.n, w.evenings.of), (3, 4));
    expect((w.supplements.n, w.supplements.of), (8, 9));
    expect((w.proteinYes.n, w.proteinYes.of), (2, 3));
    expect((w.sessionsDone.n, w.sessionsDone.of), (2, 4));
  });

  testWidgets('Insights shows the week at phone size; arrows step weeks', (
    t,
  ) async {
    phone(t);
    await t.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          clockProvider.overrideWithValue(() => now),
          reminderSchedulerProvider.overrideWithValue(FakeReminders()),
        ],
        child: const GymApp(),
      ),
    );
    await t.pumpAndSettle();
    await t.tap(
      find.descendant(
        of: find.byType(GymNavBar),
        matching: find.text('INSIGHTS'),
      ),
    );
    await t.pumpAndSettle();
    String text(String k) =>
        (t.widget<Text>(find.byKey(ValueKey(k))).data ??
        t.widget<Text>(find.byKey(ValueKey(k))).textSpan!.toPlainText());

    expect(text('weekTitle'), '7 Dec – 13 Dec');
    expect(find.text('This week · Week 2 · analysis'), findsNothing);
    expect(find.textContaining('THIS WEEK · WEEK 2'), findsOneWidget);
    expect(text('sessionCounts'), '2 done · 1 missed · 1 not logged');
    expect(find.text('Tue: Tired'), findsOneWidget);
    expect(text('missedSets'), '2 of 9 (22.2 %)');
    expect(find.byKey(const ValueKey('hard-front_delts')), findsOneWidget);
    expect(text('recHrv'), '54 ms (45 ms, +9)');
    expect(text('recSleep'), '7 h 00 min (no baseline yet)');
    expect(text('recRhr'), '–');
    expect(text('adhSessions'), '2 of 4 (50 %)');
    expect(text('adhSupps'), '8 of 9 (89 %)');
    expect(text('adhProtein'), '2 of 3 (67 %)');

    await t.tap(find.byKey(const ValueKey('weekBack')));
    await t.pumpAndSettle();
    expect(text('weekTitle'), '30 Nov – 6 Dec');
    expect(text('sessionCounts'), '0 done · 0 missed · 5 not logged');
    await t.tap(find.byKey(const ValueKey('weekNext')));
    await t.pumpAndSettle();
    expect(text('weekTitle'), '7 Dec – 13 Dec');
    expect(t.takeException(), isNull);

    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
    await db.close();
  });
}

/// Seeds the test week; [at] moves the clock the repositories use.
Future<void> seedWeek(AppDatabase db, void Function(DateTime) at) async {
  var clock = DateTime(2026, 12, 7, 7);
  DateTime now() => clock;
  void set(DateTime t) {
    clock = t;
    at(t);
  }

  final training = TrainingRepository(db, clock: now);
  final daily = DailyRepository(db, clock: now);
  const settings = Settings();
  // The program was seeded before the week (first use 20 Nov).
  await db.customStatement('UPDATE exercises SET created_at = ?', [
    DateTime(2026, 11, 20, 12).millisecondsSinceEpoch ~/ 1000,
  ]);

  Future<void> session(
    DateTime start,
    TrainingDay day,
    List<(String, String, String, int, int, int)> sets,
  ) async {
    set(start);
    final s = await training.startSession(
      day: day,
      settings: settings,
      isDeload: false,
    );
    final index = <String, int>{};
    for (final (ex, type, side, reps, target, rir) in sets) {
      final i = side == 'right'
          ? index['$ex|left']!
          : (index[ex] = (index[ex] ?? 0) + 1);
      if (side == 'left') index['$ex|left'] = i;
      await training.logSet(
        session: s,
        exerciseId: ex,
        setIndex: i,
        setType: type,
        side: side,
        loadKg: 40,
        reps: reps,
        rir: rir,
        targetReps: target,
      );
    }
    set(start.add(const Duration(hours: 1)));
    await training.finishSession(s.id, rpe: 8);
  }

  // Mon: Push.
  await session(DateTime(2026, 12, 7, 18), TrainingDay.push, [
    ('standing_barbell_press', 'working', 'both', 8, 8, 2),
    ('standing_barbell_press', 'working', 'both', 7, 8, 1),
    ('standing_barbell_press', 'working', 'both', 8, 8, 0),
    ('incline_barbell_bench_press', 'working', 'both', 10, 10, 5),
    ('incline_barbell_bench_press', 'working', 'both', 10, 10, 4),
    ('incline_barbell_bench_press', 'working', 'both', 10, 10, 3),
  ]);
  // Tue: missed.
  await daily.recordMissed(
    date: '2026-12-08',
    plannedDay: 'pull',
    reason: 'tired',
  );
  // Wed: Legs, with an AMRAP set (predicted RIR 3) and a lunge (L, R).
  await session(DateTime(2026, 12, 9, 18), TrainingDay.legs, [
    ('barbell_squat', 'working', 'both', 8, 8, 5),
    ('barbell_squat', 'amrap', 'both', 12, 8, 3),
    ('weighted_lunge', 'working', 'left', 10, 10, 2),
    ('weighted_lunge', 'working', 'right', 9, 10, 2),
  ]);

  // Check-ins: mornings Mon–Thu; evenings Mon–Wed.
  for (final d in [7, 8, 9, 10]) {
    set(DateTime(2026, 12, d, 7, 30));
    await daily.saveMorning(const MorningAnswers(energy: 2));
  }
  for (final (d, protein, notTaken) in [
    (7, 'yes', <String>{}),
    (8, 'partly', {'chia'}),
    (9, 'yes', <String>{}),
  ]) {
    set(DateTime(2026, 12, d, 21));
    await daily.saveEvening(
      date: '2026-12-${d.toString().padLeft(2, '0')}',
      protein: protein,
      settings: settings,
      proteinTarget: 110,
      notTaken: notTaken,
    );
  }

  // Recovery: HRV Mon–Fri 50…58, a 45 ms baseline in November, and one
  // 7 h night ending on Tuesday.
  Future<void> hc(String type, DateTime start, DateTime end, double v) => db
      .into(db.healthRecords)
      .insert(
        HealthRecordsCompanion.insert(
          id: '$type|$start',
          type: type,
          startAt: start,
          endAt: end,
          value: v,
          unit: '',
          origin: 'com.fitbit.FitbitMobile',
          date: isoDate(start),
          phase: 'calibration',
        ),
      );
  for (var i = 0; i < 5; i++) {
    final d = DateTime(2026, 12, 7 + i, 6);
    await hc(HealthType.hrv, d, d, 50 + 2.0 * i);
  }
  for (final d in [10, 15, 20, 25]) {
    final t = DateTime(2026, 11, d, 6);
    await hc(HealthType.hrv, t, t, 45);
  }
  await hc(
    HealthType.sleepSession,
    DateTime(2026, 12, 7, 23),
    DateTime(2026, 12, 8, 6),
    420,
  );
}
