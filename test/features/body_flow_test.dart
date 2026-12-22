import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:engine/engine.dart' show TrainingDay;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/app/app.dart';
import 'package:gym_app/app/providers.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/data/periodic_repository.dart';
import 'package:gym_app/data/settings.dart';
import 'package:gym_app/data/training_repository.dart';
import 'package:gym_app/features/body/series.dart' show ChartRange;
import 'package:gym_app/features/body/photos.dart';
import 'package:gym_app/health/source.dart';
import 'package:gym_app/shared/nav_bar.dart';

import 'today_flow_test.dart' show FakeReminders, phone;

/// M5 flows at phone size: Body charts, measurements, photos, the periodic
/// card, the carry test and the AMRAP week in the logger.
void main() {
  late AppDatabase db;
  late DateTime now;
  late Directory photoDir;
  late List<String> captures;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    now = DateTime(2026, 12, 6, 9); // Sunday, calibration phase
    photoDir = Directory.systemTemp.createTempSync('gym_photos');
    captures = [];
  });

  tearDown(() {
    if (photoDir.existsSync()) photoDir.deleteSync(recursive: true);
  });

  Future<String?> fakeCapture(BuildContext _, String pose, File? ghost) async {
    captures.add('$pose:${ghost?.path.split('/').last ?? '-'}');
    final f = File('${photoDir.path}/tmp_$pose.jpg')
      ..writeAsBytesSync([0xFF, 0xD8, 0xFF]);
    return f.path;
  }

  Future<void> pumpApp(WidgetTester t) async {
    phone(t);
    await t.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          clockProvider.overrideWithValue(() => now),
          reminderSchedulerProvider.overrideWithValue(FakeReminders()),
          photoDirProvider.overrideWith((ref) async => photoDir),
          photoCaptureProvider.overrideWithValue(fakeCapture),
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

  Finder key(String k) => find.byKey(ValueKey(k));
  String text(WidgetTester t, String k) =>
      (t.widget<Text>(key(k)).data ??
      t.widget<Text>(key(k)).textSpan!.toPlainText());

  Future<void> tab(WidgetTester t, String label) async {
    await t.tap(
      find.descendant(
        of: find.byType(GymNavBar),
        matching: find.text(label.toUpperCase()),
      ),
    );
    await t.pumpAndSettle();
  }

  Future<void> tapVisible(WidgetTester t, String k) async {
    await t.ensureVisible(key(k));
    await t.pumpAndSettle();
    await t.tap(key(k));
    await t.pumpAndSettle();
  }

  testWidgets('Body charts render weight, composition and e1RM', (t) async {
    // Three weeks of morning weights, scale body fat, one Renpho CSV row
    // and a finished Push session.
    for (var i = 0; i < 21; i++) {
      final d = DateTime(2026, 11, 15 + i, 7);
      final date = isoDate(d);
      await db
          .into(db.bodyWeights)
          .insert(
            BodyWeightsCompanion.insert(
              id: 'w$i',
              date: date,
              measuredAt: d,
              kg: 64 + i * 0.05,
              phase: 'dry_run',
            ),
          );
      await db
          .into(db.healthRecords)
          .insert(
            HealthRecordsCompanion.insert(
              id: 'f$i',
              type: HealthType.bodyFat,
              startAt: d,
              endAt: d,
              value: 17 - i * 0.02,
              unit: 'PERCENT',
              origin: 'com.renpho.health',
              date: date,
              phase: 'dry_run',
            ),
          );
    }
    await db
        .into(db.renphoMeasurements)
        .insert(
          RenphoMeasurementsCompanion.insert(
            measuredAt: DateTime(2026, 12, 5, 7),
            date: '2026-12-05',
            muscleMassKg: const Value(50.2),
            visceralFat: const Value(5),
            raw: '{}',
            phase: 'calibration',
          ),
        );
    final repo = TrainingRepository(db, clock: () => now);
    final s = await repo.startSession(
      day: TrainingDay.push,
      settings: const Settings(),
      isDeload: false,
    );
    for (var i = 1; i <= 3; i++) {
      await repo.logSet(
        session: s,
        exerciseId: 'standing_barbell_press',
        setIndex: i,
        setType: 'working',
        loadKg: 40,
        reps: 8,
        rir: 2,
      );
    }
    await repo.finishSession(s.id, rpe: 8);

    await pumpApp(t);
    await tab(t, 'Body');
    expect(key('weightChart'), findsOneWidget);
    expect(find.text('No data in this range yet'), findsNothing);
    // Renpho writes no lean mass, so it is derived and labelled.
    expect(find.textContaining('Derived as weight'), findsOneWidget);
    expect(key('renphoExtras'), findsOneWidget);
    expect(find.text('50.2 kg'), findsOneWidget);
    // e1RM of the first primary lift (the press): 40 × (1 + 10/30).
    // The engine replay arrives a few frames later.
    for (var i = 0; i < 20 && key('strengthChart').evaluate().isEmpty; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    await t.ensureVisible(key('strengthChart'));
    expect(find.text('Standing barbell press'), findsOneWidget);
    expect(
      find.text('No sessions of this lift in this range yet'),
      findsNothing,
    );
    await t.ensureVisible(key('range-${ChartRange.all}'));
    await t.tap(key('range-${ChartRange.all}'));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    await finishTest(t);
  });

  testWidgets('measurements: typed once, then steppers in 3 taps', (t) async {
    await pumpApp(t);
    await tab(t, 'Body');
    await tapVisible(t, 'openMeasurements');
    expect(find.text('Measurements'), findsWidgets);
    expect(
      t.widget<FilledButton>(key('measureSave')).onPressed,
      isNull,
      reason: 'nothing entered yet',
    );
    await t.tap(key('waist-enter'));
    await t.pumpAndSettle();
    await t.enterText(key('typedValue'), '80.3');
    await t.tap(key('typedOk'));
    await t.pumpAndSettle();
    expect(text(t, 'waist-value'), '80.5 cm', reason: 'rounded to 0.5');
    await tapVisible(t, 'measureSave');
    expect(text(t, 'ms-waist'), '80.5 cm');
    expect(text(t, 'ms-chest'), '–');

    // Two weeks later: open, one step down, Save (3 taps).
    now = DateTime(2026, 12, 20, 9);
    await tapVisible(t, 'openMeasurements');
    expect(text(t, 'waist-value'), '80.5 cm', reason: 'pre-filled');
    expect(find.textContaining('last 80.5 cm (6 Dec)'), findsOneWidget);
    await t.tap(key('waist-minus'));
    await t.pump();
    await tapVisible(t, 'measureSave');
    expect(text(t, 'ms-waist'), '80.0 cm (−0.5)');
    final rows = await db.select(db.measurements).get();
    expect(rows.map((r) => r.waistCm), unorderedEquals([80.5, 80.0]));
    await finishTest(t);
  });

  testWidgets('photos: each pose with the previous one as ghost', (t) async {
    await pumpApp(t);
    await tab(t, 'Body');
    await tapVisible(t, 'openPhotos');
    await t.tap(key('pose-front'));
    await t.pumpAndSettle();
    await t.tap(key('pose-side'));
    await t.pumpAndSettle();
    expect(captures, ['front:-', 'side:-']);
    final rows = await db.select(db.progressPhotos).get();
    expect(rows.map((r) => r.pose), unorderedEquals(['front', 'side']));
    for (final r in rows) {
      expect(File('${photoDir.path}/${r.fileName}').existsSync(), isTrue);
      expect(r.fileName, startsWith('2026-12-06_${r.pose}_'));
    }
    expect(
      File('${photoDir.path}/tmp_front.jpg').existsSync(),
      isFalse,
      reason: 'the camera copy is removed',
    );
    // A month later the camera gets last month's front photo as ghost.
    final front = rows.firstWhere((r) => r.pose == 'front');
    await t.tap(key('pose-front'));
    await t.pumpAndSettle();
    expect(captures.last, 'front:${front.fileName}');
    expect(t.takeException(), isNull);
    await finishTest(t);
  });

  testWidgets('periodic card: due tasks, Not now, carry calibration', (
    t,
  ) async {
    await pumpApp(t);
    expect(key('periodicCard'), findsOneWidget);
    expect(key('periodic-measurements'), findsOneWidget);
    expect(key('periodic-photos'), findsOneWidget);
    expect(key('periodic-carryCalibration'), findsOneWidget);

    await tapVisible(t, 'periodicLater-photos');
    expect(key('periodic-photos'), findsNothing);

    await tapVisible(t, 'periodicGo-carryCalibration');
    expect(text(t, 'carryB'), startsWith('Exponent b = '));
    // 20 kg for 60 s, 28 kg for 30 s: one step down on the second time.
    for (var i = 0; i < 2; i++) {
      await t.tap(key('t2-minus'));
      await t.pump();
    }
    expect(text(t, 'carryB'), 'Exponent b = 2.06');
    await tapVisible(t, 'carrySave');
    expect(key('periodic-carryCalibration'), findsNothing);
    final c = await db.select(db.carryCalibrations).getSingle();
    expect((c.load1Kg, c.time1S, c.load2Kg, c.time2S), (20.0, 60, 28.0, 30));

    await tapVisible(t, 'periodicGo-measurements');
    expect(key('site-waist'), findsOneWidget);
    await finishTest(t);
  });

  testWidgets('AMRAP week: the last press set is an AMRAP set', (t) async {
    now = DateTime(2027, 1, 4, 18); // Monday of week 6: Push
    // The measurements and photos are done, so only the AMRAP note shows.
    final periodic = PeriodicRepository(db, clock: () => now);
    await periodic.saveMeasurement(waist: 80);
    await periodic.addPhoto(pose: 'front', fileName: 'x.jpg');
    await pumpApp(t);
    expect(key('periodic-amrapWeek'), findsOneWidget);
    expect(find.text('AMRAP week'), findsOneWidget);

    await tab(t, 'Train');
    await t.tap(key('start'));
    await t.pumpAndSettle();
    await t.tap(key('startConfirm'));
    for (var i = 0; i < 10; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    expect(key('amrapBanner-standing_barbell_press'), findsOneWidget);
    expect(key('check-amrap-3-both'), findsOneWidget);
    expect(key('check-working-2-both'), findsOneWidget);

    for (final j in [1, 2]) {
      await t.tap(key('rir-working-$j-both-2'));
      await t.pump();
      await t.tap(key('check-working-$j-both'));
      for (var i = 0; i < 5; i++) {
        await t.pump(const Duration(milliseconds: 100));
      }
    }
    // The predicted RIR is chosen before the set, as on any set. Centre the
    // row first: the floating Finish bar covers the bottom of the list.
    await Scrollable.ensureVisible(
      t.element(key('rir-amrap-3-both-1')),
      alignment: 0.5,
    );
    await t.pump();
    await t.tap(key('rir-amrap-3-both-1'));
    await t.pump();
    await t.tap(key('check-amrap-3-both'));
    for (var i = 0; i < 5; i++) {
      await t.pump(const Duration(milliseconds: 100));
    }
    final sets = await db.select(db.setLogs).get();
    final amrap = sets.singleWhere((s) => s.setIndex == 3);
    expect((amrap.setType, amrap.rir), ('amrap', 1));
    expect(key('amrapBanner-standing_barbell_press'), findsNothing);
    await finishTest(t);
  });
}
