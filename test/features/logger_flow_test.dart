import 'package:drift/native.dart';
import 'package:engine/engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/app/app.dart';
import 'package:gym_app/app/providers.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/data/settings.dart';
import 'package:gym_app/data/training_repository.dart';

/// Samsung A55: 1080 × 2340 px at 450 dpi ≈ 384 × 832 dp.
void phone(WidgetTester t) {
  t.view.physicalSize = const Size(1080, 2340);
  t.view.devicePixelRatio = 1080 / 384;
  addTearDown(t.view.reset);
}

void main() {
  late AppDatabase db;
  var now = DateTime(2026, 11, 30, 18); // Monday: Push

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    now = DateTime(2026, 11, 30, 18);
  });

  Future<void> pumpApp(WidgetTester t) async {
    phone(t);
    await t.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          clockProvider.overrideWithValue(() => now),
        ],
        child: const GymApp(),
      ),
    );
    await t.pumpAndSettle();
  }

  Future<void> finishTest(WidgetTester t) async {
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 1));
    await db.close();
  }

  /// pumpAndSettle never settles on the session screen (1 s rest timer).
  Future<void> settle(WidgetTester t) async {
    for (var i = 0; i < 10; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
  }

  bool enabled(WidgetTester t, String key) =>
      t.widget<IconButton>(find.byKey(ValueKey(key))).onPressed != null;

  testWidgets('a full Push session can be logged offline', (t) async {
    await pumpApp(t);
    await t.tap(find.byKey(const ValueKey('tab-train')));
    await t.pumpAndSettle();
    expect(find.text('START PUSH'), findsOneWidget);
    expect(find.text('STANDING BARBELL PRESS'), findsOneWidget);

    await t.tap(find.byKey(const ValueKey('start')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const ValueKey('meal-2-3h')));
    await t.tap(find.byKey(const ValueKey('startConfirm')));
    await settle(t);

    // The first card is open. Its header shows only the name (owner,
    // 24 Nov): the prescription and its reason were on the Train tab.
    expect(find.text('STANDING BARBELL PRESS'), findsOneWidget);
    expect(
      find.text('First session: pick a load, stop each set at RIR 2'),
      findsNothing,
    );
    // No warm-up rows and no way to add them (owner, 22 Dec; #55).
    expect(find.byKey(const ValueKey('check-warmup-1-both')), findsNothing);
    expect(find.text('Warm-up'), findsNothing);
    final row1 = 'working-1-both';
    expect(enabled(t, 'check-$row1'), isFalse, reason: 'RIR is required');
    await t.tap(find.byKey(ValueKey('rir-$row1-1')));
    await t.pump();
    expect(enabled(t, 'check-$row1'), isTrue);
    await t.tap(find.byKey(ValueKey('check-$row1')));
    await settle(t);
    expect(find.byKey(ValueKey('done-$row1')), findsOneWidget);
    expect(
      t.widget<Text>(find.byKey(const ValueKey('restTimer'))).data,
      '0:00',
    );

    for (final j in [2, 3]) {
      now = now.add(const Duration(minutes: 3));
      await t.tap(find.byKey(ValueKey('rir-working-$j-both-2')));
      await t.pump();
      await t.tap(find.byKey(ValueKey('check-working-$j-both')));
      await settle(t);
    }
    final sets = await db.select(db.setLogs).get();
    expect(sets, hasLength(3));
    expect(sets.map((s) => (s.loadKg, s.reps, s.setType)).toSet(), {
      (40.0, 8, 'working'),
      (40.0, 7, 'working'),
    });
    expect(sets.first.rir, 1);

    // Finish: RPE, then the summary.
    await t.tap(find.byKey(const ValueKey('finish')));
    await settle(t);
    await t.tap(find.byKey(const ValueKey('rpe-8')));
    await t.pump();
    await t.tap(find.byKey(const ValueKey('finishConfirm')));
    await settle(t);
    expect(find.text('Workout saved'), findsOneWidget);
    expect(find.textContaining('Standing barbell press:'), findsOneWidget);
    await t.tap(find.text('Done'));
    await settle(t);

    final s = await db.select(db.sessions).getSingle();
    expect(s.endedAt, isNotNull);
    expect(s.sessionRpe, 8);
    expect(s.lastMeal, '2-3h');
    expect(s.algorithmVersion, '1.2.2');
    expect(find.text('START PULL'), findsNothing); // Monday stays Push
    await finishTest(t);
  });

  testWidgets('the next session shows the increase and its reason', (t) async {
    final repo = TrainingRepository(db, clock: () => now);
    await (() async {
      final s = await repo.startSession(
        day: TrainingDay.push,
        settings: const Settings(),
        isDeload: false,
      );
      for (var j = 1; j <= 3; j++) {
        await repo.logSet(
          session: s,
          exerciseId: 'standing_barbell_press',
          setIndex: j,
          setType: 'working',
          loadKg: 50,
          reps: 10,
          rir: j == 1 ? 1 : 2,
        );
      }
      await repo.finishSession(s.id);
    })();
    now = now.add(const Duration(days: 7));
    await pumpApp(t);
    await t.tap(find.byKey(const ValueKey('tab-train')));
    await t.pumpAndSettle();
    expect(find.textContaining('52 kg · targets 7 / 6 / 5'), findsOneWidget);
    expect(
      find.textContaining('+2 kg: 30 reps last time (≥ 30)'),
      findsOneWidget,
    );
    await finishTest(t);
  });

  testWidgets('a mode switch in settings changes the shown targets', (t) async {
    final repo = TrainingRepository(db, clock: () => now);
    await (() async {
      final s = await repo.startSession(
        day: TrainingDay.push,
        settings: const Settings(),
        isDeload: false,
      );
      for (var j = 1; j <= 3; j++) {
        await repo.logSet(
          session: s,
          exerciseId: 'standing_barbell_press',
          setIndex: j,
          setType: 'working',
          loadKg: 50,
          reps: 10,
          rir: j == 1 ? 1 : 2,
        );
      }
      await repo.finishSession(s.id);
      await db.saveSettings(const Settings(mode: Mode.hardcore));
    })();
    now = now.add(const Duration(days: 7));
    await pumpApp(t);
    await t.tap(find.byKey(const ValueKey('tab-train')));
    await t.pumpAndSettle();
    expect(find.textContaining('52 kg · targets 8 / 7 / 6'), findsOneWidget);
    await finishTest(t);
  });
}
