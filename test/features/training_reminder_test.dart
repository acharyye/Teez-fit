import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/app/app.dart';
import 'package:gym_app/app/providers.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/notifications/planner.dart';
import 'package:gym_app/notifications/reminders.dart' show reminderTaps;

import 'today_flow_test.dart' show FakeReminders, phone;

/// The optional training reminder (spec 04 §5): set per weekday in
/// Settings; its tap opens Train.
void main() {
  late AppDatabase db;
  late FakeReminders reminders;
  final now = DateTime(2026, 11, 30, 8); // Monday: Push

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    reminders = FakeReminders();
    reminderTaps.value = null;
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

  Finder key(String k) => find.byKey(ValueKey(k));

  testWidgets('set a Monday time, then turn it off', (t) async {
    await pumpApp(t);
    await t.tap(key('settings'));
    await t.pumpAndSettle();
    final mon = key('trainingReminder-1');
    await t.scrollUntilVisible(
      mon,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      find.descendant(of: mon, matching: find.text('Off')),
      findsOneWidget,
    );
    await Scrollable.ensureVisible(t.element(mon), alignment: 0.5);
    await t.pumpAndSettle();
    await t.tap(mon);
    await t.pumpAndSettle();
    await t.tap(find.text('OK')); // the picker's suggestion, 17:00
    await t.pumpAndSettle();
    expect(
      find.descendant(of: mon, matching: find.text('17:00')),
      findsOneWidget,
    );
    expect((await db.loadSettings()).reminders.training, {1: 17 * 60});
    expect(
      reminders.plans.last.schedule.where(
        (r) => r.kind == ReminderKind.training,
      ),
      hasLength(1),
    );

    await t.tap(key('trainingOff-1'));
    await t.pumpAndSettle();
    expect((await db.loadSettings()).reminders.training, isEmpty);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
    await db.close();
  });

  testWidgets('tapping it opens Train', (t) async {
    await pumpApp(t);
    reminderTaps.value = 'training:2026-11-30';
    await t.pumpAndSettle();
    expect(find.text('START PUSH'), findsOneWidget);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
    await db.close();
  });
}
