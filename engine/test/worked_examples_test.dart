// Acceptance tests: every worked example in spec 01 §12 must reproduce
// exactly (spec 01 §15, spec 04 §7).
import 'package:engine/engine.dart';
import 'package:test/test.dart';

ExerciseDef ex(String id) => programV1.firstWhere((e) => e.id == id);

Engine engineFor(Mode mode) => Engine(
  program: programV1,
  config: EngineConfig(mode: mode),
);

List<WorkingSet> sets(double load, List<int> reps, int rir1, {int rest = 2}) =>
    [
      for (var j = 0; j < reps.length; j++)
        WorkingSet(load: load, reps: reps[j], rir: j == 0 ? rir1 : rest),
    ];

const day0 = 20787; // Monday 30 Nov 2026

void main() {
  group('Example 1: load increase, standing barbell press', () {
    for (final (mode, targets) in [
      (Mode.normal, [7, 6, 5]),
      (Mode.hardcore, [8, 7, 6]),
    ]) {
      test(mode.name, () {
        final e = engineFor(mode);
        final r = e.logSession(
          SessionLog(
            day: day0,
            exercises: [
              ExerciseLog(
                exerciseId: 'standing_barbell_press',
                sets: sets(50, [10, 10, 10], 1),
              ),
            ],
          ),
        );
        expect(r.exercises.single.e, closeTo(68.33, 0.005));
        final p = e.prescribe('standing_barbell_press', day0 + 7);
        expect(p.loads, [52, 52, 52]);
        expect(p.targets, targets); // headline: 52 kg × 7 (N) / × 8 (H)
        expect(p.reason.text, '+2 kg: 30 reps last time (≥ 30)');
      });
    }
    test('predicted reps', () {
      const eHat = 50 * (1 + 11 / 30);
      expect(predictedReps(eHat, 52, 2), closeTo(7.42, 0.005));
      expect(predictedReps(eHat, 52, 1), closeTo(8.42, 0.005));
      expect(predictedReps(eHat, 54, 1), closeTo(6.96, 0.005));
    });
  });

  group('Example 2: rep progression, standing barbell press', () {
    final e = effortE1rm(52, 9, 2);
    final eHat = ewma(50 * (1 + 11 / 30), e, 0.4);
    test('E and Ê', () {
      expect(e, closeTo(71.07, 0.005));
      expect(eHat, closeTo(69.43, 0.005));
    });
    test('Normal: 9 / 8 / 7', () {
      expect(eHat * 1.006, closeTo(69.84, 0.005));
      expect(
        repProgressionTargets(
          eHat: eHat,
          gs: 0.006,
          m: 1.0,
          totalLoad: 52,
          rStar: 2,
          repLoss: 1,
          lastReps: [9, 8, 7],
          delta: -1,
          n: 3,
        ),
        [9, 8, 7],
      );
    });
    test('Hardcore: 10 / 9 / 8', () {
      expect(eHat * 1.009, closeTo(70.05, 0.005));
      expect(
        repProgressionTargets(
          eHat: eHat,
          gs: 0.006,
          m: 1.5,
          totalLoad: 52,
          rStar: 1,
          repLoss: 1,
          lastReps: [9, 8, 7],
          delta: 1,
          n: 3,
        ),
        [10, 9, 8],
      );
    });
  });

  group('Example 3: bridge, dumbbell lateral raise', () {
    for (final mode in Mode.values) {
      test(mode.name, () {
        final e = engineFor(mode);
        final r = e.logSession(
          SessionLog(
            day: day0,
            exercises: [
              ExerciseLog(
                exerciseId: 'dumbbell_lateral_raise',
                sets: sets(10, [10, 10, 10, 10], 1),
              ),
            ],
          ),
        );
        expect(r.exercises.single.e, closeTo(13.67, 0.005));
        final p = e.prescribe('dumbbell_lateral_raise', day0 + 7);
        expect(p.loads, [12, 10, 10, 10]);
        expect(p.targets, [6, 10, 10, 10]);
        expect(p.newLoadSets, 1);
      });
    }
    test('predicted reps at 12 kg', () {
      const eHat = 10 * (1 + 11 / 30);
      expect(predictedReps(eHat, 12, 1), closeTo(3.17, 0.005));
      expect(predictedReps(eHat, 12, 0), closeTo(4.17, 0.005));
    });
  });

  test('Example 4: chin-up, added 12 kg × 8 (Normal)', () {
    final e = engineFor(Mode.normal);
    for (final (d, kg) in [
      (-3, 77.8), (-2, 78.0), (-1, 78.2), // week before the session: 78.0
      (5, 77.9), (6, 78.1), (7, 78.0), // week before the next one: 78.0
    ]) {
      e.addBodyweight(BodyweightEntry(day: day0 + d, kg: kg));
    }
    final r = e.logSession(
      SessionLog(
        day: day0,
        exercises: [
          ExerciseLog(exerciseId: 'chin_up', sets: sets(8, [10, 10, 10], 2)),
        ],
      ),
    );
    expect(r.exercises.single.e, closeTo(120.4, 0.005));
    const eHat = 86 * (1 + 12 / 30);
    expect(predictedReps(eHat, 88, 2), closeTo(9.0, 0.06));
    expect(predictedReps(eHat, 90, 2), closeTo(8.13, 0.005));
    expect(predictedReps(eHat, 92, 2), closeTo(7.26, 0.005));
    final p = e.prescribe('chin_up', day0 + 7);
    expect(p.loads, [12, 12, 12]); // k* = 2
    expect(p.targets!.first, 8);
    expect(p.bodyweightUsed, closeTo(78, 1e-9));
  });

  group('Example 5: dumbbell carry (b = 2)', () {
    test('trigger met: 26 kg, 50 s; below trigger: 55 s', () {
      final e = engineFor(Mode.normal);
      e.logSession(
        SessionLog(
          day: day0,
          exercises: [
            ExerciseLog(
              exerciseId: 'dumbbell_carry',
              timedSets: [
                for (var j = 0; j < 3; j++)
                  const TimedSet(load: 24, seconds: 60),
              ],
            ),
          ],
        ),
      );
      final p1 = e.prescribe('dumbbell_carry', day0 + 7);
      expect(p1.loads, [26, 26, 26]);
      expect(p1.targets, [50, 50, 50]);
      e.logSession(
        SessionLog(
          day: day0 + 7,
          exercises: [
            const ExerciseLog(
              exerciseId: 'dumbbell_carry',
              timedSets: [
                TimedSet(load: 26, seconds: 50),
                TimedSet(load: 26, seconds: 46),
                TimedSet(load: 26, seconds: 42),
              ],
            ),
          ],
        ),
      );
      final p2 = e.prescribe('dumbbell_carry', day0 + 14);
      expect(p2.loads, [26, 26, 26]);
      expect(p2.targets, [55, 55, 55]); // g_s = prior 0.005
    });
    test('formulas', () {
      expect(60 * (24 / 26) * (24 / 26), closeTo(51.1, 0.05));
      expect(
        carryTimeAfterIncrease(seconds: 60, load: 24, newLoad: 26, b: 2),
        50,
      );
      expect(carryTimeTarget(lastSeconds: 50, b: 2, m: 1, gs: 0.005), 55);
    });
  });

  test('Example 6: pooling', () {
    expect(shrink(4, 0.012, 6, 0.005), closeTo(0.0078, 1e-12));
    expect(shrink(4, 0.012, 3, 0.005), closeTo(0.0090, 1e-12));
  });
}
