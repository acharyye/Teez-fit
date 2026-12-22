import 'package:engine/engine.dart';

import '../../data/database.dart';
import '../../shared/widgets.dart';

/// Display names of the training days.
const dayNames = {
  TrainingDay.push: 'Push',
  TrainingDay.pull: 'Pull',
  TrainingDay.legs: 'Legs',
  TrainingDay.armsShoulders: 'Arms & Shoulders',
  TrainingDay.chestBack: 'Chest & Back',
  TrainingDay.upper: 'Upper',
  TrainingDay.lower: 'Lower',
};

/// One row of the logger: a set to log (or already logged).
class PlannedSet {
  const PlannedSet({
    required this.type,
    required this.index,
    required this.side,
    required this.load,
    this.targetReps,
    this.targetTime,
    this.suggestedReps,
    this.isNewLoad = false,
  });

  /// warmup, working, drop, amrap
  final String type;
  final int index;

  /// both, left, right
  final String side;
  final double load;
  final int? targetReps;
  final int? targetTime;

  /// Pre-filled reps when there is no target (calibration).
  final int? suggestedReps;

  /// Bridge: this set is at the new, heavier load.
  final bool isNewLoad;

  bool get isWorking => type == 'working' || type == 'amrap';

  PlannedSet withLoad(double w) => PlannedSet(
    type: type,
    index: index,
    side: side,
    load: w,
    targetReps: targetReps,
    targetTime: targetTime,
    suggestedReps: suggestedReps,
    isNewLoad: isNewLoad,
  );
}

/// The working rows for an exercise's prescription.
List<PlannedSet> workingRows(ExerciseDef def, Prescription p) {
  final n = p.sets > 0 ? p.sets : def.workingSets;
  final sides = def.cls == ExerciseClass.unilateral
      ? ['left', 'right']
      : ['both'];
  final fallback = def.startLoad ?? 0;
  return [
    for (var j = 0; j < n; j++)
      for (final side in sides)
        PlannedSet(
          type: 'working',
          index: j + 1,
          side: side,
          load: j < p.loads.length ? p.loads[j] : fallback,
          targetReps: def.cls == ExerciseClass.timed ? null : (p.targets?[j]),
          targetTime: def.cls == ExerciseClass.timed ? (p.targets?[j]) : null,
          suggestedReps: p.targets == null
              ? (def.startReps != null && j < def.startReps!.length
                    ? def.startReps![j]
                    : (def.cls == ExerciseClass.timed ? 45 : 8))
              : null,
          isNewLoad: j < p.newLoadSets,
        ),
  ];
}

/// "42 kg · targets 9 / 8 / 7" (spec 04 §4.3).
String prescriptionLine(ExerciseDef def, Prescription p) {
  String load(double w) => def.cls == ExerciseClass.bodyweight
      ? (w < 0 ? 'assist ${kg(-w)} kg' : 'BW + ${kg(w)} kg')
      : '${kg(w)} kg';
  if (p.loads.isEmpty) return 'Pick a load';
  final distinct = <double>{...p.loads};
  final loads = distinct.length == 1
      ? load(p.loads.first)
      : [
          for (final w in distinct)
            '${load(w)} ×${p.loads.where((x) => x == w).length}',
        ].join(', ');
  if (p.isDeload) return '$loads · ${p.sets} sets · stop at RIR ${p.rStar}+';
  if (p.targets == null) return loads;
  final unit = def.cls == ExerciseClass.timed ? ' s' : '';
  final t = p.targets!.toSet().length == 1 && def.cls == ExerciseClass.timed
      ? '${p.targets!.first}$unit'
      : 'targets ${p.targets!.join(' / ')}$unit';
  return '$loads · $t';
}

/// Program exercises of a day, with this session's substitutions applied.
List<Exercise> dayExercises(
  List<Exercise> all,
  String plannedDay, {
  List<Substitution> substitutions = const [],
}) {
  final byId = {for (final e in all) e.id: e};
  final subs = {
    for (final s in substitutions) s.plannedExerciseId: s.usedExerciseId,
  };
  return [
    for (final e in all)
      if (e.inProgram && e.day == plannedDay) byId[subs[e.id]] ?? e,
  ];
}

/// One card of a session: the exercise done and the program slot it fills.
typedef Slot = ({Exercise exercise, String plannedId});

/// The cards of a session in display order.
///
/// A substitution before any set replaces the program exercise. One made
/// after sets were logged (the machine broke mid-exercise) keeps the
/// original card with its sets and puts the substitute right after it.
///
/// [order] is the card order chosen in the logger ("Do this next", "Move
/// to the end"): its exercises come first in that order; cards it doesn't
/// know yet (a new substitute) follow their program slot.
List<Slot> sessionSlots(
  List<Exercise> all,
  String plannedDay, {
  List<Substitution> substitutions = const [],
  Set<String> logged = const {},
  List<String> order = const [],
}) {
  final byId = {for (final e in all) e.id: e};
  final subs = {
    for (final s in substitutions) s.plannedExerciseId: s.usedExerciseId,
  };
  final natural = <Slot>[];
  for (final e in all) {
    if (!e.inProgram || e.day != plannedDay) continue;
    final used = byId[subs[e.id]];
    if (used == null) {
      natural.add((exercise: e, plannedId: e.id));
    } else {
      if (logged.contains(e.id)) natural.add((exercise: e, plannedId: e.id));
      natural.add((exercise: used, plannedId: e.id));
    }
  }
  if (order.isEmpty) return natural;
  final out = <Slot>[
    for (final id in order) ...natural.where((s) => s.exercise.id == id),
  ];
  for (final s in natural) {
    if (out.any((o) => o.exercise.id == s.exercise.id)) continue;
    // After the last card of the same program slot, else at the end.
    final at = out.lastIndexWhere((o) => o.plannedId == s.plannedId);
    out.insert(at < 0 ? out.length : at + 1, s);
  }
  return out;
}

/// [ids] with [id] moved before the first id in [open] other than itself
/// ("Do this next"), or to the end when [toEnd].
List<String> moveCard(
  List<String> ids,
  String id, {
  required Set<String> open,
  bool toEnd = false,
}) {
  final rest = [...ids]..remove(id);
  if (toEnd) return [...rest, id];
  final at = rest.indexWhere(open.contains);
  return [...rest]..insert(at < 0 ? rest.length : at, id);
}
