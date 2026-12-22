import 'model.dart';

String _kg(double v) {
  final s = v.toStringAsFixed(v == v.roundToDouble() ? 0 : 1);
  return s == '-0' ? '0' : s;
}

/// Why a prescription looks the way it does ("show the why", spec 04 §2.7).
sealed class Reason {
  const Reason();

  /// One line for the exercise card.
  String get text;
}

/// First session of an exercise: the lifter picks the load (§4).
class CalibrationReason extends Reason {
  const CalibrationReason(this.rStar, {this.timed = false});
  final int rStar;
  final bool timed;
  @override
  String get text => timed
      ? 'First session: pick a load, carry each set as long as you can (max 60 s)'
      : 'First session: pick a load, stop each set at RIR $rStar';
}

class IncreaseReason extends Reason {
  const IncreaseReason({
    required this.deltaKg,
    required this.totalReps,
    required this.threshold,
    required this.everySet,
    this.bridge = false,
  });
  final double deltaKg;
  final int totalReps;
  final int threshold;
  final bool everySet;
  final bool bridge;
  @override
  String get text {
    final why = everySet
        ? 'every set reached 10 last time'
        : '$totalReps reps last time (≥ $threshold)';
    return bridge
        ? '+${_kg(deltaKg)} kg on set 1 (bridge): $why'
        : '+${_kg(deltaKg)} kg: $why';
  }
}

class BridgeStepReason extends Reason {
  const BridgeStepReason({
    required this.setsAtNew,
    required this.sets,
    required this.newLoad,
    required this.back,
  });
  final int setsAtNew;
  final int sets;
  final double newLoad;

  /// True when a set moved back after two misses at the new load.
  final bool back;
  @override
  String get text => back
      ? 'Bridge step back: a set at ${_kg(newLoad)} kg fell below 6 twice; $setsAtNew of $sets sets at ${_kg(newLoad)} kg'
      : 'Bridge: $setsAtNew of $sets sets at ${_kg(newLoad)} kg';
}

class ProgressionReason extends Reason {
  const ProgressionReason({
    required this.rStar,
    this.bridgeDone,
    this.bridgeCancelled = false,
  });
  final int rStar;
  final double? bridgeDone;
  final bool bridgeCancelled;
  @override
  String get text {
    final base = 'Same load: hit the targets, then continue to RIR $rStar';
    if (bridgeDone != null) {
      return 'Bridge complete, all sets at ${_kg(bridgeDone!)} kg. $base';
    }
    if (bridgeCancelled) return 'Bridge cancelled. $base';
    return base;
  }
}

class MissDropReason extends Reason {
  const MissDropReason(this.deltaKg, {this.timed = false});
  final double deltaKg;
  final bool timed;
  @override
  String get text => timed
      ? '−${_kg(deltaKg)} kg: a set fell below 30 s two sessions in a row'
      : '−${_kg(deltaKg)} kg: set 1 fell below 6 reps two sessions in a row';
}

class BreakReturnReason extends Reason {
  const BreakReturnReason(this.daysOff);
  final int daysOff;
  @override
  String get text => '−10%: back after $daysOff days off';
}

class LocalResetReason extends Reason {
  const LocalResetReason();
  @override
  String get text => '−10% reset: strength trend fell for 8 weeks';
}

class DeloadReason extends Reason {
  const DeloadReason({required this.sets, required this.rir});
  final int sets;
  final int rir;
  @override
  String get text =>
      'Deload week: −10% load, $sets sets, stop at RIR $rir or more';
}

class CarryIncreaseReason extends Reason {
  const CarryIncreaseReason(this.deltaKg, this.tMax);
  final double deltaKg;
  final int tMax;
  @override
  String get text => '+${_kg(deltaKg)} kg: all sets reached $tMax s';
}

class CarryProgressionReason extends Reason {
  const CarryProgressionReason(this.target);
  final int target;
  @override
  String get text => 'Same load: carry $target s per set';
}

/// The prescription for one exercise in one session.
class Prescription {
  const Prescription({
    required this.exerciseId,
    required this.cls,
    required this.loads,
    required this.targets,
    required this.rStar,
    required this.repCap,
    required this.reason,
    this.isDeload = false,
    this.isCalibration = false,
    this.newLoadSets = 0,
    this.bodyweightUsed,
  });

  final String exerciseId;
  final ExerciseClass cls;

  /// Load per working set. Class B: added load (negative = assistance).
  final List<double> loads;

  /// Minimum reps (or seconds for class T) per working set; null on deload
  /// and calibration sessions.
  final List<int>? targets;

  /// Stop each set at this RIR (deload: at least this RIR).
  final int rStar;
  final int repCap;
  final Reason reason;
  final bool isDeload;
  final bool isCalibration;

  /// During a bridge: the first [newLoadSets] sets are at the new load.
  final int newLoadSets;

  /// Class B: the 7-day bodyweight average the loads are based on.
  final double? bodyweightUsed;

  int get sets => loads.length;
}
