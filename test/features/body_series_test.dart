import 'package:engine/engine.dart' show ExerciseResult, dayOf;
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/features/body/series.dart';
import 'package:gym_app/health/source.dart';

void main() {
  final d0 = dayOf(DateTime(2026, 12, 1));

  group('rollingMean', () {
    test('needs 3 entries in the 7 days ending that day', () {
      final line = rollingMean({d0: 64, d0 + 1: 65, d0 + 3: 66, d0 + 9: 70});
      expect(line.first, (day: d0, v: null));
      expect(line[1].v, isNull); // 2 entries
      expect(line[3].v, closeTo(65, 1e-9)); // 64, 65, 66
      expect(line[6].v, closeTo(65, 1e-9)); // window d0..d0+6
      expect(line[7].v, isNull); // d0+1..d0+7: 65, 66
      expect(line.last.v, isNull); // d0+3..d0+9: 66, 70
      expect(line, hasLength(10), reason: 'every calendar day, gaps as null');
    });

    test('empty input', () => expect(rollingMean({}), isEmpty));
  });

  HealthRecord rec(String type, DateTime at, double v) => HealthRecord(
    id: '$type$at',
    type: type,
    startAt: at,
    endAt: at,
    value: v,
    unit: '',
    origin: 'com.renpho.health',
    date:
        '${at.year}-${at.month.toString().padLeft(2, '0')}-${at.day.toString().padLeft(2, '0')}',
    createdAt: at,
    updatedAt: at,
    phase: 'calibration',
  );

  RenphoMeasurement csv(
    DateTime at, {
    double? fat,
    double? ffm,
  }) => RenphoMeasurement(
    measuredAt: at,
    date:
        '${at.year}-${at.month.toString().padLeft(2, '0')}-${at.day.toString().padLeft(2, '0')}',
    bodyFatPct: fat,
    fatFreeMassKg: ffm,
    raw: '{}',
    createdAt: at,
    updatedAt: at,
    phase: 'calibration',
  );

  test('composition: first record of the day, CSV fallback, derived lean', () {
    final c = composition(
      health: [
        rec(HealthType.bodyFat, DateTime(2026, 12, 1, 7), 16),
        rec(HealthType.bodyFat, DateTime(2026, 12, 1, 6), 17), // earlier wins
        rec(HealthType.leanMass, DateTime(2026, 12, 2, 7), 54),
        rec(HealthType.bodyFat, DateTime(2026, 12, 2, 7), 15),
      ],
      csv: [
        csv(DateTime(2026, 12, 1, 6), fat: 99, ffm: 53.5), // fat from HC wins
        csv(DateTime(2026, 12, 3, 6), fat: 15.5),
      ],
      weights: {d0: 64, d0 + 1: 64, d0 + 2: 64},
    );
    expect(c.fat, {d0: 17, d0 + 1: 15, d0 + 2: 15.5});
    expect(c.lean[d0], 53.5, reason: 'measured CSV lean beats derived');
    expect(c.lean[d0 + 1], 54);
    expect(c.lean[d0 + 2], closeTo(64 * (1 - 0.155), 1e-9));
    expect(c.leanDerived, {d0 + 2});
  });

  test('e1rmSeries picks one exercise in day order', () {
    ExerciseResult r(String id, int day, double e) => ExerciseResult(
      exerciseId: id,
      day: day,
      e: e,
      eHat: e - 1,
      slope: null,
      rate: 0,
      sessionRate: 0,
      repLoss: 0,
      rho: null,
      carryExponent: null,
      events: const [],
      nextLoads: const [],
      nextTargets: const [],
      inBridge: false,
    );
    final s = e1rmSeries([
      [r('press', d0 + 7, 60), r('squat', d0 + 7, 100)],
      [r('press', d0, 58)],
    ], 'press');
    expect(s.map((x) => x.day), [d0, d0 + 7]);
    expect(s.last.eHat, 59);
  });

  test('rangeStart', () {
    expect(rangeStart(ChartRange.weeks4, d0), d0 - 27);
    expect(rangeStart(ChartRange.months3, d0), d0 - 90);
    expect(rangeStart(ChartRange.all, d0), isNull);
  });
}
