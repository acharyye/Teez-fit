import 'package:drift/native.dart';
import 'package:engine/engine.dart' show TrainingDay, dayOf;
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/data/engine_bridge.dart';
import 'package:gym_app/data/periodic.dart';
import 'package:gym_app/data/periodic_repository.dart';
import 'package:gym_app/data/settings.dart';
import 'package:gym_app/data/training_repository.dart';
import 'package:gym_app/notifications/planner.dart';

void main() {
  const phases = PhaseDates(
    calibrationStart: '2026-12-01', // Tuesday of week 1 (Mon 30 Nov)
    analysisStart: '2026-12-15',
  );
  final cal = dayOf(DateTime(2026, 12, 1));
  int day(int y, int m, int d) => dayOf(DateTime(y, m, d));
  bool none(int _) => false;

  group('AMRAP week', () {
    test('experiment weeks are Monday weeks from the calibration start', () {
      expect(experimentWeek(day(2026, 11, 29), cal), isNull);
      expect(experimentWeek(day(2026, 11, 30), cal), 1);
      expect(experimentWeek(day(2026, 12, 6), cal), 1);
      expect(experimentWeek(day(2026, 12, 7), cal), 2);
      expect(experimentWeek(day(2027, 1, 4), cal), 6);
    });

    test('every 6th week: first Mon 4 – Sun 10 Jan 2027', () {
      expect(isAmrapWeek(day(2027, 1, 3), cal, none), isFalse);
      expect(isAmrapWeek(day(2027, 1, 4), cal, none), isTrue);
      expect(isAmrapWeek(day(2027, 1, 10), cal, none), isTrue);
      expect(isAmrapWeek(day(2027, 1, 11), cal, none), isFalse);
      expect(isAmrapWeek(day(2027, 2, 15), cal, none), isTrue); // week 12
      expect(isAmrapWeek(day(2026, 12, 1), cal, none), isFalse);
    });

    test('a deload in the AMRAP week moves it to the week after', () {
      final deload = {day(2027, 1, 4)};
      expect(isAmrapWeek(day(2027, 1, 5), cal, deload.contains), isFalse);
      expect(isAmrapWeek(day(2027, 1, 12), cal, deload.contains), isTrue);
      // A deload in week 7 itself (not moved) is not an AMRAP week.
      expect(isAmrapWeek(day(2027, 1, 12), cal, none), isFalse);
    });
  });

  group('due tasks', () {
    PeriodicState st({
      String? m,
      String? p,
      bool carry = false,
      Map<PeriodicTask, String> snooze = const {},
    }) => PeriodicState(
      phases: phases,
      lastMeasurement: m,
      lastPhoto: p,
      carryDone: carry,
      snoozedUntil: snooze,
    );

    test('nothing recorded yet: measurements and photos are due', () {
      expect(st().dueOn(DateTime(2026, 11, 25)), [
        PeriodicTask.measurements,
        PeriodicTask.photos,
      ]);
    });

    test('measurements every 2 weeks on the Sunday rhythm', () {
      final s = st(m: '2026-12-06', p: '2026-12-06'); // a Sunday
      expect(s.dueOn(DateTime(2026, 12, 19)), isEmpty);
      expect(s.dueOn(DateTime(2026, 12, 20)), [PeriodicTask.measurements]);
      expect(s.dueOn(DateTime(2026, 12, 22)), [PeriodicTask.measurements]);
      // Measured a day late (Monday): due again on the Sunday 13 days on.
      final late = st(m: '2026-12-21', p: '2026-12-06');
      expect(late.dueOn(DateTime(2027, 1, 2)), isEmpty);
      expect(late.dueOn(DateTime(2027, 1, 3)), contains(PeriodicTask.photos));
      expect(
        late.dueOn(DateTime(2027, 1, 3)),
        contains(PeriodicTask.measurements),
      );
    });

    test('photos every 4 weeks', () {
      final s = st(m: '2026-12-27', p: '2026-12-06');
      expect(s.dueOn(DateTime(2026, 12, 27)), isEmpty);
      expect(s.dueOn(DateTime(2027, 1, 3)), [
        PeriodicTask.photos,
        PeriodicTask.amrapWeek, // 3 Jan is the Sunday before week 6
      ]);
    });

    test('carry calibration only in the calibration phase, until done', () {
      final s = st(m: '2026-12-06', p: '2026-12-06');
      expect(s.dueOn(DateTime(2026, 11, 30)), isEmpty);
      expect(s.dueOn(DateTime(2026, 12, 8)), [PeriodicTask.carryCalibration]);
      expect(s.dueOn(DateTime(2026, 12, 15)), isEmpty);
      expect(
        st(
          m: '2026-12-06',
          p: '2026-12-06',
          carry: true,
        ).dueOn(DateTime(2026, 12, 8)),
        isEmpty,
      );
    });

    test('AMRAP note from the Sunday before through the week', () {
      final s = st(m: '2027-01-03', p: '2027-01-03', carry: true);
      expect(s.dueOn(DateTime(2027, 1, 2)), isEmpty);
      expect(s.dueOn(DateTime(2027, 1, 3)), [PeriodicTask.amrapWeek]);
      expect(s.dueOn(DateTime(2027, 1, 7)), [PeriodicTask.amrapWeek]);
    });

    test('Not now hides a task until the next Sunday', () {
      final wed = DateTime(2026, 12, 2);
      final until = PeriodicState.snoozeDate(PeriodicTask.measurements, wed);
      expect(until, '2026-12-06');
      final s = st(
        p: '2026-12-01',
        carry: true,
        snooze: {PeriodicTask.measurements: until},
      );
      expect(s.dueOn(wed), isEmpty);
      expect(s.dueOn(DateTime(2026, 12, 6)), [PeriodicTask.measurements]);
      // On a Sunday: until the next one, a week later.
      expect(
        PeriodicState.snoozeDate(PeriodicTask.photos, DateTime(2026, 12, 6)),
        '2026-12-13',
      );
      // The AMRAP note: until the next Monday.
      expect(
        PeriodicState.snoozeDate(PeriodicTask.amrapWeek, DateTime(2027, 1, 3)),
        '2027-01-04',
      );
    });
  });

  group('Sunday notification', () {
    const settings = Settings();

    test('09:00 on a Sunday with something due, lowest priority', () {
      final p = planReminders(
        settings: settings,
        now: DateTime(2027, 1, 1, 8), // Friday
        today: const DayStatus(),
        periodic: const PeriodicState(
          phases: phases,
          lastMeasurement: '2026-12-20',
          lastPhoto: '2026-12-06',
          carryDone: true,
        ),
      );
      final periodic = p.schedule
          .where((r) => r.kind == ReminderKind.periodic)
          .toList();
      expect(periodic, hasLength(1)); // Fri 1 – Thu 7 Jan: one Sunday
      final first = periodic.first;
      expect(first.at, DateTime(2027, 1, 3, 9));
      expect(
        first.title,
        'Sunday tasks: measurements, progress photos, AMRAP week',
      );
      expect(first.body, startsWith('AMRAP week starts tomorrow'));
      expect(first.payload, 'periodic:2027-01-03');
      for (final d in p.schedule.map((r) => r.date).toSet()) {
        expect(
          p.schedule.where((r) => r.date == d).length,
          lessThanOrEqualTo(maxRemindersPerDay),
        );
      }
    });

    test('none on other days or when nothing is due', () {
      final p = planReminders(
        settings: settings,
        now: DateTime(2026, 12, 7, 8),
        today: const DayStatus(),
        periodic: const PeriodicState(
          phases: phases,
          lastMeasurement: '2026-12-06',
          lastPhoto: '2026-12-06',
          carryDone: true,
        ),
      );
      expect(p.schedule.where((r) => r.kind == ReminderKind.periodic), isEmpty);
    });
  });

  group('with the database', () {
    late AppDatabase db;
    var now = DateTime(2026, 12, 6, 8);
    setUp(() {
      db = AppDatabase(NativeDatabase.memory());
      now = DateTime(2026, 12, 6, 8);
    });
    tearDown(() => db.close());

    test(
      'loadState reads the last dates, carry test, deloads, snoozes',
      () async {
        final repo = PeriodicRepository(db, clock: () => now);
        final settings = await db.loadSettings();
        var s = await repo.loadState(settings);
        expect(
          (s.lastMeasurement, s.lastPhoto, s.carryDone),
          (null, null, false),
        );

        await repo.saveMeasurement(waist: 80, arm: 33.5);
        await repo.saveMeasurement(
          waist: 79.5,
          arm: 33.5,
        ); // same day: replaced
        await repo.addPhoto(pose: 'front', fileName: 'a.jpg');
        await repo.saveCarryCalibration(
          load1Kg: 20,
          time1S: 60,
          load2Kg: 28,
          time2S: 30,
        );
        await repo.snooze(PeriodicTask.photos);
        s = await repo.loadState(settings);
        expect(s.lastMeasurement, '2026-12-06');
        expect(s.lastPhoto, '2026-12-06');
        expect(s.carryDone, isTrue);
        expect(s.snoozedUntil, {PeriodicTask.photos: '2026-12-13'});
        final rows = await db.select(db.measurements).get();
        expect(rows.single.waistCm, 79.5);
        expect(rows.single.chestCm, isNull, reason: 'missing means null');
        expect(rows.single.phase, 'calibration');
      },
    );

    test('replay: AMRAP sets count as RIR 0; the carry test sets b', () async {
      Future<double> pressE(String type, int rir) async {
        final d = AppDatabase(NativeDatabase.memory());
        final repo = TrainingRepository(d, clock: () => now);
        final settings = await d.loadSettings();
        final s = await repo.startSession(
          day: TrainingDay.push,
          settings: settings,
          isDeload: false,
        );
        for (var i = 1; i <= 3; i++) {
          await repo.logSet(
            session: s,
            exerciseId: 'standing_barbell_press',
            setIndex: i,
            // The type under test on set 1, which gives the session E
            // (spec 01 §5.1); a scheduled AMRAP is the last set.
            setType: i == 1 ? type : 'working',
            loadKg: 40,
            reps: i == 1 ? 12 : 8,
            rir: i == 1 ? rir : 2,
          );
        }
        await repo.finishSession(s.id, rpe: 8);
        final r = await replay(d, settings);
        await d.close();
        return r.results.values.single.exercises.single.e;
      }

      // Predicted RIR 3 on an AMRAP set = a working set at RIR 0.
      expect(await pressE('amrap', 3), await pressE('working', 0));
      expect(await pressE('amrap', 3), isNot(await pressE('working', 3)));

      final settings = await db.loadSettings();
      await PeriodicRepository(
        db,
        clock: () => now,
      ).saveCarryCalibration(load1Kg: 20, time1S: 60, load2Kg: 28, time2S: 30);
      final cals = await carryCalibrations(db);
      expect(cals.single.exerciseId, carryExerciseId);
      expect(cals.single.exponent(), closeTo(2.06, 0.01));
      // The engine gets it: the carry's first session uses this b.
      final repo = TrainingRepository(db, clock: () => now);
      final s = await repo.startSession(
        day: TrainingDay.pull,
        settings: settings,
        isDeload: false,
      );
      for (var i = 1; i <= 3; i++) {
        await repo.logSet(
          session: s,
          exerciseId: carryExerciseId,
          setIndex: i,
          setType: 'working',
          loadKg: 24,
          durationS: 45,
        );
      }
      await repo.finishSession(s.id);
      final r = await replay(db, settings);
      final carry = r.results.values.single.exercises.single;
      expect(carry.carryExponent, closeTo(2.06, 0.01));
    });
  });
}
