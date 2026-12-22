import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:engine/engine.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/data/engine_bridge.dart';
import 'package:gym_app/data/export.dart';
import 'package:gym_app/data/settings.dart';
import 'package:gym_app/data/training_repository.dart';

void main() {
  late AppDatabase db;
  late TrainingRepository repo;
  late DateTime clock;
  const settings = Settings();

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    clock = DateTime(2026, 12, 1, 18, 0); // Tuesday
    repo = TrainingRepository(db, clock: () => clock);
  });
  tearDown(() => db.close());

  Future<Session> logPress(
    List<int> reps, {
    double load = 50,
    int rir1 = 1,
  }) async {
    final s = await repo.startSession(
      day: TrainingDay.push,
      settings: settings,
      isDeload: false,
    );
    for (var j = 0; j < reps.length; j++) {
      clock = clock.add(const Duration(minutes: 3));
      await repo.logSet(
        session: s,
        exerciseId: 'standing_barbell_press',
        setIndex: j + 1,
        setType: 'working',
        loadKg: load,
        reps: reps[j],
        rir: j == 0 ? rir1 : 2,
      );
    }
    clock = clock.add(const Duration(minutes: 10));
    await repo.finishSession(s.id, rpe: 8);
    return s;
  }

  test('seeds the 37-exercise program in order', () async {
    final ex = await repo.exercises();
    expect(ex, hasLength(37));
    expect(ex.first.id, 'standing_barbell_press');
    expect(ex.last.id, 'rear_delt_cable_fly');
    expect(
      ex.firstWhere((e) => e.id == 'cable_lateral_raise').incrementKg,
      1.25,
    );
    expect(
      exerciseDef(ex.firstWhere((e) => e.id == 'chin_up')).cls,
      ExerciseClass.bodyweight,
    );
  });

  /// A database from before program v2: the 36 exercises of program v1.
  Future<void> seedV1() async {
    await db.delete(db.exercises).go();
    for (var i = 0; i < programV1.length; i++) {
      final e = programV1[i];
      await db
          .into(db.exercises)
          .insert(
            ExercisesCompanion.insert(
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
              phase: 'dry_run',
            ),
          );
    }
  }

  test('program sync moves a v1 database to program v2 (#52)', () async {
    await seedV1();
    // A logged set of an exercise that leaves the program.
    final s = await repo.startSession(
      day: TrainingDay.armsShoulders,
      settings: settings,
      isDeload: false,
    );
    await repo.logSet(
      session: s,
      exerciseId: 'cable_rope_pushdown',
      setIndex: 1,
      setType: 'working',
      loadKg: 21.25,
      reps: 10,
      rir: 2,
    );

    await db.syncProgram();
    await db.syncProgram(); // idempotent
    final ex = await repo.exercises();
    final byId = {for (final e in ex) e.id: e};
    final program = ex.where((e) => e.inProgram).toList()
      ..sort((a, b) => a.position.compareTo(b.position));
    expect(
      [for (final e in program) e.id],
      [for (final e in defaultProgram) e.id],
    );
    expect(
      [for (final e in program) e.position],
      [for (var i = 0; i < 37; i++) i],
    );
    expect(
      [for (final e in program.where((e) => e.day == 'upper')) e.id],
      [
        'chin_up',
        'incline_dumbbell_press',
        'wide_grip_seated_row',
        'close_grip_bench_press',
        'reverse_grip_lat_pulldown',
        'cable_fly',
        'incline_dumbbell_curl',
        'skull_crusher',
      ],
    );
    expect(
      [for (final e in program.where((e) => e.day == 'lower')) e.id],
      [
        'romanian_deadlift',
        'hack_squat_machine',
        'single_leg_extension',
        'seated_leg_curl',
        'seated_calf_raise',
        'seated_dumbbell_press',
        'cable_lateral_raise',
        'rear_delt_cable_fly',
      ],
    );
    expect(byId['hamstring_curl_machine']!.name, 'Lying leg curl');
    // Moved exercises keep what belongs to their history.
    expect(byId['chin_up']!.muscleGroup, 'back');
    expect(byId['cable_lateral_raise']!.incrementKg, 1.25);
    // Warm-ups are not planned in v2 (#55); v1 had 2 on the main lifts.
    expect(byId['reverse_grip_lat_pulldown']!.warmupSets, 0);
    expect({for (final e in program) e.warmupSets}, {0});
    // Four exercises leave the program, after it in their old order.
    final out = ex.where((e) => !e.inProgram).toList()
      ..sort((a, b) => a.position.compareTo(b.position));
    expect(
      [for (final e in out) e.id],
      [
        'cable_rope_pushdown',
        'ez_bar_curl',
        'row_machine',
        'incline_chest_press_machine',
      ],
    );
    expect([for (final e in out) e.position], [37, 38, 39, 40]);
    expect(out.first.day, 'armsShoulders');
    // The logged set keeps its exercise, and the engine still knows it.
    expect(
      (await db.select(db.setLogs).get()).single.exerciseId,
      'cable_rope_pushdown',
    );
    await repo.finishSession(s.id, rpe: 7);
    final r = await replay(db, settings);
    expect(r.defs['cable_rope_pushdown']!.day, TrainingDay.armsShoulders);
    expect(r.results, hasLength(1));
  });

  test('the v2 migration restarts the calendar once (#53)', () async {
    // The owner's v1 settings, and a session logged on 21 Dec as analysis.
    await db.saveSettings(
      const Settings(
        phases: PhaseDates(
          calibrationStart: '2026-12-01',
          analysisStart: '2026-12-15',
        ),
        schedule: {
          DateTime.tuesday: TrainingDay.armsShoulders,
          DateTime.wednesday: TrainingDay.chestBack,
          DateTime.friday: TrainingDay.pull,
          DateTime.saturday: TrainingDay.push,
          DateTime.sunday: TrainingDay.legs,
        },
      ),
    );
    clock = DateTime(2026, 12, 21, 16);
    final old = await db.loadSettings();
    final s = await repo.startSession(
      day: TrainingDay.chestBack,
      settings: old,
      isDeload: false,
    );
    await repo.logSet(
      session: s,
      exerciseId: 'cable_fly',
      setIndex: 1,
      setType: 'working',
      loadKg: 13.75,
      reps: 11,
      rir: 2,
    );
    expect((await db.select(db.sessions).getSingle()).phase, 'analysis');

    await db.migrateToProgramV2();
    final v2 = await db.loadSettings();
    expect(v2.rotation, rotationV2);
    expect(v2.phases.analysisStart, '2027-01-11');
    expect((await db.select(db.sessions).getSingle()).phase, 'calibration');
    expect((await db.select(db.setLogs).getSingle()).phase, 'calibration');
    expect(await db.select(db.sessions).get(), hasLength(1));

    // Once only: a row labelled analysis later is left alone.
    await db.customStatement("UPDATE sessions SET phase = 'analysis'");
    await db.migrateToProgramV2();
    expect((await db.select(db.sessions).getSingle()).phase, 'analysis');
  });

  test('settings round-trip and defaults', () async {
    expect((await db.loadSettings()).mode, Mode.normal);
    await db.saveSettings(
      settings.copyWith(mode: Mode.hardcore, defaultGym: 'Gym A'),
    );
    final s = await db.loadSettings();
    expect(s.mode, Mode.hardcore);
    expect(s.defaultGym, 'Gym A');
    expect(s.phases.phaseOn(DateTime(2026, 11, 30)), 'dry_run');
    expect(s.phases.phaseOn(DateTime(2026, 12, 1)), 'calibration');
    expect(s.phases.phaseOn(DateTime(2026, 12, 15)), 'calibration');
    expect(s.phases.phaseOn(DateTime(2027, 1, 11)), 'analysis');
  });

  test(
    'a logged session drives the next prescription (spec example 1)',
    () async {
      final s = await logPress([10, 10, 10]);
      expect(s.phase, 'calibration');
      expect(s.algorithmVersion, '1.2.2');
      final r = await recomputeOutputs(db, settings);
      final p = r.engine.prescribe(
        'standing_barbell_press',
        localDay(clock) + 7,
      );
      expect(p.loads, [52, 52, 52]);
      expect(p.targets, [7, 6, 5]);

      final out = await db.select(db.algoOutputs).getSingle();
      expect(out.sessionId, s.id);
      expect(out.e, closeTo(68.33, 0.005));
      expect(jsonDecode(out.events), ['increase(1)']);
      expect(jsonDecode(out.nextLoads), [52, 52, 52]);
    },
  );

  test('unfinished sessions do not feed the engine', () async {
    final s = await repo.startSession(
      day: TrainingDay.push,
      settings: settings,
      isDeload: false,
    );
    await repo.logSet(
      session: s,
      exerciseId: 'standing_barbell_press',
      setIndex: 1,
      setType: 'working',
      loadKg: 50,
      reps: 10,
      rir: 1,
    );
    final r = await replay(db, settings);
    expect(r.results, isEmpty);
    expect(await repo.watchActiveSession().first, isNotNull);
  });

  test('warm-up and drop sets are ignored by the math', () async {
    final s = await repo.startSession(
      day: TrainingDay.push,
      settings: settings,
      isDeload: false,
    );
    await repo.logSet(
      session: s,
      exerciseId: 'standing_barbell_press',
      setIndex: 1,
      setType: 'warmup',
      loadKg: 20,
      reps: 10,
      rir: 5,
    );
    for (var j = 1; j <= 3; j++) {
      await repo.logSet(
        session: s,
        exerciseId: 'standing_barbell_press',
        setIndex: j,
        setType: 'working',
        loadKg: 50,
        reps: 10,
        rir: 1,
      );
    }
    await repo.logSet(
      session: s,
      exerciseId: 'standing_barbell_press',
      setIndex: 4,
      setType: 'drop',
      loadKg: 30,
      reps: 12,
      rir: 0,
    );
    await repo.finishSession(s.id);
    final r = await replay(db, settings);
    expect(r.results[s.id]!.exercises.single.e, closeTo(68.33, 0.005));
  });

  test('reps and RIR outside the allowed range are blocked', () async {
    final s = await repo.startSession(
      day: TrainingDay.push,
      settings: settings,
      isDeload: false,
    );
    Future<void> log({int reps = 8, int rir = 2}) => repo.logSet(
      session: s,
      exerciseId: 'barbell_squat',
      setIndex: 1,
      setType: 'working',
      loadKg: 70,
      reps: reps,
      rir: rir,
    );
    expect(log(reps: 31), throwsArgumentError);
    expect(log(rir: 6), throwsArgumentError);
  });

  test('edits after the day of the set are audited', () async {
    final s = await logPress([10, 9, 8]);
    final set = await (db.select(db.setLogs)..limit(1)).getSingle();
    await repo.updateSet(set, const SetLogsCompanion(reps: Value(11)));
    expect(await db.select(db.auditLog).get(), isEmpty); // same day

    clock = clock.add(const Duration(days: 1));
    final again = await (db.select(
      db.setLogs,
    )..where((x) => x.id.equals(set.id))).getSingle();
    await repo.updateSet(again, const SetLogsCompanion(reps: Value(12)));
    final audit = await db.select(db.auditLog).getSingle();
    expect((audit.field, audit.oldValue, audit.newValue), ('reps', '11', '12'));
    expect(s.id, isNotEmpty);
  });

  test('stale sessions are auto-finished at the last set + 10 min', () async {
    final s = await repo.startSession(
      day: TrainingDay.legs,
      settings: settings,
      isDeload: false,
    );
    clock = clock.add(const Duration(minutes: 40));
    await repo.logSet(
      session: s,
      exerciseId: 'barbell_squat',
      setIndex: 1,
      setType: 'working',
      loadKg: 70,
      reps: 8,
      rir: 2,
    );
    final last = clock;
    clock = clock.add(const Duration(hours: 1));
    expect(await repo.autoFinishStale(), 0); // under 3 h
    clock = clock.add(const Duration(hours: 3));
    expect(await repo.autoFinishStale(), 1);
    final done = await (db.select(
      db.sessions,
    )..where((x) => x.id.equals(s.id))).getSingle();
    expect(done.endedAuto, isTrue);
    expect(done.endedAt, last.add(const Duration(minutes: 10)));
  });

  test('chin-up uses the 7-day bodyweight average', () async {
    for (final (d, kg) in [(-3, 77.8), (-2, 78.0), (-1, 78.2)]) {
      await repo.addBodyweight(kg, settings, at: clock.add(Duration(days: d)));
    }
    // A second manual entry on the same day replaces the first.
    await repo.addBodyweight(
      90,
      settings,
      at: clock.add(const Duration(days: -1, hours: -2)),
    );
    await repo.addBodyweight(
      78.2,
      settings,
      at: clock.add(const Duration(days: -1)),
    );
    expect(await db.select(db.bodyWeights).get(), hasLength(3));
    final r = await replay(db, settings);
    expect(r.engine.bodyweightAverage(localDay(clock)), closeTo(78, 1e-9));
  });

  test(
    'export: one CSV per table, ISO timestamps with offset, settings.json',
    () async {
      await logPress([10, 10, 10]);
      await recomputeOutputs(db, settings);
      final zip = ZipDecoder().decodeBytes(await exportBundle(db));
      final names = zip.files.map((f) => f.name).toSet();
      expect(
        names,
        containsAll([
          'sessions.csv',
          'set_logs.csv',
          'algo_outputs.csv',
          'exercises.csv',
          'body_weights.csv',
          'audit_log.csv',
          'settings.json',
        ]),
      );
      String file(String n) =>
          utf8.decode(zip.findFile(n)!.content as List<int>);
      final sets = file('set_logs.csv').trim().split('\n');
      expect(
        sets.first.split(','),
        containsAll(['load_kg', 'reps', 'rir', 'completed_at']),
      );
      expect(sets, hasLength(4));
      expect(
        sets[1],
        matches(RegExp(r'\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d[+-]\d\d:\d\d')),
      );
      final sessions = file('sessions.csv').trim().split('\n');
      final header = sessions.first.split(',');
      final row = sessions[1].split(',');
      expect(row[header.indexOf('session_rpe')], '8');
      expect(row[header.indexOf('is_deload')], 'false');
      expect(row[header.indexOf('gym')], ''); // missing stays missing
      expect(jsonDecode(file('settings.json'))['algorithmVersion'], '1.2.2');
      expect(
        isoWithOffset(DateTime.utc(2026, 12, 1, 17, 42, 10)),
        matches(RegExp(r'^2026-12-01T\d\d:42:10[+-]\d\d:\d\d$')),
      );
    },
  );
}
