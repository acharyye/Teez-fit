import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/app/app.dart';
import 'package:gym_app/app/providers.dart';
import 'package:gym_app/data/daily_repository.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/data/settings.dart';
import 'package:gym_app/shared/nav_bar.dart';

import 'insights_test.dart' show seedWeek;
import 'today_flow_test.dart' show FakeReminders, phone;

/// Adding a forgotten check-in and correcting one (spec 02 §8: edits after
/// the day keep the original in the audit log).
void main() {
  late AppDatabase db;
  late DateTime now;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await seedWeek(db, (_) {});
    now = DateTime(2026, 12, 11, 20); // Friday
  });

  group('repository', () {
    tearDown(() => db.close());
    DailyRepository repo() => DailyRepository(db, clock: () => now);

    test('a past morning: only changed fields are audited', () async {
      await repo().editMorning(
        '2026-12-07',
        const MorningAnswers(
          energy: 3,
          soreness: 0,
          illness: 'none',
          alcohol: 0,
        ),
      );
      final m = await (db.select(
        db.morningCheckins,
      )..where((x) => x.date.equals('2026-12-07'))).getSingle();
      expect(m.energy, 3);
      final audit = await db.select(db.auditLog).get();
      expect(
        audit.map((a) => (a.tableName_, a.field, a.oldValue, a.newValue)),
        [('morning_checkins', 'energy', '2', '3')],
      );
    });

    test('a forgotten past morning is added and flagged late', () async {
      await repo().editMorning('2026-12-06', const MorningAnswers(mood: 2));
      final m = await (db.select(
        db.morningCheckins,
      )..where((x) => x.date.equals('2026-12-06'))).getSingle();
      expect((m.mood, m.soreness, m.checkinLate), (2, 0, true));
      expect(await db.select(db.auditLog).get(), isEmpty);
    });

    test('today: edits need no audit row', () async {
      now = DateTime(2026, 12, 10, 20);
      await repo().editMorning('2026-12-10', const MorningAnswers(energy: 1));
      expect(await db.select(db.auditLog).get(), isEmpty);
    });

    test('a past evening: protein and a supplement corrected', () async {
      await repo().editEvening(
        date: '2026-12-08',
        protein: 'yes',
        notTaken: {},
        settings: const Settings(),
        proteinTarget: 110,
      );
      final audit = await db.select(db.auditLog).get();
      expect(
        audit.map((a) => (a.tableName_, a.field, a.oldValue, a.newValue)),
        [
          ('evening_checkins', 'protein_target_hit', 'partly', 'yes'),
          ('supplement_intakes', 'taken', 'false', 'true'),
        ],
      );
      final intakes = await (db.select(
        db.supplementIntakes,
      )..where((s) => s.date.equals('2026-12-08'))).get();
      expect(intakes.every((s) => s.taken), isTrue);
    });
  });

  testWidgets('Insights → a day → add the forgotten evening', (t) async {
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
    expect(
      t.widget<Text>(find.byKey(const ValueKey('adhEvening'))).data,
      '3 of 4 (75 %)',
    );
    // Thursday 10 Dec had no evening check-in.
    await t.tap(find.byKey(const ValueKey('day-2026-12-10')));
    await t.pumpAndSettle();
    expect(find.text('Thu 10 Dec'), findsOneWidget);
    expect(find.text('Not done that day'), findsOneWidget); // the evening
    final yes = find.byKey(const ValueKey('protein-yes'));
    await t.ensureVisible(yes);
    await t.tap(yes);
    await t.pump();
    final save = find.byKey(const ValueKey('daySave'));
    await t.ensureVisible(save);
    await t.tap(save);
    await t.pumpAndSettle();
    for (var i = 0; i < 5; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    final e = await (db.select(
      db.eveningCheckins,
    )..where((x) => x.date.equals('2026-12-10'))).getSingle();
    expect(e.proteinTargetHit, 'yes');
    expect(
      t.widget<Text>(find.byKey(const ValueKey('adhEvening'))).data,
      '4 of 4 (100 %)',
    );
    expect(t.takeException(), isNull);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
    await db.close();
  });
}
