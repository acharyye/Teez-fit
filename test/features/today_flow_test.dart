import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/shared/nav_bar.dart';
import 'package:gym_app/app/app.dart';
import 'package:gym_app/app/providers.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/notifications/planner.dart';
import 'package:gym_app/notifications/reminders.dart';

/// Samsung A55: 1080 × 2340 px at 450 dpi ≈ 384 × 832 dp.
void phone(WidgetTester t) {
  t.view.physicalSize = const Size(1080, 2340);
  t.view.devicePixelRatio = 1080 / 384;
  addTearDown(t.view.reset);
}

class FakeReminders implements ReminderScheduler {
  final plans = <ReminderPlan>[];
  @override
  Future<void> apply(ReminderPlan plan) async => plans.add(plan);
}

/// Friction budget (spec 04 §1): morning ≤ 8 taps, evening ≤ 2, missed
/// session ≤ 2. Every tap goes through [tap] and is counted.
void main() {
  late AppDatabase db;
  late FakeReminders reminders;
  late DateTime now;
  var taps = 0;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    reminders = FakeReminders();
    now = DateTime(2026, 11, 30, 7, 40); // Monday: Push
    taps = 0;
  });

  Future<void> pumpApp(WidgetTester t) async {
    phone(t);
    await t.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          clockProvider.overrideWithValue(() => now),
          reminderSchedulerProvider.overrideWithValue(reminders),
        ],
        child: const GymApp(),
      ),
    );
    await t.pumpAndSettle();
  }

  /// The program was seeded before 30 Nov (first use is the seed date, and
  /// no missed card is shown for days before it).
  Future<void> seededBefore30Nov() => db.customStatement(
    'UPDATE exercises SET created_at = ?',
    [DateTime(2026, 11, 20, 12).millisecondsSinceEpoch ~/ 1000],
  );

  Future<void> finishTest(WidgetTester t) async {
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
    await db.close();
  }

  Future<void> tap(WidgetTester t, String key) async {
    final f = find.byKey(ValueKey(key));
    await t.ensureVisible(f); // scrolling is not a tap
    await t.pumpAndSettle();
    await t.tap(f);
    taps++;
    await t.pumpAndSettle();
  }

  Finder key(String k) => find.byKey(ValueKey(k));

  testWidgets('morning check-in: 5 taps, one screen, no scrolling', (t) async {
    await pumpApp(t);
    // The whole check-in fits above the bottom bar on the A55.
    final navTop = t.getTopLeft(find.byType(GymNavBar)).dy;
    expect(t.getRect(key('morningCard')).bottom, lessThanOrEqualTo(navTop));
    expect(t.getRect(key('morningDone')).bottom, lessThanOrEqualTo(navTop));

    for (final k in ['energy-2', 'mood-3', 'stress-1', 'sleep-4']) {
      await tap(t, k);
    }
    await tap(t, 'morningDone');
    expect(taps, lessThanOrEqualTo(8));
    expect(taps, 5);

    final m = await db.select(db.morningCheckins).getSingle();
    expect((m.energy, m.mood, m.stress, m.sleepQuality), (2, 3, 1, 4));
    expect((m.soreness, m.illness, m.alcoholPrevDayUnits), (0, 'none', 0));
    expect(key('morningCard'), findsNothing, reason: 'done cards disappear');
    // The shown morning notification is withdrawn.
    expect(
      reminders.plans.last.cancelShown,
      contains(reminderId('2026-11-30', ReminderKind.morning)),
    );
    await finishTest(t);
  });

  testWidgets('a changed default costs one more tap each', (t) async {
    await pumpApp(t);
    for (final k in [
      'energy-1',
      'mood-1',
      'stress-3',
      'sleep-2',
      'soreness-2',
      'illness-mild',
      'alcohol-4',
      'morningDone',
    ]) {
      await tap(t, k);
    }
    expect(taps, 8);
    final m = await db.select(db.morningCheckins).getSingle();
    expect((m.soreness, m.illness, m.alcoholPrevDayUnits), (2, 'mild', 4));
    await finishTest(t);
  });

  testWidgets('coffee and meals: one tap each; long-press for details', (
    t,
  ) async {
    await pumpApp(t);
    await tap(t, 'coffeeNow');
    expect(taps, 1);
    var c = await db.select(db.caffeineEvents).get();
    expect(c.single.amount, 1);
    expect(c.single.type, 'coffee');
    expect(find.textContaining('Coffee logged at 07:40'), findsOneWidget);

    await t.longPress(key('coffeeNow'));
    await t.pumpAndSettle();
    await t.tap(key('caffeine-espresso'));
    await t.tap(key('cups-plus'));
    await t.pump();
    await t.tap(key('entrySave'));
    await t.pumpAndSettle();
    c = await db.select(db.caffeineEvents).get();
    expect(c.map((x) => (x.type, x.amount)), contains(('espresso', 2)));

    now = now.add(const Duration(hours: 5));
    await tap(t, 'mealNow');
    expect((await db.select(db.mealEvents).getSingle()).size, 'meal');
    expect(
      t.widget<Text>(find.byKey(const ValueKey('quickLogSummary'))).data,
      contains('3 cups'),
    );

    // Undo from the snack bar removes the last entry.
    await t.tap(find.text('Undo'));
    await t.pumpAndSettle();
    expect(await db.select(db.mealEvents).get(), isEmpty);
    await finishTest(t);
  });

  testWidgets('no evening card before 19:00', (t) async {
    now = DateTime(2026, 11, 30, 18, 50);
    await pumpApp(t);
    expect(key('eveningCard'), findsNothing, reason: 'shown from 19:00');
    await finishTest(t);
  });

  testWidgets('evening check-in: 2 taps, supplements pre-ticked', (t) async {
    now = DateTime(2026, 11, 30, 19, 5);
    await pumpApp(t);
    expect(key('eveningCard'), findsOneWidget);
    expect(key('supp-creatine'), findsOneWidget);
    expect(key('supp-vitamin_d'), findsNothing, reason: 'weekday not set');

    await tap(t, 'protein-yes');
    await tap(t, 'eveningDone');
    expect(taps, 2);

    final e = await db.select(db.eveningCheckins).getSingle();
    expect((e.date, e.proteinTargetHit), ('2026-11-30', 'yes'));
    final s = await db.select(db.supplementIntakes).get();
    expect(s.map((x) => x.supplementId).toSet(), {
      'creatine',
      'omega3',
      'chia',
    });
    expect(s.every((x) => x.taken), isTrue);
    expect(key('eveningCard'), findsNothing);
    await finishTest(t);
  });

  testWidgets('after midnight the evening check-in is for the day before', (
    t,
  ) async {
    now = DateTime(2026, 12, 1, 1, 30); // Tuesday night, Monday not answered
    await pumpApp(t);
    expect(find.text('Evening check-in · yesterday'), findsOneWidget);
    expect(key('morningCard'), findsNothing, reason: 'not before 04:00');
    await tap(t, 'protein-no');
    await tap(t, 'eveningDone');
    final e = await db.select(db.eveningCheckins).getSingle();
    expect((e.date, e.proteinTargetHit), ('2026-11-30', 'no'));
    await finishTest(t);
  });

  testWidgets('an unticked supplement is stored as not taken', (t) async {
    now = DateTime(2026, 11, 30, 21, 10);
    await pumpApp(t);
    await tap(t, 'supp-omega3');
    await tap(t, 'eveningDone');
    final s = await db.select(db.supplementIntakes).get();
    expect(
      {for (final x in s) x.supplementId: x.taken},
      {'creatine': true, 'omega3': false, 'chia': true},
    );
    final e = await db.select(db.eveningCheckins).getSingle();
    expect(e.proteinTargetHit, isNull, reason: 'skipped stays null');
    await finishTest(t);
  });

  testWidgets('no missed-session card before 21:00', (t) async {
    now = DateTime(2026, 11, 30, 20, 59);
    await pumpApp(t);
    expect(key('missedCard-2026-11-30'), findsNothing);
    await finishTest(t);
  });

  testWidgets('missed session card records the reason in 2 taps', (t) async {
    now = DateTime(2026, 11, 30, 21, 35);
    await seededBefore30Nov();
    await pumpApp(t);
    expect(key('missedCard-2026-11-30'), findsOneWidget);
    expect(find.text('No Push session today'), findsOneWidget);

    await tap(t, 'missed-no_time_work');
    await tap(t, 'missedSave-2026-11-30');
    expect(taps, 2);
    final m = await db.select(db.missedSessions).getSingle();
    expect(
      (m.date, m.plannedDay, m.reason),
      ('2026-11-30', 'push', 'no_time_work'),
    );
    expect(key('missedCard-2026-11-30'), findsNothing);
    expect(key('workoutCard'), findsNothing);
    await finishTest(t);
  });

  testWidgets('a missed training day is asked about the next day', (t) async {
    now = DateTime(2026, 12, 1, 8); // Tuesday; Monday had no session
    await seededBefore30Nov();
    await pumpApp(t);
    expect(key('missedCard-2026-11-30'), findsOneWidget);
    expect(find.text('Yesterday: no Push session logged'), findsOneWidget);
    expect(key('missedCard-2026-12-01'), findsNothing, reason: 'before 21:00');
    await finishTest(t);
  });

  testWidgets('one full day within the friction budget', (t) async {
    await pumpApp(t);
    // Morning: 5 taps.
    for (final k in ['energy-2', 'mood-2', 'stress-2', 'sleep-3']) {
      await tap(t, k);
    }
    await tap(t, 'morningDone');
    final morningTaps = taps;

    // Through the day: coffee, lunch, a snack before training.
    now = DateTime(2026, 11, 30, 9);
    await tap(t, 'coffeeNow');
    now = DateTime(2026, 11, 30, 12, 30);
    await tap(t, 'mealNow');
    now = DateTime(2026, 11, 30, 16, 40);
    await tap(t, 'snackNow');

    // Training at 18:00: the start sheet is pre-filled from the snack.
    now = DateTime(2026, 11, 30, 18);
    await t.pump(const Duration(seconds: 5)); // the "Snack logged" bar expires
    await t.pumpAndSettle();
    await tap(t, 'workoutStart');
    await tap(t, 'start');
    final meal = t.widget<ChoiceChip>(key('meal-1-2h'));
    expect(meal.selected, isTrue, reason: 'snack at 16:40 → 1–2 h');
    await t.tap(key('startConfirm'));
    for (var i = 0; i < 10; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    final s = await db.select(db.sessions).getSingle();
    expect((s.lastMeal, s.lastMealSize), ('1-2h', 'snack'));
    await (db.update(db.sessions)..where((x) => x.id.equals(s.id))).write(
      SessionsCompanion(endedAt: Value(DateTime(2026, 11, 30, 19, 15))),
    );

    // Evening: 2 taps; no missed-session card because there was a session.
    now = DateTime(2026, 11, 30, 21, 30);
    await t.tap(find.text('TODAY'));
    await t.pump(const Duration(minutes: 1)); // minute tick
    await t.pumpAndSettle();
    expect(key('missedCard-2026-11-30'), findsNothing);
    taps = 0;
    await tap(t, 'protein-partly');
    await tap(t, 'eveningDone');
    expect(taps, 2);
    expect(morningTaps, 5);

    // Every record of the day is there.
    expect(await db.select(db.morningCheckins).get(), hasLength(1));
    expect(await db.select(db.caffeineEvents).get(), hasLength(1));
    expect(await db.select(db.mealEvents).get(), hasLength(2));
    expect(await db.select(db.eveningCheckins).get(), hasLength(1));
    // Today's reminders are resolved; tomorrow's are planned.
    final plan = reminders.plans.last;
    expect(plan.schedule.where((r) => r.date == '2026-11-30'), isEmpty);
    expect(plan.schedule.first.date, '2026-12-01');
    await finishTest(t);
  });
}
