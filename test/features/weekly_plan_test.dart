import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:engine/engine.dart' show TrainingDay;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/app/app.dart';
import 'package:gym_app/app/providers.dart';
import 'package:gym_app/data/database.dart';

import 'today_flow_test.dart' show FakeReminders, phone;

/// Weekly plan (owner, 24 Nov; decision #45): set the day of each workout
/// for calibration week 1; afterwards the order is locked, the training
/// days stay editable and the app says which workout is due and when.
void main() {
  late AppDatabase db;
  late DateTime now;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));

  Finder key(String k) => find.byKey(ValueKey(k));

  Future<void> pumpApp(WidgetTester t) async {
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
  }

  Future<void> finish(WidgetTester t) async {
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
    await db.close();
  }

  Future<void> openPlanFromTrain(WidgetTester t) async {
    await t.tap(key('tab-train'));
    await t.pumpAndSettle();
    await t.tap(key('weeklyPlan'));
    await t.pumpAndSettle();
  }

  Future<void> finishedSession(String day, DateTime at) => db
      .into(db.sessions)
      .insert(
        SessionsCompanion.insert(
          id: 's-$day',
          plannedDay: day,
          startedAt: at,
          endedAt: Value(at.add(const Duration(hours: 1))),
          algorithmVersion: '1.2.1',
          mode: 'normal',
          trigger: 'totalReps',
          phase: 'calibration',
        ),
      );

  testWidgets('week 1: a day gets another workout, the two swap', (t) async {
    now = DateTime(2026, 11, 25, 18); // dry run, Wednesday
    await pumpApp(t);
    await openPlanFromTrain(t);
    // The order as week 1 runs it, from Tuesday 1 Dec.
    expect(
      t.widget<Text>(key('planOrder')).data,
      'Legs → Upper → Lower → Pull → Push',
    );
    await t.tap(key('planDay-${DateTime.tuesday}'));
    await t.pumpAndSettle();
    expect(find.text('Swaps with Thu'), findsOneWidget);
    // Only program v2's workouts can be picked (#52).
    expect(key('planPick-armsShoulders'), findsNothing);
    expect(key('planPick-chestBack'), findsNothing);
    await t.tap(key('planPick-lower'));
    await t.pumpAndSettle();
    final s = await db.loadSettings();
    expect(s.schedule[DateTime.tuesday], TrainingDay.lower);
    expect(s.schedule[DateTime.thursday], TrainingDay.legs);
    expect(
      t.widget<Text>(key('planOrder')).data,
      'Lower → Upper → Legs → Pull → Push',
    );

    // Move Upper from Wednesday to Saturday.
    await t.tap(key('planDay-${DateTime.saturday}'));
    await t.pumpAndSettle();
    await t.tap(key('planPick-upper'));
    await t.pumpAndSettle();
    final s2 = await db.loadSettings();
    expect(s2.schedule[DateTime.saturday], TrainingDay.upper);
    expect(s2.schedule.containsKey(DateTime.wednesday), isFalse);
    expect(t.takeException(), isNull);
    await finish(t);
  });

  testWidgets('after week 1: due workout and day, order locked, days '
      'editable', (t) async {
    now = DateTime(2026, 12, 9, 7); // Wednesday
    // Mon 7 Dec Push was the last session; Tue 8 Dec was missed.
    await finishedSession('push', DateTime(2026, 12, 7, 18));
    await pumpApp(t);
    await t.tap(key('tab-train'));
    await t.pumpAndSettle();
    expect(t.widget<Text>(key('dueLine')).data, 'Due today: Legs');
    expect(find.text('START LEGS'), findsOneWidget);

    await t.tap(key('weeklyPlan'));
    await t.pumpAndSettle();
    expect(key('planDay-${DateTime.monday}'), findsNothing); // locked
    expect(t.widget<Text>(key('planNext')).data, 'Next: Legs today');

    // Wednesday off: Legs is then due on Thursday.
    await t.tap(key('trainingDay-${DateTime.wednesday}'));
    await t.pumpAndSettle();
    expect(t.widget<Text>(key('planNext')).data, 'Next: Legs tomorrow');
    expect((await db.loadSettings()).trainingWeekdays, [1, 2, 4, 5]);
    expect(find.textContaining('4 training days'), findsOneWidget);
    expect(t.takeException(), isNull);
    await finish(t);
  });
}
