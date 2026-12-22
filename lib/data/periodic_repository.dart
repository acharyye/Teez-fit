import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:engine/engine.dart' as eng show CarryCalibration;
import 'package:engine/engine.dart' show dayOf;
import 'package:uuid/uuid.dart';

import 'database.dart';
import 'periodic.dart';
import 'settings.dart';

/// The carry exercise the calibration test belongs to (spec 01 §10.3).
const carryExerciseId = 'dumbbell_carry';

const _snoozeKey = 'periodic.snooze';

/// Writes and reads of the periodic records (spec 02 §6).
class PeriodicRepository {
  PeriodicRepository(this.db, {DateTime Function()? clock})
    : _now = clock ?? DateTime.now;

  final AppDatabase db;
  final DateTime Function() _now;
  static const _uuid = Uuid();

  Future<String> _phase(DateTime t) async =>
      (await db.loadSettings()).phases.phaseOn(t);

  // ---- tape measurements -------------------------------------------------------

  /// Saves today's measurements; a second save on the same day replaces the
  /// first (same day, so no audit row is needed).
  Future<void> saveMeasurement({
    double? waist,
    double? chest,
    double? arm,
    double? thigh,
  }) async {
    final t = _now();
    final date = isoDate(t);
    final existing = await (db.select(
      db.measurements,
    )..where((m) => m.date.equals(date))).getSingleOrNull();
    await db
        .into(db.measurements)
        .insert(
          MeasurementsCompanion.insert(
            id: existing?.id ?? _uuid.v4(),
            date: date,
            measuredAt: t,
            waistCm: Value(waist),
            chestCm: Value(chest),
            armCm: Value(arm),
            thighCm: Value(thigh),
            phase: await _phase(t),
            updatedAt: Value(t),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  /// Newest first.
  Stream<List<Measurement>> watchMeasurements() => (db.select(
    db.measurements,
  )..orderBy([(m) => OrderingTerm.desc(m.measuredAt)])).watch();

  // ---- progress photos ---------------------------------------------------------

  Future<void> addPhoto({
    required String pose,
    required String fileName,
  }) async {
    final t = _now();
    await db
        .into(db.progressPhotos)
        .insert(
          ProgressPhotosCompanion.insert(
            id: _uuid.v4(),
            date: isoDate(t),
            takenAt: t,
            pose: pose,
            fileName: fileName,
            phase: await _phase(t),
          ),
        );
  }

  /// Newest first.
  Stream<List<ProgressPhoto>> watchPhotos() => (db.select(
    db.progressPhotos,
  )..orderBy([(p) => OrderingTerm.desc(p.takenAt)])).watch();

  // ---- carry calibration -------------------------------------------------------

  Future<void> saveCarryCalibration({
    required double load1Kg,
    required int time1S,
    required double load2Kg,
    required int time2S,
  }) async {
    final t = _now();
    await db
        .into(db.carryCalibrations)
        .insert(
          CarryCalibrationsCompanion.insert(
            id: _uuid.v4(),
            date: isoDate(t),
            testedAt: t,
            load1Kg: load1Kg,
            time1S: time1S,
            load2Kg: load2Kg,
            time2S: time2S,
            phase: await _phase(t),
          ),
        );
  }

  // ---- due tasks ---------------------------------------------------------------

  Future<void> snooze(PeriodicTask task) async {
    final current = await _snoozes();
    current[task] = PeriodicState.snoozeDate(task, _now());
    await db
        .into(db.keyValues)
        .insertOnConflictUpdate(
          KeyValuesCompanion.insert(
            key: _snoozeKey,
            value: jsonEncode({
              for (final e in current.entries) e.key.name: e.value,
            }),
          ),
        );
  }

  Future<Map<PeriodicTask, String>> _snoozes() async {
    final row = await (db.select(
      db.keyValues,
    )..where((k) => k.key.equals(_snoozeKey))).getSingleOrNull();
    if (row == null) return {};
    final m = (jsonDecode(row.value) as Map).cast<String, String>();
    return {
      for (final t in PeriodicTask.values)
        if (m[t.name] != null) t: m[t.name]!,
    };
  }

  /// Everything the periodic rules need, from the DB (also used by the
  /// background reminder job).
  Future<PeriodicState> loadState(Settings settings) async {
    Future<String?> last(TableInfo<Table, dynamic> t, String col) async {
      final row = await db
          .customSelect(
            'SELECT MAX($col) AS d FROM ${t.actualTableName}',
            readsFrom: {t},
          )
          .getSingle();
      return row.read<String?>('d');
    }

    final deloads =
        await (db.selectOnly(db.algoOutputs, distinct: true)
              ..addColumns([db.algoOutputs.deloadWeekDecided])
              ..where(db.algoOutputs.deloadWeekDecided.isNotNull()))
            .map((r) => r.read(db.algoOutputs.deloadWeekDecided)!)
            .get();
    final carry = await db.select(db.carryCalibrations).get();
    return PeriodicState(
      phases: settings.phases,
      lastMeasurement: await last(db.measurements, 'date'),
      lastPhoto: await last(db.progressPhotos, 'date'),
      carryDone: carry.isNotEmpty,
      deloadMondays: {for (final d in deloads) dayOf(DateTime.parse(d))},
      snoozedUntil: await _snoozes(),
    );
  }
}

/// Engine inputs from the stored carry tests (spec 01 §10.3).
Future<List<eng.CarryCalibration>> carryCalibrations(AppDatabase db) async => [
  for (final c in await db.select(db.carryCalibrations).get())
    eng.CarryCalibration(
      day: dayOf(DateTime.parse(c.date)),
      exerciseId: carryExerciseId,
      w1: c.load1Kg,
      t1: c.time1S.toDouble(),
      w2: c.load2Kg,
      t2: c.time2S.toDouble(),
    ),
];
