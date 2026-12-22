import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/data/engine_bridge.dart';
import 'package:gym_app/data/training_repository.dart';
import 'package:gym_app/data/weights.dart';
import 'package:gym_app/health/renpho_csv.dart';
import 'package:gym_app/health/source.dart';
import 'package:gym_app/health/sync.dart';

import 'fake_health.dart';

/// The layout of Renpho's English export as far as known; the importer
/// finds columns by name, so order and extra columns don't matter.
const usCsv = '''
Time of Measurement,Weight(kg),BMI,Body Fat(%),Fat-free Body Weight(kg),Subcutaneous Fat(%),Visceral Fat,Body Water(%),Skeletal Muscle(%),Muscle Mass(kg),Bone Mass(kg),Protein(%),BMR(kcal),Metabolic Age,Remarks
"12/02/2026, 7:05:12 AM",63.2kg,20.6,15.0%,53.7kg,13.1%,4,59.8%,51.2%,50.8kg,2.9kg,18.9%,1532,22,
"12/01/2026, 7:02:40 AM",63.4kg,20.7,15.2%,53.8kg,13.3%,4,59.6%,51.0%,50.9kg,2.9kg,18.8%,1535,22,note
"12/01/2026, 9:15:00 PM",--,--,--,--,--,--,--,--,--,--,--,--,--,
not a date,1,2,3
''';

void main() {
  group('parse', () {
    test('US export: quoted times, units in cells, empty values', () {
      final p = parseRenphoCsv(usCsv);
      expect(p.rows, hasLength(3));
      expect(p.skipped, 1);
      final r = p.rows.first;
      expect(r.measuredAt, DateTime(2026, 12, 2, 7, 5, 12));
      expect(r.values, {
        'weightKg': 63.2,
        'bmi': 20.6,
        'bodyFatPct': 15.0,
        'fatFreeMassKg': 53.7,
        'subcutaneousFatPct': 13.1,
        'visceralFat': 4,
        'bodyWaterPct': 59.8,
        'skeletalMusclePct': 51.2,
        'muscleMassKg': 50.8,
        'boneMassKg': 2.9,
        'proteinPct': 18.9,
        'bmrKcal': 1532,
        'metabolicAge': 22,
      });
      expect(p.rows[2].measuredAt, DateTime(2026, 12, 1, 21, 15));
      expect(p.rows[2].values, isEmpty);
      // Unknown columns are kept in the raw row.
      expect(p.rows[1].raw['Remarks'], 'note');
      expect(p.columns['Remarks'], isNull);
    });

    test('semicolons, decimal commas, day-first dates, pounds', () {
      const csv =
          'Date;Time;Weight (lb);Body fat (%);BMI\n'
          '15.12.2026;06:58;139,8;15,1;20,6\n'
          '01.12.2026;07:01;140,2;15,3;20,7\n';
      final p = parseRenphoCsv(csv);
      expect(p.rows.map((r) => r.measuredAt), [
        DateTime(2026, 12, 15, 6, 58),
        DateTime(2026, 12, 1, 7, 1),
      ]);
      expect(p.rows.first.values['weightKg'], closeTo(63.41, 0.01));
      expect(p.rows.first.values['bodyFatPct'], 15.1);
    });

    test('ISO and month-name dates', () {
      expect(
        parseRenphoTime('2026-12-01 07:02:13'),
        DateTime(2026, 12, 1, 7, 2, 13),
      );
      expect(parseRenphoTime('2026/12/01 7:02'), DateTime(2026, 12, 1, 7, 2));
      expect(
        parseRenphoTime('Dec 1, 2026 7:02 PM'),
        DateTime(2026, 12, 1, 19, 2),
      );
      expect(
        parseRenphoTime('1 Dec 2026 12:10 AM'),
        DateTime(2026, 12, 1, 0, 10),
      );
      expect(parseRenphoTime('weight'), isNull);
    });
  });

  group('import', () {
    late AppDatabase db;
    final now = DateTime(2026, 12, 3, 20);
    setUp(() => db = AppDatabase(NativeDatabase.memory()));
    tearDown(() => db.close());

    test('importing the same file twice merges by timestamp', () async {
      final first = await importRenpho(
        db,
        parseRenphoCsv(usCsv),
        clock: () => now,
      );
      expect((first.added, first.merged, first.skipped), (3, 0, 1));
      expect(first.weightsAdded, 2);
      final again = await importRenpho(
        db,
        parseRenphoCsv(usCsv),
        clock: () => now,
      );
      expect((again.added, again.merged, again.weightsAdded), (0, 3, 0));
      expect(await db.select(db.renphoMeasurements).get(), hasLength(3));
      expect(await db.select(db.bodyWeights).get(), hasLength(2));
      final m = await (db.select(
        db.renphoMeasurements,
      )..where((r) => r.date.equals('2026-12-02'))).getSingle();
      expect((m.muscleMassKg, m.metabolicAge), (50.8, 22));
      expect(m.phase, 'calibration');
      expect(first.summary, contains('3 new'));
    });

    test('a weight Health Connect already has is not added again', () async {
      final hc = FakeHealth(
        points: [
          pt(
            HealthType.weight,
            63.2,
            DateTime(2026, 12, 2, 7, 5),
            origin: renpho,
          ),
        ],
      );
      await HealthSync(db, hc, clock: () => now).run();
      final r = await importRenpho(db, parseRenphoCsv(usCsv), clock: () => now);
      // 2 Dec came through Health Connect; only 1 Dec is new.
      expect(r.weightsAdded, 1);
      final w = await db.select(db.bodyWeights).get();
      expect(w.map((x) => x.source).toSet(), {'health_connect', 'renpho_csv'});
    });

    test('rows before the experiment start are left out (#49)', () async {
      final nov = usCsv.replaceFirst('"12/01/2026, 7:02', '"11/28/2026, 7:02');
      final r = await importRenpho(db, parseRenphoCsv(nov), clock: () => now);
      expect((r.added, r.earlier), (2, 1));
      expect(r.summary, contains('1 from before the experiment left out'));
      final dates = (await db.select(db.renphoMeasurements).get())
          .map((m) => m.date)
          .toSet();
      expect(dates, {'2026-12-01', '2026-12-02'});
      expect((await db.select(db.bodyWeights).get()).map((w) => w.date), [
        '2026-12-02',
      ]);
    });
  });

  group('daily weight', () {
    late AppDatabase db;
    setUp(() => db = AppDatabase(NativeDatabase.memory()));
    tearDown(() => db.close());

    test('the first scale weigh-in beats a manual entry that day', () async {
      final repo = TrainingRepository(db);
      final settings = await db.loadSettings();
      await repo.addBodyweight(
        65.0,
        settings,
        at: DateTime(2026, 12, 2, 6, 30),
      );
      await repo.addBodyweight(
        64.0,
        settings,
        at: DateTime(2026, 12, 1, 6, 30),
      );
      final hc = FakeHealth(
        points: [
          pt(
            HealthType.weight,
            63.2,
            DateTime(2026, 12, 2, 7, 5),
            origin: renpho,
          ),
          pt(
            HealthType.weight,
            63.9,
            DateTime(2026, 12, 2, 19, 0),
            origin: renpho,
          ),
        ],
      );
      await HealthSync(db, hc, clock: () => DateTime(2026, 12, 2, 20)).run();
      final d = dailyWeights(await db.select(db.bodyWeights).get());
      expect(d['2026-12-02']!.kg, 63.2); // morning scale, not evening or manual
      expect(d['2026-12-01']!.kg, 64.0); // manual where there is no scale
      final r = await replay(db, settings);
      expect(
        r.engine.bodyweightAverage(localDay(DateTime(2026, 12, 2))),
        63.2, // below 3 days the latest day's weight is used: the scale's
      );
    });
  });
}
