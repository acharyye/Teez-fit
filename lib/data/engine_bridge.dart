import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:engine/engine.dart';

import 'database.dart';
import 'periodic_repository.dart' show carryCalibrations;
import 'weights.dart';
import 'settings.dart';

/// Engine day of a timestamp: its local calendar date.
Day localDay(DateTime t) {
  final l = t.toLocal();
  return dayOf(DateTime(l.year, l.month, l.day));
}

ExerciseDef exerciseDef(Exercise e) => ExerciseDef(
  id: e.id,
  name: e.name,
  day: TrainingDay.values.byName(e.day),
  workingSets: e.workingSets,
  cls: ExerciseClass.values.byName(e.cls),
  increment: e.incrementKg,
  muscleGroup: e.muscleGroup,
  primary: e.isPrimary,
  iso: e.iso,
  warmupSets: e.warmupSets,
  dropSets: e.dropSets,
  startLoad: e.startLoad,
  startReps: e.startReps == null
      ? null
      : (jsonDecode(e.startReps!) as List).cast<int>(),
);

/// The engine after replaying every finished session, with the results of
/// each session.
class Replay {
  Replay(this.engine, this.results, this.defs);

  final Engine engine;
  final Map<String, SessionResult> results; // by session id
  final Map<String, ExerciseDef> defs;
}

/// Builds the engine from raw data (spec 02: derived values are recomputed
/// from raw data and never overwrite it).
Future<Replay> replay(AppDatabase db, Settings settings) async {
  final rows = await (db.select(
    db.exercises,
  )..orderBy([(e) => OrderingTerm.asc(e.position)])).get();
  final defs = {for (final e in rows) e.id: exerciseDef(e)};
  final engine = Engine(
    program: defs.values.toList(),
    config: settings.engineConfig,
  );

  // One weight per day (scale first, then manual; see dailyWeights).
  final weights = dailyWeights(await db.select(db.bodyWeights).get());
  for (final w in weights.values) {
    engine.addBodyweight(
      BodyweightEntry(day: dayOf(DateTime.parse(w.date)), kg: w.kg),
    );
  }

  // The carry calibration test sets the exponent b (spec 01 §10.3).
  for (final c in await carryCalibrations(db)) {
    engine.addCarryCalibration(c);
  }

  final sessions =
      await (db.select(db.sessions)
            ..where((s) => s.endedAt.isNotNull())
            ..orderBy([(s) => OrderingTerm.asc(s.startedAt)]))
          .get();
  final sets =
      await (db.select(db.setLogs)
            ..where((s) => s.setType.isIn(const ['working', 'amrap']))
            ..orderBy([
              (s) => OrderingTerm.asc(s.setIndex),
              (s) => OrderingTerm.asc(s.completedAt),
            ]))
          .get();
  final bySession = <String, List<SetLog>>{};
  for (final s in sets) {
    (bySession[s.sessionId] ??= []).add(s);
  }

  final results = <String, SessionResult>{};
  for (final s in sessions) {
    final byExercise = <String, List<SetLog>>{};
    for (final x in bySession[s.id] ?? const <SetLog>[]) {
      (byExercise[x.exerciseId] ??= []).add(x);
    }
    final logs = <ExerciseLog>[
      for (final e in byExercise.entries)
        if (defs[e.key]!.cls == ExerciseClass.timed)
          ExerciseLog(
            exerciseId: e.key,
            timedSets: [
              for (final x in e.value)
                if (x.durationS != null)
                  TimedSet(load: x.loadKg, seconds: x.durationS!),
            ],
          )
        else
          ExerciseLog(
            exerciseId: e.key,
            sets: [
              for (final x in e.value)
                if (x.reps != null && x.rir != null)
                  WorkingSet(
                    load: x.loadKg,
                    reps: x.reps!,
                    // An AMRAP set goes to failure (spec 01 §2.1); its stored
                    // RIR is the prediction made before the set (spec 02 §6,
                    // analysis A2), not the RIR at its end (decision #34).
                    rir: x.setType == 'amrap' ? 0 : x.rir!,
                    side: Side.values.byName(x.side),
                  ),
            ],
          ),
    ];
    results[s.id] = engine.logSession(
      SessionLog(
        day: localDay(s.startedAt),
        exercises: logs,
        isDeload: s.isDeload,
        algorithmVersion: s.algorithmVersion,
        mode: Mode.values.byName(s.mode),
        trigger: IncreaseTrigger.values.byName(s.trigger),
      ),
    );
  }
  return Replay(engine, results, defs);
}

/// Replaces the stored algorithm outputs (spec 02 §5.4) with a fresh replay.
Future<Replay> recomputeOutputs(AppDatabase db, Settings settings) async {
  final r = await replay(db, settings);
  final sessions = {
    for (final s in await db.select(db.sessions).get()) s.id: s,
  };
  await db.transaction(() async {
    await db.delete(db.algoOutputs).go();
    await db.batch((b) {
      for (final entry in r.results.entries) {
        final s = sessions[entry.key]!;
        final res = entry.value;
        for (final x in res.exercises) {
          b.insert(
            db.algoOutputs,
            AlgoOutputsCompanion.insert(
              sessionId: s.id,
              exerciseId: x.exerciseId,
              e: x.e,
              eHat: x.eHat,
              slope: Value(x.slope),
              rate: x.rate,
              sessionRate: x.sessionRate,
              repLoss: x.repLoss,
              rho: Value(x.rho),
              carryExponent: Value(x.carryExponent),
              events: jsonEncode([for (final ev in x.events) ev.toString()]),
              nextLoads: jsonEncode(x.nextLoads),
              nextTargets: jsonEncode(x.nextTargets),
              inBridge: x.inBridge,
              sessionRho: Value(res.rho),
              deloadWeekDecided: Value(
                res.deloadWeekDecided == null
                    ? null
                    : isoDate(dateOf(res.deloadWeekDecided!)),
              ),
              phase: s.phase,
            ),
          );
        }
      }
    });
  });
  return r;
}
