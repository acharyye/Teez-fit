import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/app/app.dart';
import 'package:gym_app/app/providers.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/features/train/plan.dart';

import 'today_flow_test.dart' show FakeReminders, phone;

/// Spec 04 §4.3 exercise menu: reorder, and substitute after sets.
void main() {
  group('pure', () {
    Exercise ex(String id, int pos) => Exercise(
      id: id,
      name: id,
      day: 'push',
      position: pos,
      workingSets: 3,
      warmupSets: 0,
      dropSets: 0,
      cls: 'reps',
      incrementKg: 2,
      muscleGroup: 'chest',
      isPrimary: false,
      iso: false,
      inProgram: true,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
      phase: 'dry_run',
    );
    final all = [
      ex('a', 0),
      ex('b', 1),
      ex('c', 2),
      ex('x', 3).copyWith(day: 'pull'),
    ];
    Substitution sub(String from, String to) => Substitution(
      id: '$from>$to',
      sessionId: 's',
      plannedExerciseId: from,
      usedExerciseId: to,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
      phase: 'dry_run',
    );
    List<String> ids(List<Slot> s) => [for (final x in s) x.exercise.id];

    test('a substitution before any set replaces the card', () {
      final s = sessionSlots(all, 'push', substitutions: [sub('b', 'x')]);
      expect(ids(s), ['a', 'x', 'c']);
      expect(s[1].plannedId, 'b');
    });

    test('after sets, the original stays and the substitute follows', () {
      final s = sessionSlots(
        all,
        'push',
        substitutions: [sub('b', 'x')],
        logged: {'b'},
      );
      expect(ids(s), ['a', 'b', 'x', 'c']);
      expect(s[2].plannedId, 'b');
    });

    test('a stored order wins; new cards follow their slot', () {
      final s = sessionSlots(
        all,
        'push',
        substitutions: [sub('b', 'x')],
        logged: {'b'},
        order: ['c', 'b', 'a'],
      );
      expect(ids(s), ['c', 'b', 'x', 'a']);
    });

    test('moveCard: next = before the first open card; or to the end', () {
      expect(moveCard(['a', 'b', 'c', 'd'], 'd', open: {'b', 'c', 'd'}), [
        'a',
        'd',
        'b',
        'c',
      ]);
      expect(moveCard(['a', 'b', 'c'], 'a', open: {'a'}, toEnd: true), [
        'b',
        'c',
        'a',
      ]);
    });
  });

  group('logger', () {
    late AppDatabase db;
    final now = DateTime(2026, 11, 30, 18); // Monday: Push
    setUp(() => db = AppDatabase(NativeDatabase.memory()));

    Finder key(String k) => find.byKey(ValueKey(k));
    Future<void> settle(WidgetTester t) async {
      for (var i = 0; i < 10; i++) {
        await t.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> startPush(WidgetTester t) async {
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
      await t.tap(key('tab-train'));
      await t.pumpAndSettle();
      await t.tap(key('start'));
      await t.pumpAndSettle();
      await t.tap(key('startConfirm'));
      await settle(t);
    }

    /// The session list is lazy: scroll to a card's menu, from the top.
    Future<void> menu(WidgetTester t, String id, String item) async {
      await t.drag(find.byType(ListView).first, const Offset(0, 3000));
      await settle(t);
      await t.scrollUntilVisible(
        key('menu-$id'),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      // Centre it: the floating Finish bar covers the bottom of the list.
      await Scrollable.ensureVisible(
        t.element(key('menu-$id')),
        alignment: 0.5,
      );
      await settle(t);
      await t.tap(key('menu-$id'));
      await settle(t);
      await t.tap(key(item));
      await settle(t);
    }

    double top(WidgetTester t, String id) =>
        t.getTopLeft(find.byKey(ValueKey('card-$id'))).dy;

    Future<void> toTop(WidgetTester t) async {
      await t.drag(find.byType(ListView).first, const Offset(0, 3000));
      await settle(t);
    }

    Future<List<String>> storedOrder() async {
      final kv = await db.select(db.keyValues).get();
      final v = kv.singleWhere((k) => k.key.startsWith('session.order.')).value;
      return RegExp(r'"([a-z_]+)"').allMatches(v).map((m) => m[1]!).toList();
    }

    Future<void> finish(WidgetTester t) async {
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 1));
      await db.close();
    }

    testWidgets('Do this next and Move to the end, kept per session', (
      t,
    ) async {
      await startPush(t);
      // The fly machine is free now: one tap brings it to the top, open.
      await menu(t, 'pec_fly_machine', 'moveNext');
      await toTop(t);
      expect(
        top(t, 'pec_fly_machine'),
        lessThan(top(t, 'standing_barbell_press')),
      );
      expect(
        find.descendant(
          of: key('card-pec_fly_machine'),
          matching: key('check-working-1-both'),
        ),
        findsOneWidget,
        reason: 'the moved card is the open one',
      );
      expect((await storedOrder()).take(2), [
        'pec_fly_machine',
        'standing_barbell_press',
      ]);
      // The press rack is busy: to the end.
      await menu(t, 'standing_barbell_press', 'moveEnd');
      final order = await storedOrder();
      expect(order.first, 'pec_fly_machine');
      expect(order.last, 'standing_barbell_press');
      expect(order, hasLength(7));
      await finish(t);
    });

    testWidgets('switch for the rest after a logged set', (t) async {
      await startPush(t);
      // One set of the press, then the rack is taken.
      await t.tap(key('rir-working-1-both-2'));
      await t.pump();
      await t.tap(key('check-working-1-both'));
      await settle(t);
      await menu(t, 'standing_barbell_press', 'substitute');
      // Today's exercises aren't offered; another day's are.
      final sheet = find.byType(BottomSheet);
      Finder inSheet(String text) =>
          find.descendant(of: sheet, matching: find.text(text));
      expect(inSheet('Incline barbell bench press'), findsNothing);
      expect(inSheet('Standing barbell press'), findsNothing);
      await t.scrollUntilVisible(
        inSheet('Seated dumbbell press'),
        200,
        scrollable: find.descendant(
          of: sheet,
          matching: find.byType(Scrollable),
        ),
      );
      await t.tap(inSheet('Seated dumbbell press'));
      await settle(t);
      await t.tap(find.text('Busy'));
      await settle(t);

      expect(
        find.text('Switched to Seated dumbbell press after 1 set'),
        findsOneWidget,
      );
      await toTop(t);
      // The substitute comes right after the press card, and opens.
      final press = top(t, 'standing_barbell_press');
      final seated = top(t, 'seated_dumbbell_press');
      expect(seated, greaterThan(press));
      expect(
        find.descendant(
          of: key('card-seated_dumbbell_press'),
          matching: key('check-working-1-both'),
        ),
        findsOneWidget,
      );
      final sub = await db.select(db.substitutions).getSingle();
      expect(
        (sub.plannedExerciseId, sub.usedExerciseId, sub.reason),
        ('standing_barbell_press', 'seated_dumbbell_press', 'equipment_busy'),
      );
      final sets = await db.select(db.setLogs).get();
      expect(sets.single.exerciseId, 'standing_barbell_press');
      await finish(t);
    });
  });
}
