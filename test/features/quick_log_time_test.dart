import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/app/app.dart';
import 'package:gym_app/app/providers.dart';
import 'package:gym_app/data/daily_repository.dart';
import 'package:gym_app/data/database.dart';

import 'today_flow_test.dart' show FakeReminders, phone;

/// Quick logs with a time (decision #41): a coffee or meal logged late gets
/// the time it was had, and a logged entry's time can be changed.
void main() {
  group('pastTime', () {
    test('earlier today', () {
      expect(
        pastTime(9 * 60 + 30, DateTime(2026, 11, 30, 11, 5)),
        DateTime(2026, 11, 30, 9, 30),
      );
    });
    test('a time still ahead of now is yesterday', () {
      expect(
        pastTime(23 * 60 + 30, DateTime(2026, 12, 1, 0, 20)),
        DateTime(2026, 11, 30, 23, 30),
      );
    });
    test('this minute is now, not yesterday', () {
      expect(
        pastTime(11 * 60 + 5, DateTime(2026, 11, 30, 11, 5, 40)),
        DateTime(2026, 11, 30, 11, 5),
      );
    });
  });

  late AppDatabase db;
  late DateTime now;
  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    now = DateTime(2026, 11, 30, 11, 5); // Monday
  });

  test('editing moves the entry to the day of its new time', () async {
    final repo = DailyRepository(db, clock: () => now);
    final c = await repo.logCaffeine();
    final m = await repo.logMeal('meal');
    await repo.editCaffeine(
      c,
      at: DateTime(2026, 11, 29, 23, 30),
      cups: 2,
      type: 'espresso',
    );
    await repo.editMeal(m, at: DateTime(2026, 11, 30, 8, 15), size: 'snack');
    final cup = await db.select(db.caffeineEvents).getSingle();
    expect(
      (cup.date, cup.at, cup.amount, cup.type),
      ('2026-11-29', DateTime(2026, 11, 29, 23, 30), 2, 'espresso'),
    );
    final meal = await db.select(db.mealEvents).getSingle();
    expect(
      (meal.date, meal.at, meal.size),
      ('2026-11-30', DateTime(2026, 11, 30, 8, 15), 'snack'),
    );
    await db.close();
  });

  group('Today', () {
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

    Future<void> tapKey(WidgetTester t, Finder f) async {
      await t.ensureVisible(f);
      await t.pumpAndSettle();
      await t.tap(f);
      await t.pumpAndSettle();
    }

    /// Types [h]:[m] (AM) into the time picker's keyboard mode, then OK.
    Future<void> pick(WidgetTester t, int h, int m) async {
      await t.tap(find.byIcon(Icons.keyboard_outlined));
      await t.pumpAndSettle();
      final fields = find.descendant(
        of: find.byType(Dialog),
        matching: find.byType(TextField),
      );
      await t.enterText(fields.at(0), '$h');
      await t.enterText(fields.at(1), '$m'.padLeft(2, '0'));
      await t.tap(find.text('OK'));
      await t.pumpAndSettle();
    }

    Future<void> finish(WidgetTester t) async {
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 1));
      await db.close();
    }

    testWidgets('hold Snack: log one had at 09:30', (t) async {
      await pumpApp(t);
      await t.ensureVisible(key('snackNow'));
      await t.longPress(key('snackNow'));
      await t.pumpAndSettle();
      expect(find.text('Now; tap if you had it earlier'), findsOneWidget);
      await t.tap(key('entryTime'));
      await t.pumpAndSettle();
      await pick(t, 9, 30);
      expect(t.widget<Text>(key('entryTimeValue')).data, '09:30');
      await t.tap(key('entrySave'));
      await t.pumpAndSettle();
      final m = await db.select(db.mealEvents).getSingle();
      expect((m.size, m.at), ('snack', DateTime(2026, 11, 30, 9, 30)));
      expect(find.text('Snack logged at 09:30'), findsOneWidget);
      expect(find.text('Snack · 09:30'), findsOneWidget);
      expect(t.takeException(), isNull);
      await finish(t);
    });

    testWidgets('tap a logged coffee: change its time, then delete', (t) async {
      await pumpApp(t);
      await tapKey(t, key('coffeeNow')); // one tap: now, 11:05
      final id = (await db.select(db.caffeineEvents).getSingle()).id;
      await t.pump(const Duration(seconds: 5)); // the Undo bar expires
      await t.pumpAndSettle();
      expect(find.text('Coffee · 11:05'), findsOneWidget);

      await tapKey(t, key('entry-$id'));
      await t.tap(key('entryTime'));
      await t.pumpAndSettle();
      await pick(t, 8, 10);
      await t.tap(key('entrySave'));
      await t.pumpAndSettle();
      final c = await db.select(db.caffeineEvents).getSingle();
      expect((c.id, c.at, c.amount), (id, DateTime(2026, 11, 30, 8, 10), 1));
      expect(find.text('Coffee · 08:10'), findsOneWidget);

      await tapKey(t, key('entry-$id'));
      await t.tap(key('entryDelete'));
      await t.pumpAndSettle();
      expect(await db.select(db.caffeineEvents).get(), isEmpty);
      expect(key('entry-$id'), findsNothing);
      await finish(t);
    });
  });
}
