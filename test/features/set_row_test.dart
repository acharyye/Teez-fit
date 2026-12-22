import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/app/app.dart';
import 'package:gym_app/app/providers.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/features/train/set_rows.dart' show parseLoad;
import 'package:gym_app/shared/theme.dart' show kRed;

import 'today_flow_test.dart' show FakeReminders, phone;

/// The set row on the A55 (owner, 19 Nov: the kg button was squeezed to
/// 44 dp against the − button), and putting in real weights: a changed kg
/// carries to the later open sets, and "typo?" asks once per exercise.
void main() {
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

  Future<void> finish(WidgetTester t) async {
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
    await db.close();
  }

  /// The press card's set [j] (first card, open).
  String kgText(WidgetTester t, int j) {
    final w = t.widget<Text>(
      find.descendant(
        of: key('load-working-$j-both'),
        matching: find.byType(Text),
      ),
    );
    return w.data ?? w.textSpan!.toPlainText();
  }

  Future<void> centre(WidgetTester t, String k) async {
    await Scrollable.ensureVisible(t.element(key(k)), alignment: 0.5);
    await t.pump();
  }

  testWidgets('kg, reps and ✓ have room and gaps at phone width', (t) async {
    await startPush(t);
    final kg = t.getRect(key('load-working-1-both'));
    final minus = t.getRect(key('reps-working-1-both-minus'));
    final plus = t.getRect(key('reps-working-1-both-plus'));
    final check = t.getRect(key('check-working-1-both'));
    expect(kg.width, greaterThanOrEqualTo(96));
    expect(minus.left - kg.right, greaterThanOrEqualTo(8));
    expect(check.left - plus.right, greaterThanOrEqualTo(8));
    expect(kg.height, greaterThanOrEqualTo(48));
    expect(t.takeException(), isNull);
    await finish(t);
  });

  testWidgets('a new kg on set 1 carries to sets 2 and 3; typo? once', (
    t,
  ) async {
    await startPush(t);
    final planned = kgText(t, 1);
    expect(kgText(t, 2), planned);

    // The seed is rough: +5 steps on set 1.
    await t.tap(key('load-working-1-both'));
    await t.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    final bigStep = find
        .descendant(of: sheet, matching: find.byType(OutlinedButton))
        .last; // +5Δ
    await t.tap(bigStep);
    await t.tap(bigStep);
    await t.pump();
    final picked =
        '${t.widget<TextField>(key('loadField')).controller!.text} kg';
    await t.tap(key('loadDone'));
    await settle(t);
    expect(picked, isNot(planned));
    expect(
      [kgText(t, 1), kgText(t, 2), kgText(t, 3)],
      [picked, picked, picked],
    );

    // Set 1: far from the seed, so "typo?" asks once.
    await t.tap(key('rir-working-1-both-2'));
    await t.pump();
    await t.tap(key('check-working-1-both'));
    await t.pumpAndSettle();
    expect(find.text('Typo?'), findsOneWidget);
    await t.tap(find.text('It is right'));
    await settle(t);
    // Set 2 at the same weight: no second question.
    await centre(t, 'rir-working-2-both-2');
    await t.tap(key('rir-working-2-both-2'));
    await t.pump();
    await t.tap(key('check-working-2-both'));
    await settle(t);
    expect(find.text('Typo?'), findsNothing);
    final sets = await db.select(db.setLogs).get();
    expect(sets, hasLength(2));
    expect(sets.map((s) => s.loadKg).toSet(), hasLength(1));
    expect(
      '${sets.first.loadKg}'.replaceFirst(RegExp(r'\.0$'), ''),
      picked.replaceFirst(' kg', ''),
    );
    expect(sets.first.targetLoadKg, isNot(sets.first.loadKg));
    await finish(t);
  });

  testWidgets('an exact load can be typed (owner, 24 Nov; #43)', (t) async {
    await startPush(t);
    await t.tap(key('load-working-1-both'));
    await t.pumpAndSettle();
    // Not a number: Done is disabled.
    await t.enterText(key('loadField'), '4.2.1');
    await t.pump();
    expect(find.text('Not a valid load'), findsOneWidget);
    expect(t.widget<FilledButton>(key('loadDone')).onPressed, isNull);
    // A comma works as the decimal mark.
    await t.enterText(key('loadField'), '41,25');
    await t.pump();
    await t.tap(key('loadDone'));
    await settle(t);
    expect([kgText(t, 1), kgText(t, 2)], ['41.25 kg', '41.25 kg']);
    expect(t.takeException(), isNull);
    await finish(t);
  });

  testWidgets('working sets show the target RIR (owner, 22 Dec)', (t) async {
    await startPush(t);
    final label = t.widget<Text>(key('rirTarget-working-1-both')).data!;
    expect(label, matches(RegExp(r'^TARGET RIR \d$')));
    final target = label.substring(label.length - 1);
    BorderSide? side(String v) =>
        t.widget<ChoiceChip>(key('rir-working-1-both-$v')).side;
    // Only the target chip is outlined in red, and it isn't pre-selected:
    // the actual RIR is still tapped before ✓.
    expect(side(target)?.color, kRed);
    for (final v in ['0', '1', '2', '3', '4', '5']) {
      if (v != target) expect(side(v), isNull);
    }
    expect(
      t.widget<ChoiceChip>(key('rir-working-1-both-$target')).selected,
      isFalse,
    );
    expect(t.widget<IconButton>(key('check-working-1-both')).onPressed, isNull);
    // Every working set has it; warm-ups don't.
    expect(key('rirTarget-working-3-both'), findsOneWidget);
    expect(find.byKey(const ValueKey('rirTarget-warmup-1-both')), findsNothing);
    expect(t.takeException(), isNull);
    await finish(t);
  });

  test('parseLoad', () {
    expect(parseLoad('22.5', allowNegative: false), 22.5);
    expect(parseLoad(' 7,75 ', allowNegative: false), 7.75);
    expect(parseLoad('10.123', allowNegative: false), 10.12);
    expect(parseLoad('-5', allowNegative: false), isNull);
    expect(parseLoad('-5', allowNegative: true), -5);
    expect(parseLoad('', allowNegative: false), isNull);
    expect(parseLoad('501', allowNegative: false), isNull);
  });
}
