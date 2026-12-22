import 'package:engine/engine.dart' show TrainingDay;
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/data/settings.dart';
import 'package:gym_app/notifications/planner.dart';

/// Weekly plan and rotation (owner, 24 Nov; decision #45). Calibration
/// starts Tue 1 Dec 2026, so the week-1 plan applies to 7 Dec and the
/// rotation from Tue 8 Dec.
void main() {
  const s = Settings(); // Mon Push, Tue Legs, Wed Upper, Thu Lower, Fri Pull
  DateTime day(int d) => DateTime(2026, 12, d, 12);

  test('the rotation starts a week after the calibration start', () {
    expect(s.rotationStart, '2026-12-08');
    expect(s.rotatesOn(day(7)), isFalse);
    expect(s.rotatesOn(day(8)), isTrue);
    expect(s.rotation, [
      TrainingDay.push,
      TrainingDay.legs,
      TrainingDay.upper,
      TrainingDay.lower,
      TrainingDay.pull,
    ]);
  });

  test('week 1 follows the plan whatever was done before', () {
    // Thu 3 Dec, even if Pull was the last session.
    expect(s.plannedOn(day(3), lastDone: TrainingDay.pull), TrainingDay.lower);
    expect(s.plannedOn(day(5)), isNull); // Saturday
  });

  test('after week 1 a training day gets the next workout in order', () {
    // Mon 7 Dec Push was the last one → Tue 8 Dec Legs.
    expect(s.plannedOn(day(8), lastDone: TrainingDay.push), TrainingDay.legs);
    // Tue 8 Dec was missed: Legs moves to Wed 9 Dec.
    expect(s.plannedOn(day(9), lastDone: TrainingDay.push), TrainingDay.legs);
    // After the last workout the order starts again.
    expect(s.plannedOn(day(10), lastDone: TrainingDay.pull), TrainingDay.push);
    // A retired workout (program v1) as the last one: the order starts again.
    expect(
      s.plannedOn(day(10), lastDone: TrainingDay.chestBack),
      TrainingDay.push,
    );
    expect(s.plannedOn(day(12), lastDone: TrainingDay.push), isNull); // Sat
    expect(s.nextAfter(null), TrainingDay.push);
  });

  test('training weekdays can change after week 1; the order stays', () {
    final t = s.copyWith(
      trainingWeekdays: [
        DateTime.monday,
        DateTime.wednesday,
        DateTime.friday,
        DateTime.saturday,
      ],
    );
    expect(t.trainsOn(day(8)), isFalse); // Tuesday
    expect(t.trainsOn(day(12)), isTrue); // Saturday
    expect(t.trainsOn(day(1)), isTrue); // week 1 still uses the plan
    expect(t.plannedOn(day(12), lastDone: TrainingDay.legs), TrainingDay.upper);
    expect(t.nextTrainingDate(day(8)), DateTime(2026, 12, 9));
    final back = Settings.fromJson(t.toJson());
    expect(back.trainingWeekdays, [1, 3, 5, 6]);
    expect(Settings.fromJson(s.toJson()).trainingWeekdays, isNull);
  });

  group('assignWorkout', () {
    test('two workouts swap days', () {
      final p = assignWorkout(s.schedule, DateTime.monday, TrainingDay.legs);
      expect(p[DateTime.monday], TrainingDay.legs);
      expect(p[DateTime.tuesday], TrainingDay.push);
      expect(p, hasLength(5));
    });

    test('a workout moved to a rest day frees its old day', () {
      final p = assignWorkout(s.schedule, DateTime.saturday, TrainingDay.pull);
      expect(p[DateTime.saturday], TrainingDay.pull);
      expect(p.containsKey(DateTime.friday), isFalse);
      expect(p.values.toSet(), hasLength(5));
      // The order follows the days: Pull is now last.
      expect(Settings(schedule: p).rotation.last, TrainingDay.pull);
    });

    test('the same workout on its own day changes nothing', () {
      expect(
        assignWorkout(s.schedule, DateTime.monday, TrainingDay.push),
        s.schedule,
      );
    });
  });

  test('reminders name the rotated workout and project later days', () {
    // Tue 8 Dec 06:00; the last session was Mon 7 Dec Push.
    final p = planReminders(
      settings: s,
      now: DateTime(2026, 12, 8, 6),
      today: const DayStatus(),
      lastWorkout: TrainingDay.push,
    );
    String? title(String date) => p.schedule
        .where((r) => r.date == date && r.kind == ReminderKind.eveningMissed)
        .firstOrNull
        ?.title;
    expect(title('2026-12-08'), contains('no Legs session'));
    expect(title('2026-12-09'), contains('no Upper session'));
    expect(title('2026-12-12'), isNull); // Saturday
    expect(title('2026-12-14'), contains('no Push session')); // Mon
  });

  test('a missed answer today keeps the workout due tomorrow', () {
    final p = planReminders(
      settings: s,
      now: DateTime(2026, 12, 8, 22),
      today: const DayStatus(missedRecorded: true, eveningDone: true),
      lastWorkout: TrainingDay.push,
    );
    final tomorrow = p.schedule.firstWhere(
      (r) => r.date == '2026-12-09' && r.kind == ReminderKind.eveningMissed,
    );
    expect(tomorrow.title, contains('no Legs session'));
  });

  group('program v2 (#52, #53)', () {
    // The owner's v1 plan: Tue A&S, Wed C&B, Fri Pull, Sat Push, Sun Legs.
    final v1 = Settings(
      phases: const PhaseDates(
        calibrationStart: '2026-12-01',
        analysisStart: '2026-12-15',
      ),
      schedule: const {
        DateTime.tuesday: TrainingDay.armsShoulders,
        DateTime.wednesday: TrainingDay.chestBack,
        DateTime.friday: TrainingDay.pull,
        DateTime.saturday: TrainingDay.push,
        DateTime.sunday: TrainingDay.legs,
      },
      trainingWeekdays: const [2, 3, 5, 6, 7],
    );

    test('the same weekdays get Push → Legs → Upper → Lower → Pull', () {
      final v2 = toProgramV2(v1);
      expect(v2.schedule, {
        DateTime.tuesday: TrainingDay.push,
        DateTime.wednesday: TrainingDay.legs,
        DateTime.friday: TrainingDay.upper,
        DateTime.saturday: TrainingDay.lower,
        DateTime.sunday: TrainingDay.pull,
      });
      expect(v2.rotation, rotationV2);
      expect(v2.trainingWeekdays, [2, 3, 5, 6, 7]);
      expect(v2.phases.calibrationStart, '2026-12-01');
      expect(v2.phases.analysisStart, '2027-01-11');
      expect(v2.phases.phaseOn(DateTime(2026, 12, 21)), 'calibration');
      expect(v2.phases.phaseOn(DateTime(2027, 1, 11)), 'analysis');
      // After Chest & Back (21 Dec) the rotation starts with Push.
      expect(
        v2.plannedOn(DateTime(2026, 12, 22), lastDone: TrainingDay.chestBack),
        TrainingDay.push,
      );
    });

    test('settings already on v2 are returned unchanged', () {
      final v2 = toProgramV2(v1);
      expect(identical(toProgramV2(v2), v2), isTrue);
      expect(
        identical(toProgramV2(const Settings()), const Settings()),
        isTrue,
      );
    });

    test('a plan with other than five days maps the workouts in place', () {
      final v2 = toProgramV2(
        const Settings(
          schedule: {
            DateTime.monday: TrainingDay.chestBack,
            DateTime.thursday: TrainingDay.armsShoulders,
          },
        ),
      );
      expect(v2.schedule, {
        DateTime.monday: TrainingDay.upper,
        DateTime.thursday: TrainingDay.lower,
      });
    });
  });
}
