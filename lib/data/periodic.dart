import 'package:engine/engine.dart' show Day, dayOf, weekStartOf;

import 'settings.dart';

/// Periodic tasks (spec 02 §6, 04 §4.1 and §5). Pure: no Flutter, no DB.
enum PeriodicTask {
  /// Tape measurements, every 2 weeks.
  measurements,

  /// Progress photos, monthly (every 4 weeks, on the Sunday rhythm).
  photos,

  /// The AMRAP week, every 6 weeks (or the Sunday before it).
  amrapWeek,

  /// The carry calibration test, once during calibration.
  carryCalibration,
}

/// Days after the last measurement / photo set from which the next one is
/// due on the following Sunday: a Sunday entry is due again 2 (4) weeks
/// later, and a late or early entry moves back onto the Sunday rhythm.
const measurementsAfterDays = 12;
const photosAfterDays = 26;

/// AMRAP every 6 weeks (spec 01 §14: every 4–6 weeks; decision #34).
const amrapEveryWeeks = 6;

/// 1-based Monday week of [day], counting the week that contains
/// [calibrationStart] as week 1; null before that week.
int? experimentWeek(Day day, Day calibrationStart) {
  final w = (weekStartOf(day) - weekStartOf(calibrationStart)) ~/ 7;
  return w < 0 ? null : w + 1;
}

/// The AMRAP week (decision #34): every 6th experiment week (the first is
/// week 6). A deload week never has AMRAP sets; when the scheduled week is
/// a deload, the AMRAP week moves to the week after.
bool isAmrapWeek(
  Day day,
  Day calibrationStart,
  bool Function(Day monday) isDeloadWeek,
) {
  final w = experimentWeek(day, calibrationStart);
  if (w == null) return false;
  final monday = weekStartOf(day);
  if (isDeloadWeek(monday)) return false;
  if (w % amrapEveryWeeks == 0) return true;
  return w % amrapEveryWeeks == 1 && w > 1 && isDeloadWeek(monday - 7);
}

/// The first Sunday on or after [from].
DateTime sundayOnOrAfter(DateTime from) {
  final d = DateTime(from.year, from.month, from.day);
  return DateTime(d.year, d.month, d.day + (DateTime.sunday - d.weekday) % 7);
}

/// What the periodic rules need to know.
class PeriodicState {
  const PeriodicState({
    required this.phases,
    this.lastMeasurement,
    this.lastPhoto,
    this.carryDone = false,
    this.deloadMondays = const {},
    this.snoozedUntil = const {},
  });

  final PhaseDates phases;

  /// Date (yyyy-MM-dd) of the last tape measurement / photo, if any.
  final String? lastMeasurement;
  final String? lastPhoto;
  final bool carryDone;

  /// Mondays (engine days) of deload weeks the algorithm decided.
  final Set<Day> deloadMondays;

  /// "Not now": a task is hidden before this date (yyyy-MM-dd).
  final Map<PeriodicTask, String> snoozedUntil;

  Day get _calStart => dayOf(DateTime.parse(phases.calibrationStart));

  bool amrapWeekOn(DateTime d) =>
      isAmrapWeek(dayOf(d), _calStart, deloadMondays.contains);

  /// The tasks due on the local date [d], in display order.
  List<PeriodicTask> dueOn(DateTime d) {
    final date = isoDate(d);
    bool after(String? last, int days) {
      if (last == null) return true;
      final l = DateTime.parse(last);
      final due = sundayOnOrAfter(DateTime(l.year, l.month, l.day + days));
      return date.compareTo(isoDate(due)) >= 0;
    }

    final tomorrow = DateTime(d.year, d.month, d.day + 1);
    final due = {
      PeriodicTask.measurements: after(lastMeasurement, measurementsAfterDays),
      PeriodicTask.photos: after(lastPhoto, photosAfterDays),
      PeriodicTask.amrapWeek:
          amrapWeekOn(d) ||
          (d.weekday == DateTime.sunday && amrapWeekOn(tomorrow)),
      PeriodicTask.carryCalibration:
          !carryDone && phases.phaseOn(d) == 'calibration',
    };
    return [
      for (final t in PeriodicTask.values)
        if (due[t]! && date.compareTo(snoozedUntil[t] ?? '') >= 0) t,
    ];
  }

  /// "Not now" on [d]: hidden until the next Sunday; the AMRAP note until
  /// the next Monday (it is about one week).
  static String snoozeDate(PeriodicTask t, DateTime d) {
    final next = t == PeriodicTask.amrapWeek
        ? DateTime(d.year, d.month, d.day + 8 - d.weekday)
        : sundayOnOrAfter(DateTime(d.year, d.month, d.day + 1));
    return isoDate(next);
  }
}
