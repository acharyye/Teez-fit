// Property tests (spec 04 §7, test 2) on random, messy histories: random reps
// and RIR, loads that differ from the prescription, skipped weeks, deloads.
import 'dart:math' as math;

import 'package:engine/engine.dart';
import 'package:test/test.dart';

const start = 20787; // Monday 30 Nov 2026

void main() {
  for (var seed = 0; seed < 12; seed++) {
    final mode = seed.isEven ? Mode.normal : Mode.hardcore;
    test('random history $seed (${mode.name})', () {
      final rnd = math.Random(seed);
      final engine = Engine(
        program: defaultProgram,
        config: EngineConfig(mode: mode),
      );
      for (var d = -7; d < 420; d++) {
        if (rnd.nextDouble() < 0.85) {
          engine.addBodyweight(
            BodyweightEntry(
              day: start + d,
              kg: 63 + d / 365 + rnd.nextDouble() - 0.5,
            ),
          );
        }
      }
      for (var week = 0; week < 55; week++) {
        if (rnd.nextDouble() < 0.04) continue; // a week off
        if (rnd.nextDouble() < 0.03) engine.addManualDeload(start + 7 * week);
        for (final td in TrainingDay.values) {
          if (rnd.nextDouble() < 0.1) continue; // missed session
          final day = start + 7 * week + td.index;
          final deload = engine.isDeloadWeek(day);
          final logs = <ExerciseLog>[];
          for (final def in defaultProgram.where((e) => e.day == td)) {
            if (rnd.nextDouble() < 0.05) continue; // skipped exercise
            final p = engine.prescribe(def.id, day);
            expect(p.isDeload, p.isCalibration ? false : deload);
            _checkPrescription(def, p);
            logs.add(_perform(def, p, rnd));
          }
          final before = {
            for (final def in defaultProgram) def.id: engine.estimates(def.id),
          };
          final r = engine.logSession(
            SessionLog(day: day, isDeload: deload, exercises: logs),
          );
          if (deload) {
            // Deload sessions never change Ê, the slopes or d.
            expect(r.rho, isNull);
            for (final def in defaultProgram) {
              final a = before[def.id], b = engine.estimates(def.id);
              if (a == null) continue;
              expect(b!.eHat, a.eHat, reason: def.id);
              expect(b.slope, a.slope, reason: def.id);
              expect(b.repLoss, a.repLoss, reason: def.id);
            }
          }
          for (final x in r.exercises) {
            final def = defaultProgram.firstWhere((e) => e.id == x.exerciseId);
            _checkLoads(def, x.nextLoads);
            expect(
              x.eHat.isFinite && x.eHat > 0 || def.cls == ExerciseClass.timed,
              isTrue,
            );
          }
        }
      }
    });
  }

  test('config JSON round trip', () {
    const c = EngineConfig(
      mode: Mode.hardcore,
      trigger: IncreaseTrigger.everySet,
    );
    final back = EngineConfig.fromJson(c.toJson());
    expect(back.toJson(), c.toJson());
    expect(back.rStar(iso: false), 1);
    expect(back.deloadThreshold, -0.03);
    final t = c.copyWith(trigger: IncreaseTrigger.totalReps);
    expect((t.trigger, t.mode), (IncreaseTrigger.totalReps, Mode.hardcore));
  });

  test('bodyweight average: 7 days with ≥ 3 entries, else last entry', () {
    final e = Engine(program: defaultProgram, config: const EngineConfig());
    expect(e.bodyweightAverage(start), isNull);
    e
      ..addBodyweight(const BodyweightEntry(day: start - 10, kg: 70))
      ..addBodyweight(const BodyweightEntry(day: start - 2, kg: 71))
      ..addBodyweight(const BodyweightEntry(day: start - 1, kg: 72));
    expect(e.bodyweightAverage(start), 72); // 2 entries in window → last entry
    e.addBodyweight(const BodyweightEntry(day: start, kg: 73));
    expect(e.bodyweightAverage(start), 72); // (71 + 72 + 73) / 3
    e.addBodyweight(
      const BodyweightEntry(day: start, kg: 76),
    ); // same-day replace
    expect(e.bodyweightAverage(start), closeTo(73, 1e-12));
  });

  test('sessions must be in date order', () {
    final e = Engine(program: defaultProgram, config: const EngineConfig());
    e.logSession(const SessionLog(day: start + 1, exercises: []));
    expect(
      () => e.logSession(const SessionLog(day: start, exercises: [])),
      throwsArgumentError,
    );
  });
}

void _checkLoads(ExerciseDef def, List<double> loads) {
  if (def.cls == ExerciseClass.bodyweight) return; // may go negative (assist)
  for (final w in loads) {
    expect(
      w,
      greaterThanOrEqualTo(def.increment - 1e-9),
      reason: '${def.id} load $w below one increment',
    );
  }
}

void _checkPrescription(ExerciseDef def, Prescription p) {
  if (p.isCalibration) return;
  _checkLoads(def, p.loads);
  if (p.isDeload) {
    expect(p.targets, isNull);
    expect(p.sets, (2 * def.workingSets / 3).ceil());
    return;
  }
  expect(p.sets, def.workingSets);
  for (final t in p.targets!) {
    if (def.cls == ExerciseClass.timed) {
      // Carry targets stay within [T_min, T_max] (decision #21).
      expect(t, inInclusiveRange(30, 60));
      expect(t % 5, 0);
    } else {
      expect(t, inInclusiveRange(1, 10));
    }
  }
}

ExerciseLog _perform(ExerciseDef def, Prescription p, math.Random rnd) {
  final loads = p.loads.isEmpty
      ? List.filled(def.workingSets, def.startLoad ?? 10)
      : [...p.loads];
  if (!p.isDeload && rnd.nextDouble() < 0.05) {
    // The lifter used another load than prescribed.
    final j = rnd.nextInt(loads.length);
    loads[j] = math.max(
      def.increment,
      loads[j] + (rnd.nextBool() ? 1 : -1) * def.increment,
    );
  }
  if (def.cls == ExerciseClass.timed) {
    return ExerciseLog(
      exerciseId: def.id,
      timedSets: [
        for (final w in loads) TimedSet(load: w, seconds: 20 + rnd.nextInt(45)),
      ],
    );
  }
  List<WorkingSet> side(Side s) => [
    for (var j = 0; j < loads.length; j++)
      WorkingSet(
        load: loads[j],
        reps: math.max(1, (p.targets?[j] ?? 8) + rnd.nextInt(7) - 4),
        rir: rnd.nextInt(5),
        side: s,
      ),
  ];
  return ExerciseLog(
    exerciseId: def.id,
    sets: def.cls == ExerciseClass.unilateral
        ? [...side(Side.left), ...side(Side.right)]
        : side(Side.both),
  );
}
