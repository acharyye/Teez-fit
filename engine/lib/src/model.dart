/// Input data model of the engine: the program and the logged history.
///
/// Dates are whole local days ([Day] = days since 1970-01-01). Use [dayOf] to
/// convert a calendar date.
library;

import 'dart:math' as math;

/// Exercise classes (spec 01 §3): standard reps, unilateral, bodyweight-loaded,
/// timed.
enum ExerciseClass { reps, unilateral, bodyweight, timed }

/// The workouts. Program v2 (22 Dec 2026, decision #52) replaced Arms &
/// Shoulders and Chest & Back with Upper and Lower; the two retired values
/// stay so that earlier sessions and exercises still parse.
enum TrainingDay {
  push,
  pull,
  legs,
  armsShoulders,
  chestBack,
  upper,
  lower;

  /// A workout of program v1 that is no longer planned.
  bool get retired => this == armsShoulders || this == chestBack;
}

enum Side { both, left, right }

enum Mode { normal, hardcore }

enum IncreaseTrigger { totalReps, everySet }

/// A whole local date, counted in days since 1970-01-01.
typedef Day = int;

Day dayOf(DateTime date) =>
    DateTime.utc(date.year, date.month, date.day).millisecondsSinceEpoch ~/
    Duration.millisecondsPerDay;

DateTime dateOf(Day day) => DateTime.utc(1970).add(Duration(days: day));

/// Monday of the ISO week containing [day]. 1970-01-01 was a Thursday.
Day weekStartOf(Day day) => day - ((day + 3) % 7);

class ExerciseDef {
  const ExerciseDef({
    required this.id,
    required this.name,
    required this.day,
    required this.workingSets,
    required this.cls,
    required this.increment,
    required this.muscleGroup,
    this.primary = false,
    this.iso = false,
    this.warmupSets = 0,
    this.dropSets = 0,
    this.startLoad,
    this.startReps,
  });

  final String id;
  final String name;
  final TrainingDay day;

  /// Number of working sets n.
  final int workingSets;
  final ExerciseClass cls;

  /// Smallest load increment Δ in kg (per dumbbell / per hand where relevant).
  final double increment;
  final String muscleGroup;
  final bool primary;
  final bool iso;
  final int warmupSets;
  final int dropSets;

  /// Suggested load for the first (calibration) session. For class B this is
  /// the added load.
  final double? startLoad;

  /// Reps (or seconds, class T) from the last known session, if any.
  final List<int>? startReps;
}

/// One working set (class R, U, B). For class B, [load] is the added load and
/// may be negative (assistance).
class WorkingSet {
  const WorkingSet({
    required this.load,
    required this.reps,
    required this.rir,
    this.side = Side.both,
  });

  final double load;
  final int reps;

  /// Reps in reserve; "5+" is logged as 5.
  final int rir;
  final Side side;
}

/// One timed set (class T). [load] is per hand.
class TimedSet {
  const TimedSet({required this.load, required this.seconds});

  final double load;
  final int seconds;
}

/// The working sets of one exercise in one session, in performed order.
/// Warm-up and drop sets are not passed to the engine.
class ExerciseLog {
  const ExerciseLog({
    required this.exerciseId,
    this.sets = const [],
    this.timedSets = const [],
  });

  final String exerciseId;
  final List<WorkingSet> sets;
  final List<TimedSet> timedSets;

  bool get isEmpty => sets.isEmpty && timedSets.isEmpty;
}

class SessionLog {
  const SessionLog({
    required this.day,
    required this.exercises,
    this.isDeload = false,
    this.algorithmVersion,
    this.mode,
    this.trigger,
  });

  final Day day;
  final List<ExerciseLog> exercises;
  final bool isDeload;

  /// Snapshots taken at session start. When null, the engine's current
  /// configuration is used.
  final String? algorithmVersion;
  final Mode? mode;
  final IncreaseTrigger? trigger;
}

class BodyweightEntry {
  const BodyweightEntry({required this.day, required this.kg});

  final Day day;
  final double kg;
}

/// One-time carry test (spec 01 §10.3): two loads carried to grip failure.
class CarryCalibration {
  const CarryCalibration({
    required this.day,
    required this.exerciseId,
    required this.w1,
    required this.t1,
    required this.w2,
    required this.t2,
  });

  final Day day;
  final String exerciseId;
  final double w1;
  final double t1;
  final double w2;
  final double t2;

  /// b = ln(t1/t2) / ln(w2/w1), clipped to [lo, hi].
  double exponent({double lo = 1, double hi = 4}) =>
      (math.log(t1 / t2) / math.log(w2 / w1)).clamp(lo, hi).toDouble();
}
