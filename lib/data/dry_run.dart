import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';

import 'database.dart';
import 'engine_bridge.dart';

/// What the dry run left behind (spec 02 §2: dry-run data is discarded).
class DryRunCounts {
  const DryRunCounts({
    this.sessions = 0,
    this.sets = 0,
    this.checkins = 0,
    this.quickLogs = 0,
    this.manualWeights = 0,
    this.healthData = 0,
    this.measurements = 0,
    this.photos = 0,
    this.carryTests = 0,
    this.other = 0,
  });

  final int sessions;
  final int sets;
  final int checkins;
  final int quickLogs;
  final int manualWeights;

  /// Scale weights and other Health Connect or Renpho CSV rows (#49).
  final int healthData;

  /// Tape measurements, progress photos and carry tests (#49).
  final int measurements;
  final int photos;
  final int carryTests;

  /// Supplement intakes, missed-session answers, substitutions, skips.
  final int other;

  int get total =>
      sessions +
      sets +
      checkins +
      quickLogs +
      manualWeights +
      healthData +
      measurements +
      photos +
      carryTests +
      other;

  String get summary {
    String n(int c, String one, [String? many]) =>
        '$c ${c == 1 ? one : (many ?? '${one}s')}';
    return [
      if (sessions > 0) '${n(sessions, 'workout')} (${n(sets, 'set')})',
      if (checkins > 0) n(checkins, 'check-in'),
      if (quickLogs > 0) n(quickLogs, 'quick log'),
      if (manualWeights > 0)
        n(manualWeights, 'weight entered by hand', 'weights entered by hand'),
      if (healthData > 0) n(healthData, 'Health Connect or Renpho record'),
      if (measurements > 0) n(measurements, 'tape measurement'),
      if (photos > 0) n(photos, 'progress photo'),
      if (carryTests > 0) n(carryTests, 'carry test'),
      if (other > 0) n(other, 'other record'),
    ].join(', ');
  }
}

const _dryRun = 'dry_run';

/// Everything recorded before the experiment starts (decision #29; widened
/// by #49 on 1 Dec: the owner wants the charts to start on day one, so
/// Health Connect and Renpho data, measurements, photos and carry tests
/// go too). The program, settings and the loads found in the gym stay.
List<TableInfo> _dryRunTables(AppDatabase db) => [
  db.setLogs,
  db.substitutions,
  db.skippedExercises,
  db.algoOutputs,
  db.sessions,
  db.morningCheckins,
  db.eveningCheckins,
  db.caffeineEvents,
  db.mealEvents,
  db.supplementIntakes,
  db.missedSessions,
  db.bodyWeights,
  db.healthRecords,
  db.renphoMeasurements,
  db.measurements,
  db.progressPhotos,
  db.carryCalibrations,
];

Future<int> _count(AppDatabase db, String table, [String extra = '']) async {
  final r = await db
      .customSelect(
        'SELECT COUNT(*) AS c FROM $table WHERE phase = ?$extra',
        variables: [Variable.withString(_dryRun)],
      )
      .getSingle();
  return r.read<int>('c');
}

Future<DryRunCounts> countDryRun(AppDatabase db) async {
  Future<int> c(TableInfo t, [String extra = '']) =>
      _count(db, t.actualTableName, extra);
  return DryRunCounts(
    sessions: await c(db.sessions),
    sets: await c(db.setLogs),
    checkins: await c(db.morningCheckins) + await c(db.eveningCheckins),
    quickLogs: await c(db.caffeineEvents) + await c(db.mealEvents),
    manualWeights: await c(db.bodyWeights, " AND source = 'manual'"),
    healthData:
        await c(db.bodyWeights, " AND source != 'manual'") +
        await c(db.healthRecords) +
        await c(db.renphoMeasurements),
    measurements: await c(db.measurements),
    photos: await c(db.progressPhotos),
    carryTests: await c(db.carryCalibrations),
    other:
        await c(db.supplementIntakes) +
        await c(db.missedSessions) +
        await c(db.substitutions) +
        await c(db.skippedExercises),
  );
}

/// Deletes the dry run's data and returns what was deleted. The image
/// files of deleted progress photos are removed from [photoDir].
///
/// Loads found in the gym are kept: for each exercise trained in the dry
/// run, the heaviest working load and the reps of its last dry-run session
/// become the exercise's starting point, so its first calibration session
/// starts there instead of at the estimate.
Future<DryRunCounts> deleteDryRunData(
  AppDatabase db, {
  Directory? photoDir,
}) async {
  final counts = await countDryRun(db);
  if (counts.total == 0) return counts;
  final photos = await (db.select(
    db.progressPhotos,
  )..where((p) => p.phase.equals(_dryRun))).get();
  await db.transaction(() async {
    await _keepStartingLoads(db);
    for (final t in _dryRunTables(db)) {
      await db.customUpdate(
        'DELETE FROM ${t.actualTableName} WHERE phase = ?',
        variables: [Variable.withString(_dryRun)],
        updates: {t},
        updateKind: UpdateKind.delete,
      );
    }
    // Edits of the deleted rows were logged during the dry run.
    final settings = await db.loadSettings();
    final start = DateTime.parse(settings.phases.calibrationStart);
    await (db.delete(
      db.auditLog,
    )..where((a) => a.editedAt.isSmallerThanValue(start))).go();
  });
  // Synchronous: a few files, once (async file IO hangs in widget tests).
  if (photoDir != null) {
    for (final p in photos) {
      final f = File('${photoDir.path}/${p.fileName}');
      if (f.existsSync()) f.deleteSync();
    }
  }
  // Later sessions were replayed on top of the dry run; replay without it.
  await recomputeOutputs(db, await db.loadSettings());
  return counts;
}

Future<void> _keepStartingLoads(AppDatabase db) async {
  final sessions =
      await (db.select(db.sessions)
            ..where((s) => s.phase.equals(_dryRun) & s.endedAt.isNotNull())
            ..orderBy([(s) => OrderingTerm.asc(s.startedAt)]))
          .get();
  final last = <String, List<SetLog>>{}; // exercise → its last session's sets
  for (final s in sessions) {
    final sets =
        await (db.select(db.setLogs)
              ..where(
                (x) =>
                    x.sessionId.equals(s.id) &
                    x.setType.isIn(const ['working', 'amrap']),
              )
              ..orderBy([(x) => OrderingTerm.asc(x.setIndex)]))
            .get();
    final byExercise = <String, List<SetLog>>{};
    for (final x in sets) {
      (byExercise[x.exerciseId] ??= []).add(x);
    }
    last.addAll(byExercise);
  }
  for (final MapEntry(key: id, value: sets) in last.entries) {
    final reps = [
      for (final x in sets)
        if (x.side != 'right') ?(x.durationS ?? x.reps),
    ];
    final load = sets.map((x) => x.loadKg).reduce((a, b) => a > b ? a : b);
    await (db.update(db.exercises)..where((e) => e.id.equals(id))).write(
      ExercisesCompanion(
        startLoad: Value(load),
        startReps: Value(reps.isEmpty ? null : jsonEncode(reps)),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
}
