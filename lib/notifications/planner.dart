import 'package:engine/engine.dart' show TrainingDay;

import '../data/periodic.dart';
import '../data/settings.dart';

/// Display names, kept here so the planner has no Flutter imports.
const _dayNames = {
  TrainingDay.push: 'Push',
  TrainingDay.pull: 'Pull',
  TrainingDay.legs: 'Legs',
  TrainingDay.armsShoulders: 'Arms & Shoulders',
  TrainingDay.chestBack: 'Chest & Back',
  TrainingDay.upper: 'Upper',
  TrainingDay.lower: 'Lower',
};

enum ReminderKind {
  morning,
  evening,

  /// Evening check-in and missed session merged (spec 04 §5).
  eveningMissed,
  missed,

  /// Sunday 09:00 when a periodic task is due (spec 04 §5). Added last so
  /// the ids of the other kinds stay the same.
  periodic,

  /// Optional, per weekday, before a planned session (spec 04 §5).
  training,
}

/// What is already done on a day; future days have nothing done.
class DayStatus {
  const DayStatus({
    this.morningDone = false,
    this.eveningDone = false,
    this.sessionStarted = false,
    this.missedRecorded = false,
    this.weighIn,
  });

  final bool morningDone;
  final bool eveningDone;
  final bool sessionStarted;
  final bool missedRecorded;

  /// The first scale weigh-in of the day, if Health Connect has it.
  final DateTime? weighIn;

  bool get trainingResolved => sessionStarted || missedRecorded;
}

class PlannedReminder {
  const PlannedReminder({
    required this.id,
    required this.kind,
    required this.date,
    required this.at,
    required this.title,
    required this.body,
    required this.payload,
  });

  final int id;
  final ReminderKind kind;

  /// The day the reminder is about, yyyy-MM-dd.
  final String date;

  /// Local fire time.
  final DateTime at;
  final String title;
  final String body;

  /// "kind:date[:proteinTarget]"; read back when the notification is tapped.
  final String payload;

  /// Protein Yes / Partly / No buttons in the notification.
  bool get hasProteinActions =>
      kind == ReminderKind.evening || kind == ReminderKind.eveningMissed;

  @override
  String toString() =>
      '$id ${kind.name} ${at.toIso8601String()} $payload ${body.hashCode}';
}

class ReminderPlan {
  const ReminderPlan(this.schedule, this.cancelShown);

  /// Reminders to schedule, in time order.
  final List<PlannedReminder> schedule;

  /// Ids of today's reminders whose task is done, so a notification already
  /// on screen is removed.
  final List<int> cancelShown;

  /// Equal signatures mean nothing needs rescheduling.
  String get signature => '${schedule.join('|')}#${cancelShown.join(',')}';
}

/// At most 3 notifications a day (spec 04 §5).
const maxRemindersPerDay = 3;

/// The morning reminder comes this long after the first weigh-in when that
/// is earlier than the set time (spec 04 §5).
const weighInLead = Duration(minutes: 15);

/// The periodic reminder: Sundays at 09:00 (spec 04 §5).
const periodicAt = 9 * 60;

/// Notification text per periodic task.
const periodicNames = {
  PeriodicTask.measurements: 'measurements',
  PeriodicTask.photos: 'progress photos',
  PeriodicTask.amrapWeek: 'AMRAP week',
  PeriodicTask.carryCalibration: 'carry calibration',
};

/// Health Connect gap that is worth mentioning (spec 02 §8).
const syncIssueAfter = Duration(hours: 24);

/// Stable id per day and kind: yyyyMMdd × 10 + kind (fits in 31 bits).
int reminderId(String date, ReminderKind kind) =>
    int.parse(date.replaceAll('-', '')) * 10 + kind.index + 1;

/// Plans the check-in and missed-session reminders for [days] days from
/// [now] (spec 04 §5). Today's state comes from [today]; later days have
/// nothing done yet. Everything is rescheduled whenever data changes, on app
/// start and on resume, so a week ahead covers days without opening the app.
///
/// Merge rule: on a training day with no session or missed record and no
/// evening check-in, the evening and missed-session reminders become one
/// notification at the evening time. If the evening check-in is already
/// done, the missed-session reminder fires alone at its own time.
///
/// Morning: at the set time, or [weighInLead] after today's first scale
/// weigh-in if that is earlier (spec 04 §5). If the wearable's last record
/// ([wearableLastSeen]) is more than a day old at a morning reminder, the
/// reminder says so instead of sending a separate sync-issue notification.
///
/// Periodic: on Sundays at 09:00 when [periodic] has a task due that day;
/// lowest priority within the daily cap.
///
/// Workout names follow the rotation (decision #45) from [lastWorkout], the
/// workout of the last finished session; later days assume each due workout
/// is done on its day (the plan is rebuilt every day anyway).
ReminderPlan planReminders({
  required Settings settings,
  required DateTime now,
  required DayStatus today,
  TrainingDay? lastWorkout,
  int? proteinTarget,
  DateTime? wearableLastSeen,
  PeriodicState? periodic,
  int days = 7,
}) {
  final r = settings.reminders;
  final todayDate = isoDate(now);
  if (!r.enabled) return const ReminderPlan([], []);
  final out = <PlannedReminder>[];
  var last = lastWorkout;
  for (var i = 0; i < days; i++) {
    final d = DateTime(now.year, now.month, now.day + i);
    final date = isoDate(d);
    final st = i == 0 ? today : const DayStatus();
    final planned = settings.plannedOn(d, lastDone: last);
    // Today's session, if any, is already [lastWorkout]; a missed answer
    // leaves the workout due.
    if (planned != null && !st.trainingResolved) last = planned;
    final missedDue = planned != null && !st.trainingResolved;
    DateTime at(int minutes) =>
        DateTime(d.year, d.month, d.day, minutes ~/ 60, minutes % 60);
    final supps = settings.supplements.any((s) => s.scheduledOn(d));
    final protein = proteinTarget == null
        ? 'Protein target hit today?'
        : 'Protein ≈ $proteinTarget g today?';
    final eveningBody = supps
        ? '$protein Supplements count as taken.'
        : protein;
    final target = proteinTarget == null ? '' : ':$proteinTarget';

    final day = <PlannedReminder>[];
    if (!st.eveningDone) {
      final merged = missedDue;
      final kind = merged ? ReminderKind.eveningMissed : ReminderKind.evening;
      day.add(
        PlannedReminder(
          id: reminderId(date, kind),
          kind: kind,
          date: date,
          at: at(r.evening),
          title: merged
              ? 'Evening check-in · no ${_dayNames[planned]} session logged'
              : 'Evening check-in',
          body: merged
              ? '$eveningBody Tap to add why the workout didn’t happen.'
              : eveningBody,
          payload: '${kind.name}:$date$target',
        ),
      );
    } else if (missedDue) {
      day.add(
        PlannedReminder(
          id: reminderId(date, ReminderKind.missed),
          kind: ReminderKind.missed,
          date: date,
          at: at(r.missed),
          title: 'No ${_dayNames[planned]} session logged today',
          body: 'Tap to add a reason (2 taps).',
          payload: 'missed:$date',
        ),
      );
    }
    if (!st.morningDone) {
      var mAt = at(r.morning);
      final early = st.weighIn?.add(weighInLead);
      if (early != null && early.isBefore(mAt)) mAt = early;
      final gap = wearableLastSeen == null
          ? null
          : mAt.difference(wearableLastSeen);
      day.add(
        PlannedReminder(
          id: reminderId(date, ReminderKind.morning),
          kind: ReminderKind.morning,
          date: date,
          at: mAt,
          title: 'Morning check-in',
          body: gap != null && gap > syncIssueAfter
              ? 'Energy, mood, stress, sleep: about 30 seconds. '
                    'No Fitbit data for ${gap.inHours} h: open the Fitbit app '
                    'to sync.'
              : 'Energy, mood, stress, sleep: about 30 seconds.',
          payload: 'morning:$date',
        ),
      );
    }
    final trainAt = planned == null ? null : r.training[d.weekday];
    if (trainAt != null && !st.trainingResolved) {
      day.add(
        PlannedReminder(
          id: reminderId(date, ReminderKind.training),
          kind: ReminderKind.training,
          date: date,
          at: at(trainAt),
          title: '${_dayNames[planned]} today',
          body: 'Tap to start the session.',
          payload: 'training:$date',
        ),
      );
    }
    final tasks = d.weekday == DateTime.sunday
        ? periodic?.dueOn(d) ?? const <PeriodicTask>[]
        : const <PeriodicTask>[];
    if (tasks.isNotEmpty) {
      final names = [for (final t in tasks) periodicNames[t]!];
      final amrapNext =
          tasks.contains(PeriodicTask.amrapWeek) && !periodic!.amrapWeekOn(d);
      day.add(
        PlannedReminder(
          id: reminderId(date, ReminderKind.periodic),
          kind: ReminderKind.periodic,
          date: date,
          at: at(periodicAt),
          title: 'Sunday tasks: ${names.join(', ')}',
          body: amrapNext
              ? 'AMRAP week starts tomorrow. Tap to see what is due.'
              : 'Tap to see what is due.',
          payload: 'periodic:$date',
        ),
      );
    }
    // The list is already in priority order (evening, missed, morning,
    // training, periodic).
    out.addAll(day.where((x) => x.at.isAfter(now)).take(maxRemindersPerDay));
  }
  out.sort((a, b) => a.at.compareTo(b.at));

  final cancel = <int>[
    if (today.morningDone) reminderId(todayDate, ReminderKind.morning),
    if (today.eveningDone) ...[
      reminderId(todayDate, ReminderKind.evening),
      reminderId(todayDate, ReminderKind.eveningMissed),
    ],
    if (today.trainingResolved) ...[
      reminderId(todayDate, ReminderKind.missed),
      reminderId(todayDate, ReminderKind.training),
    ],
  ];
  return ReminderPlan(out, cancel);
}

/// The kind and date carried in a reminder payload.
({ReminderKind kind, String date, int? proteinTarget})? parsePayload(
  String? payload,
) {
  if (payload == null) return null;
  final p = payload.split(':');
  if (p.length < 2) return null;
  final kind = ReminderKind.values.where((k) => k.name == p[0]).firstOrNull;
  if (kind == null) return null;
  return (
    kind: kind,
    date: p[1],
    proteinTarget: p.length > 2 ? int.tryParse(p[2]) : null,
  );
}
