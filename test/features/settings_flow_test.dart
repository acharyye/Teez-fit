import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/app/app.dart';
import 'package:gym_app/app/providers.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/data/dry_run.dart';
import 'package:gym_app/features/body/photos.dart' show photoDirProvider;

import 'today_flow_test.dart' show FakeReminders, phone;

/// Owner's phone check, 18 Nov: the default gym was lost on leaving
/// Settings; the dry run's data must be deletable before 1 Dec.
void main() {
  late AppDatabase db;
  late DateTime now;
  late Directory photoDir;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    now = DateTime(2026, 11, 25, 18); // dry run
    photoDir = Directory.systemTemp.createTempSync('gym_photos');
  });
  tearDown(() {
    if (photoDir.existsSync()) photoDir.deleteSync(recursive: true);
  });

  Future<void> pumpApp(WidgetTester t) async {
    phone(t);
    await t.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          clockProvider.overrideWithValue(() => now),
          reminderSchedulerProvider.overrideWithValue(FakeReminders()),
          photoDirProvider.overrideWith((ref) async => photoDir),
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
  final list = find.byType(Scrollable).first;

  Future<void> openSettings(WidgetTester t) async {
    await t.tap(key('settings'));
    await t.pumpAndSettle();
  }

  /// A finished dry-run Push session with two sets of the first exercise,
  /// a check-in, a coffee, a manual and a scale weight, a body fat record,
  /// a Renpho CSV row, a tape measurement, a photo and a carry test.
  Future<String> seedDryRun({String phase = 'dry_run'}) async {
    final ex = await (db.select(
      db.exercises,
    )..where((e) => e.day.equals('push'))).get();
    final id = ex.first.id;
    final start = DateTime(2026, 11, 24, 18);
    await db
        .into(db.sessions)
        .insert(
          SessionsCompanion.insert(
            id: 's1',
            plannedDay: 'push',
            startedAt: start,
            endedAt: Value(start.add(const Duration(hours: 1))),
            algorithmVersion: '1.2.1',
            mode: 'normal',
            trigger: 'totalReps',
            phase: phase,
          ),
        );
    for (final (i, load, reps) in [(1, 42.5, 8), (2, 40.0, 7)]) {
      await db
          .into(db.setLogs)
          .insert(
            SetLogsCompanion.insert(
              id: 'x$i',
              sessionId: 's1',
              exerciseId: id,
              setIndex: i,
              setType: 'working',
              loadKg: load,
              reps: Value(reps),
              rir: const Value(2),
              completedAt: start.add(Duration(minutes: 5 * i)),
              phase: phase,
            ),
          );
    }
    await db
        .into(db.morningCheckins)
        .insert(
          MorningCheckinsCompanion.insert(
            id: 'm1',
            date: '2026-11-24',
            checkinTime: DateTime(2026, 11, 24, 8),
            phase: phase,
          ),
        );
    await db
        .into(db.caffeineEvents)
        .insert(
          CaffeineEventsCompanion.insert(
            id: 'c1',
            at: DateTime(2026, 11, 24, 9),
            date: '2026-11-24',
            phase: phase,
          ),
        );
    for (final (wid, source) in [
      ('w1', 'manual'),
      ('hc:w2', 'health_connect'),
    ]) {
      await db
          .into(db.bodyWeights)
          .insert(
            BodyWeightsCompanion.insert(
              id: wid,
              date: '2026-11-24',
              measuredAt: DateTime(2026, 11, 24, 7),
              kg: 64.5,
              source: Value(source),
              phase: phase,
            ),
          );
    }
    final at = DateTime(2026, 11, 24, 7);
    await db
        .into(db.healthRecords)
        .insert(
          HealthRecordsCompanion.insert(
            id: 'fat1',
            type: 'BODY_FAT_PERCENTAGE',
            startAt: at,
            endAt: at,
            value: 16.9,
            unit: 'PERCENT',
            origin: 'com.renpho.health',
            date: '2026-11-24',
            phase: phase,
          ),
        );
    await db
        .into(db.renphoMeasurements)
        .insert(
          RenphoMeasurementsCompanion.insert(
            measuredAt: at,
            date: '2026-11-24',
            raw: '{}',
            phase: phase,
          ),
        );
    await db
        .into(db.measurements)
        .insert(
          MeasurementsCompanion.insert(
            id: 'tape1',
            date: '2026-11-24',
            measuredAt: at,
            waistCm: const Value(80),
            phase: phase,
          ),
        );
    File('${photoDir.path}/p1.jpg').writeAsBytesSync([1, 2, 3]);
    await db
        .into(db.progressPhotos)
        .insert(
          ProgressPhotosCompanion.insert(
            id: 'p1',
            date: '2026-11-24',
            takenAt: at,
            pose: 'front',
            fileName: 'p1.jpg',
            phase: phase,
          ),
        );
    await db
        .into(db.carryCalibrations)
        .insert(
          CarryCalibrationsCompanion.insert(
            id: 'carry1',
            date: '2026-11-24',
            testedAt: at,
            load1Kg: 24,
            time1S: 60,
            load2Kg: 32,
            time2S: 35,
            phase: phase,
          ),
        );
    return id;
  }

  testWidgets('the default gym is kept without a Save button', (t) async {
    await pumpApp(t);
    await openSettings(t);
    await t.scrollUntilVisible(key('defaultGym'), 200, scrollable: list);
    await t.enterText(key('defaultGym'), 'McFit Mitte');
    // Leave at once, before the save delay: closing the screen saves too.
    await t.pageBack();
    await t.pumpAndSettle();
    expect((await db.loadSettings()).defaultGym, 'McFit Mitte');

    await openSettings(t);
    await t.scrollUntilVisible(key('defaultGym'), 200, scrollable: list);
    expect(find.text('McFit Mitte'), findsOneWidget);
    await finishTest(t);
  });

  testWidgets('delete dry-run data: everything before the start goes, '
      'the loads stay', (t) async {
    final ex = await seedDryRun();
    await pumpApp(t);
    await openSettings(t);
    await t.scrollUntilVisible(key('dryRunDelete'), 300, scrollable: list);
    expect(
      t.widget<Text>(key('dryRunSummary')).data,
      contains(
        '1 workout (2 sets), 1 check-in, 1 quick log, '
        '1 weight entered by hand, 3 Health Connect or Renpho records, '
        '1 tape measurement, 1 progress photo, 1 carry test',
      ),
    );
    await t.ensureVisible(key('dryRunDelete'));
    await t.pumpAndSettle();
    await t.tap(key('dryRunDelete'));
    await t.pumpAndSettle();
    await t.tap(key('dryRunConfirm'));
    await t.pumpAndSettle();

    expect(await db.select(db.sessions).get(), isEmpty);
    expect(await db.select(db.setLogs).get(), isEmpty);
    expect(await db.select(db.morningCheckins).get(), isEmpty);
    expect(await db.select(db.caffeineEvents).get(), isEmpty);
    // Decision #49 (1 Dec): measurements go too, so the charts start fresh.
    expect(await db.select(db.bodyWeights).get(), isEmpty);
    expect(await db.select(db.healthRecords).get(), isEmpty);
    expect(await db.select(db.renphoMeasurements).get(), isEmpty);
    expect(await db.select(db.measurements).get(), isEmpty);
    expect(await db.select(db.progressPhotos).get(), isEmpty);
    expect(await db.select(db.carryCalibrations).get(), isEmpty);
    expect(File('${photoDir.path}/p1.jpg').existsSync(), isFalse);
    final e = await (db.select(
      db.exercises,
    )..where((x) => x.id.equals(ex))).getSingle();
    expect(e.startLoad, 42.5);
    expect(e.startReps, '[8,7]');
    expect(await db.select(db.exercises).get(), hasLength(greaterThan(30)));
    expect(key('dryRunDelete'), findsNothing, reason: 'nothing left');
    await finishTest(t);
  });

  test('calibration data is never touched', () async {
    await seedDryRun(phase: 'calibration');
    expect((await countDryRun(db)).total, 0);
    await deleteDryRunData(db);
    expect(await db.select(db.sessions).get(), hasLength(1));
    expect(await db.select(db.bodyWeights).get(), hasLength(2));
    expect(await db.select(db.healthRecords).get(), hasLength(1));
    expect(await db.select(db.progressPhotos).get(), hasLength(1));
    expect(File('${photoDir.path}/p1.jpg').existsSync(), isTrue);
    await db.close();
  });
}
