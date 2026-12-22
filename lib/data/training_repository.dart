import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:engine/engine.dart' as eng;
import 'package:uuid/uuid.dart';

import 'database.dart';
import 'settings.dart';

/// All writes of training data go through here (offline-first: every set is
/// stored the moment it is checked).
class TrainingRepository {
  TrainingRepository(this.db, {DateTime Function()? clock})
    : _now = clock ?? DateTime.now;

  final AppDatabase db;
  final DateTime Function() _now;
  static const _uuid = Uuid();

  DateTime now() => _now();

  // ---- reads -----------------------------------------------------------------

  Future<List<Exercise>> exercises() => (db.select(
    db.exercises,
  )..orderBy([(e) => OrderingTerm.asc(e.position)])).get();

  Stream<Session?> watchActiveSession() =>
      (db.select(db.sessions)
            ..where((s) => s.endedAt.isNull())
            ..orderBy([(s) => OrderingTerm.desc(s.startedAt)])
            ..limit(1))
          .watchSingleOrNull();

  Stream<List<SetLog>> watchSets(String sessionId) =>
      (db.select(db.setLogs)
            ..where((s) => s.sessionId.equals(sessionId))
            ..orderBy([(s) => OrderingTerm.asc(s.completedAt)]))
          .watch();

  Stream<List<SkippedExercise>> watchSkipped(String sessionId) => (db.select(
    db.skippedExercises,
  )..where((s) => s.sessionId.equals(sessionId))).watch();

  Stream<List<Substitution>> watchSubstitutions(String sessionId) => (db.select(
    db.substitutions,
  )..where((s) => s.sessionId.equals(sessionId))).watch();

  // ---- card order in the logger -------------------------------------------------
  // UI state only (the order sets were done is in their completed_at), kept
  // in key_values so a force-stop mid-workout keeps it.

  static String _orderKey(String sessionId) => 'session.order.$sessionId';

  Stream<List<String>> watchOrder(String sessionId) =>
      (db.select(db.keyValues)
            ..where((k) => k.key.equals(_orderKey(sessionId))))
          .watchSingleOrNull()
          .map(
            (r) => r == null
                ? const <String>[]
                : (jsonDecode(r.value) as List).cast<String>(),
          );

  Future<void> setOrder(String sessionId, List<String> ids) => db
      .into(db.keyValues)
      .insertOnConflictUpdate(
        KeyValuesCompanion.insert(
          key: _orderKey(sessionId),
          value: jsonEncode(ids),
        ),
      );

  /// The last finished session, or the last one started before [before].
  Future<Session?> lastFinishedSession({DateTime? before}) =>
      (db.select(db.sessions)
            ..where(
              (s) =>
                  s.endedAt.isNotNull() &
                  (before == null
                      ? const Constant(true)
                      : s.startedAt.isSmallerThanValue(before)),
            )
            ..orderBy([(s) => OrderingTerm.desc(s.startedAt)])
            ..limit(1))
          .getSingleOrNull();

  // ---- sessions ----------------------------------------------------------------

  Future<Session> startSession({
    required eng.TrainingDay day,
    required Settings settings,
    required bool isDeload,
    String? gym,
    String? lastMeal,
    String? lastMealSize,
  }) async {
    final t = now();
    final id = _uuid.v4();
    await db
        .into(db.sessions)
        .insert(
          SessionsCompanion.insert(
            id: id,
            plannedDay: day.name,
            startedAt: t,
            gym: Value(gym),
            lastMeal: Value(lastMeal),
            lastMealSize: Value(lastMealSize),
            isDeload: Value(isDeload),
            algorithmVersion: settings.engineConfig.version,
            mode: settings.mode.name,
            trigger: settings.trigger.name,
            phase: settings.phases.phaseOn(t),
          ),
        );
    return (db.select(db.sessions)..where((s) => s.id.equals(id))).getSingle();
  }

  Future<void> finishSession(
    String id, {
    int? rpe,
    DateTime? endedAt,
    bool auto = false,
  }) => (db.update(db.sessions)..where((s) => s.id.equals(id))).write(
    SessionsCompanion(
      endedAt: Value(endedAt ?? now()),
      endedAuto: Value(auto),
      sessionRpe: Value(rpe),
      updatedAt: Value(now()),
    ),
  );

  /// Removes a session started by mistake, with all its sets.
  Future<void> discardSession(String id) =>
      (db.delete(db.sessions)..where((s) => s.id.equals(id))).go();

  /// Data-quality rule (spec 02 §8): a session longer than 3 h with no set in
  /// the last 30 min is finished at its last set + 10 min. Returns how many.
  Future<int> autoFinishStale() async {
    final open = await (db.select(
      db.sessions,
    )..where((s) => s.endedAt.isNull())).get();
    var n = 0;
    for (final s in open) {
      final sets =
          await (db.select(db.setLogs)
                ..where((x) => x.sessionId.equals(s.id))
                ..orderBy([(x) => OrderingTerm.desc(x.completedAt)])
                ..limit(1))
              .get();
      final last = sets.isEmpty ? s.startedAt : sets.first.completedAt;
      final t = now();
      if (t.difference(s.startedAt) > const Duration(hours: 3) &&
          t.difference(last) > const Duration(minutes: 30)) {
        await finishSession(
          s.id,
          endedAt: last.add(const Duration(minutes: 10)),
          auto: true,
        );
        n++;
      }
    }
    return n;
  }

  // ---- sets ----------------------------------------------------------------------

  Future<SetLog> logSet({
    required Session session,
    required String exerciseId,
    required int setIndex,
    required String setType,
    required double loadKg,
    String side = 'both',
    int? reps,
    int? rir,
    int? durationS,
    double? bwUsedKg,
    double? targetLoadKg,
    int? targetReps,
    int? targetTimeS,
    int? pain,
    String? painLocation,
    String? note,
  }) async {
    if (reps != null && (reps < 0 || reps > 30)) {
      throw ArgumentError.value(reps, 'reps', 'must be 0–30');
    }
    if (rir != null && (rir < 0 || rir > 5)) {
      throw ArgumentError.value(rir, 'rir', 'must be 0–5');
    }
    final t = now();
    final id = _uuid.v4();
    await db
        .into(db.setLogs)
        .insert(
          SetLogsCompanion.insert(
            id: id,
            sessionId: session.id,
            exerciseId: exerciseId,
            setIndex: setIndex,
            setType: setType,
            side: Value(side),
            loadKg: loadKg,
            bwUsedKg: Value(bwUsedKg),
            reps: Value(reps),
            rir: Value(rir),
            durationS: Value(durationS),
            completedAt: t,
            targetLoadKg: Value(targetLoadKg),
            targetReps: Value(targetReps),
            targetTimeS: Value(targetTimeS),
            pain: Value(pain),
            painLocation: Value(painLocation),
            note: Value(note),
            phase: session.phase,
          ),
        );
    return (db.select(db.setLogs)..where((s) => s.id.equals(id))).getSingle();
  }

  /// Updates a logged set. Edits after the day of the set keep the original
  /// value in the audit log (spec 02 §8).
  Future<void> updateSet(SetLog before, SetLogsCompanion changes) async {
    final t = now();
    await db.transaction(() async {
      if (isoDate(t) != isoDate(before.completedAt.toLocal())) {
        final old = before.toColumns(false);
        for (final e in changes.toColumns(false).entries) {
          if (e.key == 'updated_at') continue;
          await db
              .into(db.auditLog)
              .insert(
                AuditLogCompanion.insert(
                  tableName_: 'set_logs',
                  rowId: before.id,
                  field: e.key,
                  oldValue: Value(_sqlText(old[e.key])),
                  newValue: Value(_sqlText(e.value)),
                  editedAt: t,
                ),
              );
        }
      }
      await (db.update(db.setLogs)..where((s) => s.id.equals(before.id))).write(
        changes.copyWith(updatedAt: Value(t)),
      );
    });
  }

  static String? _sqlText(Expression<Object>? e) {
    if (e is Variable) return e.value?.toString();
    if (e is Constant) return e.value?.toString();
    return e?.toString();
  }

  Future<void> deleteSet(String id) =>
      (db.delete(db.setLogs)..where((s) => s.id.equals(id))).go();

  // ---- changes and misses (spec 02 §5.3) -----------------------------------------

  Future<void> skipExercise(
    Session session,
    String exerciseId,
    String? reason,
  ) => db
      .into(db.skippedExercises)
      .insert(
        SkippedExercisesCompanion.insert(
          id: _uuid.v4(),
          sessionId: session.id,
          exerciseId: exerciseId,
          reason: Value(reason),
          phase: session.phase,
        ),
      );

  Future<void> unskipExercise(String sessionId, String exerciseId) =>
      (db.delete(db.skippedExercises)..where(
            (s) =>
                s.sessionId.equals(sessionId) & s.exerciseId.equals(exerciseId),
          ))
          .go();

  Future<void> substitute(
    Session session,
    String plannedId,
    String usedId,
    String? reason,
  ) => db
      .into(db.substitutions)
      .insert(
        SubstitutionsCompanion.insert(
          id: _uuid.v4(),
          sessionId: session.id,
          plannedExerciseId: plannedId,
          usedExerciseId: usedId,
          reason: Value(reason),
          phase: session.phase,
        ),
      );

  // ---- bodyweight -------------------------------------------------------------------

  /// A manual morning weight. A new manual entry on the same day replaces the
  /// old one (spec 01 §11.1).
  Future<void> addBodyweight(
    double kg,
    Settings settings, {
    DateTime? at,
  }) async {
    final t = at ?? now();
    final date = isoDate(t);
    await db.transaction(() async {
      await (db.delete(
        db.bodyWeights,
      )..where((b) => b.date.equals(date) & b.source.equals('manual'))).go();
      await db
          .into(db.bodyWeights)
          .insert(
            BodyWeightsCompanion.insert(
              id: _uuid.v4(),
              date: date,
              measuredAt: t,
              kg: kg,
              phase: settings.phases.phaseOn(t),
            ),
          );
    });
  }

  Future<BodyWeight?> lastBodyweight() =>
      (db.select(db.bodyWeights)
            ..orderBy([(b) => OrderingTerm.desc(b.measuredAt)])
            ..limit(1))
          .getSingleOrNull();
}
