import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:engine/engine.dart' show defaultProgram;

import 'settings.dart';
import 'tables.dart';

export 'tables.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    Exercises,
    Sessions,
    SetLogs,
    Substitutions,
    SkippedExercises,
    BodyWeights,
    AlgoOutputs,
    AuditLog,
    KeyValues,
    MorningCheckins,
    CaffeineEvents,
    MealEvents,
    EveningCheckins,
    SupplementIntakes,
    MissedSessions,
    HealthRecords,
    RenphoMeasurements,
    Measurements,
    ProgressPhotos,
    CarryCalibrations,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await seedProgram();
    },
    onUpgrade: (m, from, to) async {
      // v2 (M3): daily records. Only new tables, so no data moves.
      if (from < 2) {
        await m.createTable(morningCheckins);
        await m.createTable(caffeineEvents);
        await m.createTable(mealEvents);
        await m.createTable(eveningCheckins);
        await m.createTable(supplementIntakes);
        await m.createTable(missedSessions);
      }
      // v3 (M4): Health Connect records and the Renpho CSV import.
      if (from < 3) {
        await m.createTable(healthRecords);
        await m.createTable(renphoMeasurements);
        await m.createIndex(healthRecordsTypeStart);
      }
      // v4 (M5): periodic records.
      if (from < 4) {
        await m.createTable(measurements);
        await m.createTable(progressPhotos);
        await m.createTable(carryCalibrations);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
      if (!details.wasCreated) {
        await syncProgram();
        await migrateToProgramV2();
      }
    },
  );

  /// The 36 exercises of spec 01 §3, in program order.
  Future<void> seedProgram() async {
    await batch((b) {
      for (var i = 0; i < defaultProgram.length; i++) {
        b.insert(exercises, _programRow(i));
      }
    });
  }

  /// Brings an existing database in line with the engine's program after a
  /// program change: adds new exercises at their program position (#44);
  /// moves program exercises to their day, position, name and set counts
  /// (program v2, #52; loads, increments, classes and muscle groups stay,
  /// they belong to the exercise's history); takes exercises that left the
  /// program out of it (`in_program` false) and puts them after the program
  /// in their old order. Nothing is deleted, so logged sets keep their
  /// exercise. Idempotent; runs on every open.
  Future<void> syncProgram() async {
    final rows = await select(exercises).get();
    final byId = {for (final r in rows) r.id: r};
    final program = {for (final e in defaultProgram) e.id};
    final removed = [
      for (final r in rows)
        if (!program.contains(r.id)) r,
    ]..sort((a, b) => a.position.compareTo(b.position));
    final now = DateTime.now();
    await batch((b) {
      for (var i = 0; i < defaultProgram.length; i++) {
        final e = defaultProgram[i];
        final r = byId[e.id];
        if (r == null) {
          b.insert(exercises, _programRow(i));
        } else if (r.day != e.day.name ||
            r.position != i ||
            r.name != e.name ||
            r.workingSets != e.workingSets ||
            r.warmupSets != e.warmupSets ||
            r.dropSets != e.dropSets ||
            !r.inProgram) {
          b.update(
            exercises,
            ExercisesCompanion(
              day: Value(e.day.name),
              position: Value(i),
              name: Value(e.name),
              workingSets: Value(e.workingSets),
              warmupSets: Value(e.warmupSets),
              dropSets: Value(e.dropSets),
              inProgram: const Value(true),
              updatedAt: Value(now),
            ),
            where: (t) => t.id.equals(e.id),
          );
        }
      }
      for (var k = 0; k < removed.length; k++) {
        final r = removed[k];
        final position = defaultProgram.length + k;
        if (r.inProgram || r.position != position) {
          b.update(
            exercises,
            ExercisesCompanion(
              inProgram: const Value(false),
              position: Value(position),
              updatedAt: Value(now),
            ),
            where: (t) => t.id.equals(r.id),
          );
        }
      }
    });
  }

  /// Program v2 and the restarted calendar (#52, #53), once on the first open
  /// after the update: the week plan becomes Push → Legs → Upper → Lower →
  /// Pull on the same weekdays ([toProgramV2]), the analysis period starts on
  /// 11 Jan 2027, and the rows already labelled `analysis` (15–22 Dec 2026)
  /// become `calibration`. Only the phase label changes; no row is deleted.
  /// Does nothing when the settings are already v2.
  Future<void> migrateToProgramV2() async {
    final s = await loadSettings();
    final next = toProgramV2(s);
    if (identical(next, s)) return;
    final restart = next.phases.analysisStart != s.phases.analysisStart;
    await transaction(() async {
      await saveSettings(next);
      if (!restart) return;
      final start = DateTime.parse(next.phases.analysisStart);
      final secs = start.millisecondsSinceEpoch ~/ 1000;
      final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      for (final t in allTables) {
        if (!t.$columns.any((c) => c.name == 'phase')) continue;
        await customUpdate(
          'UPDATE ${t.actualTableName} SET phase = ?, updated_at = ? '
          'WHERE phase = ? AND created_at < ?',
          variables: [
            Variable.withString('calibration'),
            Variable.withInt(now),
            Variable.withString('analysis'),
            Variable.withInt(secs),
          ],
          updates: {t},
        );
      }
    });
  }

  ExercisesCompanion _programRow(int i) {
    final e = defaultProgram[i];
    return ExercisesCompanion.insert(
      id: e.id,
      name: e.name,
      day: e.day.name,
      position: i,
      workingSets: e.workingSets,
      warmupSets: Value(e.warmupSets),
      dropSets: Value(e.dropSets),
      cls: e.cls.name,
      incrementKg: e.increment,
      muscleGroup: e.muscleGroup,
      isPrimary: e.primary,
      iso: e.iso,
      startLoad: Value(e.startLoad),
      startReps: Value(e.startReps == null ? null : jsonEncode(e.startReps)),
      phase: const Settings().phases.phaseOn(DateTime.now()),
    );
  }

  // ---- settings ------------------------------------------------------------

  static const _settingsKey = 'settings';

  Stream<Settings> watchSettings() =>
      (select(keyValues)..where((t) => t.key.equals(_settingsKey)))
          .watchSingleOrNull()
          .map(_parseSettings);

  Future<Settings> loadSettings() async => _parseSettings(
    await (select(
      keyValues,
    )..where((t) => t.key.equals(_settingsKey))).getSingleOrNull(),
  );

  Future<void> saveSettings(Settings s) => into(keyValues)
      .insertOnConflictUpdate(
        KeyValuesCompanion.insert(
          key: _settingsKey,
          value: jsonEncode(s.toJson()),
        ),
      );

  static Settings _parseSettings(KeyValue? row) => row == null
      ? const Settings()
      : Settings.fromJson(jsonDecode(row.value) as Map<String, Object?>);
}
