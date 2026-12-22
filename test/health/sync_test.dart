import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/health/health_repository.dart';
import 'package:gym_app/health/source.dart';
import 'package:gym_app/health/summary.dart';
import 'package:gym_app/health/sync.dart';

import 'fake_health.dart';

void main() {
  late AppDatabase db;
  late FakeHealth hc;
  late DateTime clock;
  late HealthSync sync;

  Future<List<HealthRecord>> rows([String? type]) => (db.select(
    db.healthRecords,
  )..where((r) => type == null ? r.id.isNotNull() : r.type.equals(type))).get();

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    hc = FakeHealth(points: sample());
    clock = t(2, 9);
    sync = HealthSync(db, hc, clock: () => clock);
    await db
        .into(db.sessions)
        .insert(
          SessionsCompanion.insert(
            id: 'w1',
            plannedDay: 'push',
            startedAt: t(1, 18),
            endedAt: Value(t(1, 19)),
            algorithmVersion: '1.2.1',
            mode: 'normal',
            trigger: 'totalReps',
            phase: 'calibration',
          ),
        );
  });
  tearDown(() => db.close());

  test('first sync stores every type with its origin', () async {
    final r = await sync.run();
    expect(r!.ok, isTrue);
    expect((await rows(HealthType.weight)).single.origin, renpho);
    expect(await rows(HealthType.sleepSession), hasLength(1));
    expect(await rows(HealthType.sleepLight), hasLength(2));
    expect((await rows(HealthType.hrv)).single.value, 50);

    // The weight also feeds the engine, marked as from Health Connect.
    final w = await db.select(db.bodyWeights).getSingle();
    expect(
      (w.kg, w.source, w.origin, w.date),
      (63.2, 'health_connect', renpho, '2026-12-02'),
    );
    expect(w.phase, 'calibration');
  });

  test('steps are one total per day and origin, never added across', () async {
    await sync.run();
    final s = {
      for (final r in await rows(HealthType.steps))
        '${r.origin} ${r.date}': r.value,
    };
    expect(s, {
      '$fitbit 2026-12-01': 3000,
      '$samsung 2026-12-01': 3200,
      '$fitbit 2026-12-02': 500,
    });
    // Re-reading whole days gives the same totals, not doubled ones.
    clock = t(2, 12);
    await sync.run(); // force: the runner's 10-minute gap is not involved
    expect((await rows(HealthType.steps)).map((r) => r.value).toSet(), {
      3000.0,
      3200.0,
      500.0,
    });
  });

  test('heart rate only during workouts plus 30 minutes', () async {
    await sync.run();
    final hr = await rows(HealthType.heartRate);
    expect(hr.map((r) => r.value), unorderedEquals([120, 100]));
  });

  test('a second sync updates rows instead of adding duplicates', () async {
    await sync.run();
    final before = (await rows()).length;
    clock = t(2, 12);
    hc.points = [
      for (final p in sample())
        p.type == HealthType.weight
            ? pt(
                HealthType.weight,
                63.0,
                p.start,
                origin: renpho,
                id: p.recordId,
              )
            : p,
    ];
    await sync.run();
    expect((await rows()).length, before);
    expect((await rows(HealthType.weight)).single.value, 63.0);
    expect((await db.select(db.bodyWeights).getSingle()).kg, 63.0);
  });

  test(
    'a re-read without changes keeps updated_at (data check, 24 Nov)',
    () async {
      await sync.run();
      Map<String, DateTime> stamps(List<HealthRecord> r) => {
        for (final x in r) x.id: x.updatedAt,
      };
      final first = stamps(await rows());
      final weightAt = (await db.select(db.bodyWeights).getSingle()).updatedAt;
      clock = t(2, 15);
      await sync.run();
      expect(stamps(await rows()), first);
      expect((await db.select(db.bodyWeights).getSingle()).updatedAt, weightAt);
      // A changed weight is rewritten and stamped.
      clock = t(2, 18);
      hc.points = [
        for (final p in sample())
          p.type == HealthType.weight
              ? pt(
                  HealthType.weight,
                  63.0,
                  p.start,
                  origin: renpho,
                  id: p.recordId,
                )
              : p,
      ];
      await sync.run();
      final w = (await rows(HealthType.weight)).single;
      expect(w.updatedAt, isNot(first[w.id]));
      expect(
        (await db.select(db.bodyWeights).getSingle()).updatedAt,
        isNot(weightAt),
      );
    },
  );

  test('records uploaded late with older times are still read', () async {
    await sync.run();
    clock = t(2, 15);
    // Fitbit uploads the HRV of the night before only now.
    hc.points = [...sample(), pt(HealthType.hrv, 44, t(1, 6, 40))];
    await sync.run();
    expect(
      (await rows(HealthType.hrv)).map((r) => r.value),
      unorderedEquals([50, 44]),
    );
    // Each type reads from its last sync minus the 7-day look-back, but
    // never before the experiment start (#49).
    List<DateTime> hrvFrom() => [
      for (final r in hc.reads)
        if (r.$1 == HealthType.hrv) r.$2,
    ];
    expect(hrvFrom().last, DateTime(2026, 12, 1));
    clock = t(20, 9);
    await sync.run();
    clock = t(20, 15);
    await sync.run();
    expect(hrvFrom().last, t(20, 9).subtract(HealthSync.lookback));
  });

  test(
    'a week of data uploaded at once after the Fitbit app was offline',
    () async {
      await sync.run();
      clock = t(7, 20); // the Fitbit app syncs again five days later
      hc.points = [
        ...sample(),
        for (var d = 3; d <= 7; d++) pt(HealthType.hrv, 40.0 + d, t(d, 6, 30)),
      ];
      await sync.run();
      expect((await rows(HealthType.hrv)), hasLength(6));
    },
  );

  test('a full sync re-reads 30 days', () async {
    await sync.run();
    clock = t(13, 9);
    await sync.run();
    clock = t(20, 9);
    // Uploaded only now, dated 5 Dec: more than 7 days before the last sync.
    hc.points = [...sample(), pt(HealthType.hrv, 41, t(5, 6, 30))];
    await sync.run();
    expect((await rows(HealthType.hrv)), hasLength(1));
    await sync.run(full: true);
    expect((await rows(HealthType.hrv)), hasLength(2));
  });

  test('without access nothing is read or written', () async {
    hc.available = false;
    expect(await sync.run(), isNull);
    hc.available = true;
    hc.background = false;
    expect(await sync.run(background: true), isNull);
    expect(hc.reads, isEmpty);
    expect(await rows(), isEmpty);
  });

  test('types the user did not allow are skipped', () async {
    hc.granted = {HealthType.weight};
    await sync.run();
    expect(hc.reads.map((r) => r.$1).toSet(), {HealthType.weight});
    expect((await rows()).map((r) => r.type).toSet(), {HealthType.weight});
  });

  test('summaries: sleep, HRV, steps and gaps', () async {
    await sync.run();
    final all = await rows();
    final night = sleepEndingOn('2026-12-02', all)!;
    expect(night.inBedMin, 450);
    // Asleep = in bed minus awake stages; deep sleep from the stages.
    expect(night.asleepMin, 435);
    expect(night.stages[HealthType.sleepDeep], 90);
    expect(hoursMinutes(night.asleepMin), '7 h 15 min');
    expect(latestOn(HealthType.hrv, '2026-12-02', all)!.value, 50);
    expect(latestOn(HealthType.bodyFat, '2026-12-02', all)!.value, 15.0);
    // The wearable's steps win over the phone's.
    expect(stepsOn('2026-12-01', all), 3000);

    final seen = await HealthRepository(db).seen();
    expect(dataGaps(seen, t(2, 12)).any, isFalse);
    final later = dataGaps(seen, t(3, 12));
    expect(later.wearableSince, isNotNull); // > 24 h without Fitbit data
    expect(later.scaleSince, isNull); // the scale gets 48 h
    expect(dataGaps(seen, t(4, 8)).scaleSince, t(2, 7, 5));
  });

  test('nothing before the experiment start is read (#49)', () async {
    // Health Connect still holds the dry run's weigh-ins and steps.
    final nov = DateTime(2026, 11, 28, 7);
    hc = FakeHealth(
      points: [
        ...sample(),
        pt(HealthType.weight, 64.5, nov, origin: renpho, unit: 'KILOGRAM'),
        pt(HealthType.steps, 4000, nov, end: nov.add(const Duration(hours: 1))),
      ],
    );
    sync = HealthSync(db, hc, clock: () => clock);
    await sync.run(full: true);
    expect(
      (await rows()).where((r) => r.date.compareTo('2026-12-01') < 0),
      isEmpty,
    );
    expect((await db.select(db.bodyWeights).get()).map((w) => w.date), [
      '2026-12-02',
    ]);
  });
}
