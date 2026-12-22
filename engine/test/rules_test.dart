// Focused tests for rules that the worked examples and the sim.py cross-check
// do not pin down on their own.
import 'dart:math' as math;

import 'package:engine/engine.dart';
import 'package:test/test.dart';

const day0 = 20787; // Monday 30 Nov 2026

List<WorkingSet> sets(
  double load,
  List<int> reps, {
  int rir = 2,
  Side side = Side.both,
}) => [
  for (final r in reps) WorkingSet(load: load, reps: r, rir: rir, side: side),
];

Engine engine([EngineConfig config = const EngineConfig()]) =>
    Engine(program: defaultProgram, config: config);

void main() {
  group('Increase trigger (§7.1, §10.1)', () {
    test('total reps: 12/10/8 increases; every-set option does not', () {
      for (final (trigger, load) in [
        (IncreaseTrigger.totalReps, 52.0),
        (IncreaseTrigger.everySet, 50.0),
      ]) {
        final e = engine(EngineConfig(trigger: trigger));
        e.logSession(
          SessionLog(
            day: day0,
            exercises: [
              ExerciseLog(
                exerciseId: 'standing_barbell_press',
                sets: sets(50, [12, 10, 8], rir: 1),
              ),
            ],
          ),
        );
        expect(
          e.prescribe('standing_barbell_press', day0 + 7).loads.first,
          load,
          reason: trigger.name,
        );
      }
    });

    test('unilateral: 10n on each side, not on the weaker side per set', () {
      // L 12/10/8 and R 10/10/10: both sides total 30, so the load goes up.
      // (sim.py's per-set minimum, 10/10/8 = 28, would not trigger.)
      final e = engine();
      e.logSession(
        SessionLog(
          day: day0,
          exercises: [
            ExerciseLog(
              exerciseId: 'single_arm_cable_pushdown',
              sets: [
                ...sets(15, [12, 10, 8], rir: 1, side: Side.left),
                ...sets(15, [10, 10, 10], rir: 1, side: Side.right),
              ],
            ),
          ],
        ),
      );
      expect(
        e.prescribe('single_arm_cable_pushdown', day0 + 7).loads.first,
        greaterThan(15),
      );

      // R totals 29: no increase.
      final f = engine();
      f.logSession(
        SessionLog(
          day: day0,
          exercises: [
            ExerciseLog(
              exerciseId: 'single_arm_cable_pushdown',
              sets: [
                ...sets(15, [12, 12, 12], rir: 1, side: Side.left),
                ...sets(15, [10, 10, 9], rir: 1, side: Side.right),
              ],
            ),
          ],
        ),
      );
      expect(
        f.prescribe('single_arm_cable_pushdown', day0 + 7).loads.first,
        15,
      );
    });

    test('unilateral E uses the weaker side', () {
      final e = engine();
      final r = e.logSession(
        SessionLog(
          day: day0,
          exercises: [
            ExerciseLog(
              exerciseId: 'weighted_lunge',
              sets: [
                ...sets(14, [9, 8, 8], side: Side.left),
                ...sets(14, [7, 7, 6], side: Side.right),
              ],
            ),
          ],
        ),
      );
      expect(r.exercises.single.e, effortE1rm(14, 7, 2));
    });
  });

  group('Readiness, deloads, misses and breaks', () {
    // Calibrate the press at 50 kg × 9/8/8, then perform far below the trend.
    Engine struggling() {
      final e = engine();
      e.logSession(
        SessionLog(
          day: day0,
          exercises: [
            ExerciseLog(
              exerciseId: 'standing_barbell_press',
              sets: sets(50, [9, 8, 8]),
            ),
          ],
        ),
      );
      return e;
    }

    test('5 weak sessions decide a deload for the following week', () {
      final e = struggling();
      final reasons = <String>[];
      SessionResult? last;
      for (var wk = 1; wk <= 5; wk++) {
        final p = e.prescribe('standing_barbell_press', day0 + 7 * wk);
        reasons.add(p.reason.text);
        last = e.logSession(
          SessionLog(
            day: day0 + 7 * wk,
            exercises: [
              ExerciseLog(
                exerciseId: 'standing_barbell_press',
                sets: sets(p.loads.first, [4, 4, 3], rir: 0),
              ),
            ],
          ),
        );
        expect(last.rho, lessThan(-0.05));
      }
      // Miss rule (§7.4): set 1 below 6 twice → −Δ, with its reason shown.
      expect(
        reasons,
        contains('−2 kg: set 1 fell below 6 reps two sessions in a row'),
      );
      expect(e.readinessWindow, hasLength(5));
      expect(e.globalDeloadDue, isTrue);
      final deloadWeek = day0 + 7 * 6;
      expect(last!.deloadWeekDecided, deloadWeek);
      expect(e.decidedDeloadWeeks, [deloadWeek]);
      expect(e.isDeloadWeek(deloadWeek + 2), isTrue);

      // Deload week (§9.2): −10% load, ⌈2n/3⌉ sets, RIR ≥ 3.
      final normal = e.prescribe(
        'standing_barbell_press',
        deloadWeek,
        deload: false,
      );
      final p = e.prescribe('standing_barbell_press', deloadWeek);
      expect(p.isDeload, isTrue);
      expect(p.sets, 2);
      expect(p.rStar, 3);
      expect(p.loads.first, floorTo(0.9 * normal.loads.first, 2));
      expect(
        p.reason.text,
        'Deload week: −10% load, 2 sets, stop at RIR 3 or more',
      );

      // The deload session clears the readiness window.
      e.logSession(
        SessionLog(
          day: deloadWeek,
          isDeload: true,
          exercises: [
            ExerciseLog(
              exerciseId: 'standing_barbell_press',
              sets: sets(p.loads.first, [6, 6], rir: 4),
            ),
          ],
        ),
      );
      expect(e.readinessWindow, isEmpty);
      expect(e.globalDeloadDue, isFalse);
    });

    test('a workout that slipped while training went on is no break '
        '(v1.2.2)', () {
      final e = struggling();
      // Other workouts on days 5 and 12; the press is due again on day 19.
      for (final d in [5, 12]) {
        e.logSession(
          SessionLog(
            day: day0 + d,
            exercises: [
              ExerciseLog(
                exerciseId: 'barbell_squat',
                sets: sets(60, [8, 8, 8]),
              ),
            ],
          ),
        );
      }
      expect(e.prescribe('standing_barbell_press', day0 + 19).loads.first, 50);
      // More than 28 days without this exercise is a break even so.
      for (final d in [19, 26]) {
        e.logSession(
          SessionLog(
            day: day0 + d,
            exercises: [
              ExerciseLog(
                exerciseId: 'barbell_squat',
                sets: sets(60, [8, 8, 8]),
              ),
            ],
          ),
        );
      }
      expect(e.prescribe('standing_barbell_press', day0 + 28).loads.first, 50);
      final p = e.prescribe('standing_barbell_press', day0 + 29);
      expect(p.loads.first, 44);
      expect(p.reason.text, '−10%: back after 29 days off');
    });

    test('return after more than 14 days: −10% and the reason', () {
      final e = struggling();
      final p = e.prescribe('standing_barbell_press', day0 + 22);
      expect(p.loads, [44, 44, 44]); // ⌊0.9 × 50⌋ to 2 kg
      expect(p.reason.text, '−10%: back after 22 days off');
      // Exactly 14 days is not a break.
      expect(e.prescribe('standing_barbell_press', day0 + 14).loads.first, 50);
    });

    test('bridge reasons', () {
      final e = engine();
      e.logSession(
        SessionLog(
          day: day0,
          exercises: [
            ExerciseLog(
              exerciseId: 'dumbbell_lateral_raise',
              sets: sets(10, [10, 10, 10, 10], rir: 1),
            ),
          ],
        ),
      );
      final p = e.prescribe('dumbbell_lateral_raise', day0 + 7);
      expect(
        p.reason.text,
        '+2 kg on set 1 (bridge): 40 reps last time (≥ 40)',
      );
      e.logSession(
        SessionLog(
          day: day0 + 7,
          exercises: [
            ExerciseLog(
              exerciseId: 'dumbbell_lateral_raise',
              sets: [
                ...sets(12, [7], rir: 1),
                ...sets(10, [10, 10, 10], rir: 1),
              ],
            ),
          ],
        ),
      );
      final q = e.prescribe('dumbbell_lateral_raise', day0 + 14);
      expect(q.loads, [12, 12, 10, 10]);
      expect(q.newLoadSets, 2);
      expect(q.reason.text, 'Bridge: 2 of 4 sets at 12 kg');
    });
  });

  group('Chin-up (class B)', () {
    test('needs a bodyweight', () {
      final e = engine();
      expect(
        () => e.logSession(
          SessionLog(
            day: day0,
            exercises: [
              ExerciseLog(exerciseId: 'chin_up', sets: sets(0, [8, 7, 6])),
            ],
          ),
        ),
        throwsStateError,
      );
    });

    test('a heavier bodyweight counts the same reps as a stronger session', () {
      final light = engine()
        ..addBodyweight(const BodyweightEntry(day: day0, kg: 70));
      final heavy = engine()
        ..addBodyweight(const BodyweightEntry(day: day0, kg: 74));
      double e(Engine x) => x
          .logSession(
            SessionLog(
              day: day0,
              exercises: [
                ExerciseLog(exerciseId: 'chin_up', sets: sets(0, [8, 7, 6])),
              ],
            ),
          )
          .exercises
          .single
          .e;
      expect(e(heavy), greaterThan(e(light)));
    });
  });

  group('Carry (class T)', () {
    test('calibration test sets b (§10.3)', () {
      const cal = CarryCalibration(
        day: day0,
        exerciseId: 'dumbbell_carry',
        w1: 20,
        t1: 90,
        w2: 28,
        t2: 40,
      );
      final b = math.log(90 / 40) / math.log(28 / 20);
      expect(cal.exponent(), closeTo(b, 1e-12));
      final e = engine()..addCarryCalibration(cal);
      e.logSession(
        const SessionLog(
          day: day0 + 1,
          exercises: [
            ExerciseLog(
              exerciseId: 'dumbbell_carry',
              timedSets: [
                TimedSet(load: 24, seconds: 60),
                TimedSet(load: 24, seconds: 60),
                TimedSet(load: 24, seconds: 60),
              ],
            ),
          ],
        ),
      );
      expect(e.estimates('dumbbell_carry')!.b, closeTo(b, 1e-12));
      // t' = 5 ⌊60 (24/26)^b / 5⌋
      expect(
        e.prescribe('dumbbell_carry', day0 + 8).targets!.first,
        carryTimeAfterIncrease(seconds: 60, load: 24, newLoad: 26, b: b),
      );
    });

    test('time target never below 30 s (decision #21)', () {
      final e = engine();
      e.logSession(
        const SessionLog(
          day: day0,
          exercises: [
            ExerciseLog(
              exerciseId: 'dumbbell_carry',
              timedSets: [
                TimedSet(load: 28, seconds: 20),
                TimedSet(load: 28, seconds: 18),
                TimedSet(load: 28, seconds: 15),
              ],
            ),
          ],
        ),
      );
      // §10.3 alone would give 5 ⌈20 × 1.01 / 5⌉ = 25 s.
      expect(e.prescribe('dumbbell_carry', day0 + 7).targets, [30, 30, 30]);
      expect(carryTimeTarget(lastSeconds: 20, b: 2, m: 1, gs: 0.005), 30);
    });

    test('exponent is clipped to [1, 4]', () {
      const steep = CarryCalibration(
        day: day0,
        exerciseId: 'dumbbell_carry',
        w1: 20,
        t1: 120,
        w2: 22,
        t2: 30,
      );
      expect(steep.exponent(), 4);
    });
  });

  group('Configuration per session', () {
    test('a mode switch applies to the very next prescription', () {
      final e = engine(); // Normal
      final press = 'standing_barbell_press';
      e.logSession(
        SessionLog(
          day: day0,
          mode: Mode.normal,
          exercises: [
            ExerciseLog(
              exerciseId: press,
              sets: sets(50, [10, 10, 10], rir: 1),
            ),
          ],
        ),
      );
      expect(e.prescribe(press, day0 + 7).targets, [7, 6, 5]);

      e.config = e.config.copyWith(mode: Mode.hardcore);
      final p = e.prescribe(press, day0 + 7);
      expect(p.targets, [8, 7, 6]); // spec example 1, Hardcore
      expect(p.rStar, 1);

      // The session is logged under Hardcore: the replay re-decides the same
      // way, so the shown prescription and the engine state agree.
      final r = e.logSession(
        SessionLog(
          day: day0 + 7,
          mode: Mode.hardcore,
          exercises: [
            ExerciseLog(exerciseId: press, sets: sets(52, [8, 7, 6], rir: 1)),
          ],
        ),
      );
      expect(
        r.exercises.single.events.map((x) => x.kind),
        isNot(contains(EventKind.loadOverride)),
      );
      final hard = e.prescribe(press, day0 + 14);
      e.config = e.config.copyWith(mode: Mode.normal);
      final normal = e.prescribe(press, day0 + 14);
      expect(hard.rStar, 1);
      expect(normal.rStar, 2);
      expect(normal.targets, isNot(hard.targets));
    });

    test('an archived version config is used for its sessions', () {
      const v13 = EngineConfig(version: '1.3', repTargetMax: 9);
      final e = Engine(
        program: defaultProgram,
        config: const EngineConfig(),
        configsByVersion: const {'1.3': v13},
      );
      e.logSession(
        SessionLog(
          day: day0,
          algorithmVersion: '1.3',
          exercises: [
            ExerciseLog(
              exerciseId: 'standing_barbell_press',
              sets: sets(50, [9, 9, 9], rir: 1),
            ),
          ],
        ),
      );
      // 27 ≥ 9 × 3 under v1.3, so the load went up.
      expect(e.prescribe('standing_barbell_press', day0 + 7).loads.first, 52);
    });
  });

  test('a rep exercise logged without rep sets is rejected', () {
    final e = engine();
    expect(
      () => e.logSession(
        const SessionLog(
          day: day0,
          exercises: [
            ExerciseLog(
              exerciseId: 'barbell_squat',
              timedSets: [TimedSet(load: 70, seconds: 30)],
            ),
          ],
        ),
      ),
      throwsArgumentError,
    );
    expect(() => e.prescribe('nope', day0), throwsArgumentError);
  });

  test('carry calibration also applies to later sessions', () {
    const cal = CarryCalibration(
      day: day0 + 3,
      exerciseId: 'dumbbell_carry',
      w1: 20,
      t1: 90,
      w2: 28,
      t2: 40,
    );
    final e = engine()..addCarryCalibration(cal);
    for (final d in [day0, day0 + 7]) {
      e.logSession(
        SessionLog(
          day: d,
          exercises: [
            ExerciseLog(
              exerciseId: 'dumbbell_carry',
              timedSets: [
                for (final t in [45, 41, 38]) TimedSet(load: 24, seconds: t),
              ],
            ),
          ],
        ),
      );
      expect(
        e.estimates('dumbbell_carry')!.b,
        d < cal.day ? 2 : cal.exponent(),
      );
    }
  });

  test('a first session with fewer sets still prescribes all sets', () {
    final e = engine();
    final r = e.logSession(
      SessionLog(
        day: day0,
        exercises: [
          ExerciseLog(exerciseId: 'barbell_squat', sets: sets(70, [9, 8])),
        ],
      ),
    );
    expect(r.exercises.single.nextLoads, [70, 70, 70]);
    expect(r.exercises.single.events.toString(), '[]');
    expect(
      const EngineEvent(EventKind.increase, steps: 2).toString(),
      'increase(2)',
    );
    expect(dateOf(day0), DateTime.utc(2026, 11, 30));
  });

  test('reason texts', () {
    expect(
      const BridgeStepReason(
        setsAtNew: 1,
        sets: 4,
        newLoad: 14,
        back: true,
      ).text,
      'Bridge step back: a set at 14 kg fell below 6 twice; 1 of 4 sets at 14 kg',
    );
    expect(
      const ProgressionReason(rStar: 2, bridgeCancelled: true).text,
      'Bridge cancelled. Same load: hit the targets, then continue to RIR 2',
    );
    expect(
      const ProgressionReason(rStar: 1, bridgeDone: 12.5).text,
      'Bridge complete, all sets at 12.5 kg. Same load: hit the targets, then continue to RIR 1',
    );
    expect(
      const IncreaseReason(
        deltaKg: 2.5,
        totalReps: 30,
        threshold: 30,
        everySet: true,
      ).text,
      '+2.5 kg: every set reached 10 last time',
    );
    expect(
      const MissDropReason(2, timed: true).text,
      '−2 kg: a set fell below 30 s two sessions in a row',
    );
    expect(
      const LocalResetReason().text,
      '−10% reset: strength trend fell for 8 weeks',
    );
    expect(
      const CarryIncreaseReason(2, 60).text,
      '+2 kg: all sets reached 60 s',
    );
    expect(
      const CarryProgressionReason(55).text,
      'Same load: carry 55 s per set',
    );
    expect(
      const CalibrationReason(2, timed: true).text,
      'First session: pick a load, carry each set as long as you can (max 60 s)',
    );
  });

  test('first-session prescription suggests the start load', () {
    final p = engine().prescribe('barbell_squat', day0);
    expect(p.isCalibration, isTrue);
    expect(p.loads, [70, 70, 70]);
    expect(p.targets, isNull);
    expect(p.reason.text, 'First session: pick a load, stop each set at RIR 2');
  });
}
