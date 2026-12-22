import 'dart:math' show max;

import 'package:engine/engine.dart'
    show Day, TrainingDay, dateOf, dayOf, weekStartOf;

import '../../data/database.dart';
import '../../data/settings.dart';
import '../../health/source.dart';
import '../../health/summary.dart';

/// Insights weekly view (spec 04 §4.5, 03 §7 panels that fit a phone).
/// Pure: everything is computed from the rows passed in.

/// RIR at or below this makes a working set a hard set (spec 01 §9.3).
const hardSetMaxRir = 4;

/// Hard sets of these exercises count for another muscle group than their
/// program group (decision #50: the owner does weighted chin-ups for the
/// biceps). Display only: the engine still pools chin-ups with the back
/// (spec 01 §8).
const hardSetGroupOverrides = {'chin_up': 'biceps'};

/// The muscle group a hard set of [e] counts for in Insights.
String hardSetGroup(Exercise e) => hardSetGroupOverrides[e.id] ?? e.muscleGroup;

/// Recovery values are compared with the 28 days before the week
/// (decision #35).
const baselineDays = 28;

enum DayStatus { done, missed, notLogged, upcoming, rest }

class WeekDay {
  const WeekDay({
    required this.day,
    required this.planned,
    required this.status,
    this.sessions = const [],
    this.missedReason,
  });

  final Day day;
  final TrainingDay? planned;
  final DayStatus status;

  /// Training days of the sessions started that day (may differ from the
  /// plan, or be an extra session on a rest day).
  final List<TrainingDay> sessions;
  final String? missedReason;
}

/// A value of the week against its baseline; null = no data.
class Versus {
  const Versus(this.week, this.baseline);
  final double? week;
  final double? baseline;

  double? get diff =>
      week == null || baseline == null ? null : week! - baseline!;
}

/// n of m (adherence).
class Ratio {
  const Ratio(this.n, this.of);
  final int n;
  final int of;
  double? get share => of == 0 ? null : n / of;
}

class SessionReadiness {
  const SessionReadiness(this.day, this.trainingDay, this.rho, this.deload);
  final Day day;
  final TrainingDay trainingDay;

  /// Session readiness ρ (spec 01 §9.1); null for deload and first sessions.
  final double? rho;
  final bool deload;
}

class WeekInsights {
  const WeekInsights({
    required this.monday,
    required this.days,
    required this.workingSets,
    required this.missedSets,
    required this.hardSets,
    required this.readiness,
    required this.sleepMin,
    required this.hrv,
    required this.restingHr,
    required this.mornings,
    required this.evenings,
    required this.supplements,
    required this.proteinYes,
    required this.sessionsDone,
  });

  final Day monday;
  final List<WeekDay> days;

  /// Working sets with a target, and those below it (spec 02 §7).
  final int workingSets;
  final int missedSets;

  /// Hard sets per muscle group, most first.
  final Map<String, int> hardSets;
  final List<SessionReadiness> readiness;
  final Versus sleepMin;
  final Versus hrv;
  final Versus restingHr;

  final Ratio mornings;
  final Ratio evenings;
  final Ratio supplements;

  /// Evening answers "yes" out of the evenings answered.
  final Ratio proteinYes;

  /// Sessions this week out of the planned days so far (today counts once
  /// it has a session).
  final Ratio sessionsDone;

  double? get missedSetRate =>
      workingSets == 0 ? null : missedSets / workingSets;

  int count(DayStatus s) => days.where((d) => d.status == s).length;
}

String _iso(Day d) => isoDate(dateOf(d));

/// The week starting on [monday] (an engine day), as far as [today].
/// Days before [firstUse] (the program seed date) count as not tracked.
WeekInsights weekInsights({
  required Day monday,
  required Day today,
  required Settings settings,
  required String? firstUse,
  required List<Session> sessions,
  required List<SetLog> sets,
  required Map<String, Exercise> exercises,
  required List<MissedSession> missed,
  required List<MorningCheckin> mornings,
  required List<EveningCheckin> evenings,
  required List<SupplementIntake> supplements,
  required List<HealthRecord> health,
  required Map<String, double?> rhoBySession,
}) {
  assert(weekStartOf(monday) == monday);
  final sunday = monday + 6;
  final first = firstUse == null ? today + 1 : dayOf(DateTime.parse(firstUse));
  bool tracked(Day d) => d >= first && d <= today;
  Day dayOfSession(Session s) {
    final l = s.startedAt.toLocal();
    return dayOf(DateTime(l.year, l.month, l.day));
  }

  final weekSessions = [
    for (final s in sessions)
      if (dayOfSession(s) >= monday && dayOfSession(s) <= sunday) s,
  ]..sort((a, b) => a.startedAt.compareTo(b.startedAt));
  final missedBy = {for (final m in missed) m.date: m};

  // The rotation (decision #45) continues from the last finished session
  // before the week; a past day without a session leaves the workout due,
  // today and later days assume it is done.
  TrainingDay? last;
  DateTime? lastAt;
  for (final s in sessions) {
    if (s.endedAt == null || dayOfSession(s) >= monday) continue;
    if (lastAt == null || s.startedAt.isAfter(lastAt)) {
      lastAt = s.startedAt;
      last = TrainingDay.values.byName(s.plannedDay);
    }
  }

  final days = <WeekDay>[];
  final plannedSoFar = <Day>[];
  for (var d = monday; d <= sunday; d++) {
    final planned = settings.plannedOn(dateOf(d), lastDone: last);
    final started = [
      for (final s in weekSessions)
        if (dayOfSession(s) == d) TrainingDay.values.byName(s.plannedDay),
    ];
    if (started.isNotEmpty) {
      last = started.last;
    } else if (planned != null && d >= today) {
      last = planned;
    }
    final m = missedBy[_iso(d)];
    final DayStatus status;
    if (started.isNotEmpty) {
      status = DayStatus.done;
    } else if (m != null) {
      status = DayStatus.missed;
    } else if (planned == null) {
      status = DayStatus.rest;
    } else if (d >= today || d < first) {
      // Today is still open; days before the app was used aren't counted.
      status = d >= today ? DayStatus.upcoming : DayStatus.rest;
    } else {
      status = DayStatus.notLogged;
    }
    if (planned != null && tracked(d)) plannedSoFar.add(d);
    days.add(
      WeekDay(
        day: d,
        planned: planned,
        status: status,
        sessions: started,
        missedReason: m?.reason,
      ),
    );
  }

  // Sets of the week's sessions.
  final ids = {for (final s in weekSessions) s.id};
  final weekSets = [
    for (final x in sets)
      if (ids.contains(x.sessionId)) x,
  ];
  var working = 0, missedSets = 0;
  final hard = <String, Set<String>>{};
  for (final x in weekSets) {
    if (x.setType != 'working' && x.setType != 'amrap') continue;
    if (x.setType == 'working') {
      final reps = x.targetReps != null && x.reps != null
          ? x.reps! < x.targetReps!
          : null;
      final time = x.targetTimeS != null && x.durationS != null
          ? x.durationS! < x.targetTimeS!
          : null;
      final miss = reps ?? time;
      if (miss != null) {
        working++;
        if (miss) missedSets++;
      }
    }
    // An AMRAP set went to failure (its RIR is the prediction).
    final rir = x.setType == 'amrap' ? 0 : x.rir;
    final ex = exercises[x.exerciseId];
    final muscle = ex == null ? null : hardSetGroup(ex);
    if (rir != null && rir <= hardSetMaxRir && muscle != null) {
      // Left and right rows of one unilateral set are one set.
      (hard[muscle] ??= {}).add('${x.sessionId}|${x.exerciseId}|${x.setIndex}');
    }
  }
  final hardSets = Map.fromEntries(
    [for (final e in hard.entries) MapEntry(e.key, e.value.length)]..sort(
      (a, b) => b.value != a.value
          ? b.value.compareTo(a.value)
          : a.key.compareTo(b.key),
    ),
  );

  final readiness = [
    for (final s in weekSessions)
      if (s.endedAt != null)
        SessionReadiness(
          dayOfSession(s),
          TrainingDay.values.byName(s.plannedDay),
          rhoBySession[s.id],
          s.isDeload,
        ),
  ];

  // Recovery: daily values, week mean vs the 28 days before.
  Versus versus(double? Function(String date) daily) {
    double? mean(Day from, Day to) {
      final v = [for (var d = from; d <= to; d++) ?daily(_iso(d))];
      return v.isEmpty ? null : v.reduce((a, b) => a + b) / v.length;
    }

    return Versus(
      mean(monday, sunday < today ? sunday : today),
      mean(monday - baselineDays, monday - 1),
    );
  }

  final sleep = versus((d) => sleepEndingOn(d, health)?.asleepMin.toDouble());
  final hrv = versus((d) => latestOn(HealthType.hrv, d, health)?.value);
  final rhr = versus((d) => latestOn(HealthType.restingHr, d, health)?.value);

  // Adherence (spec 02 §7) over the tracked days of the week.
  final trackedDates = {
    for (var d = monday; d <= sunday; d++)
      if (tracked(d)) _iso(d),
  };
  // Today's evening isn't over yet: count it only when answered.
  final todayIso = _iso(today);
  final eveningsWeek = [
    for (final e in evenings)
      if (trackedDates.contains(e.date)) e,
  ];
  final eveningDays =
      trackedDates.length -
      (trackedDates.contains(todayIso) &&
              !eveningsWeek.any((e) => e.date == todayIso)
          ? 1
          : 0);
  final supps = [
    for (final s in supplements)
      if (trackedDates.contains(s.date)) s,
  ];
  final answered = eveningsWeek.where((e) => e.proteinTargetHit != null);
  // Sessions are counted, not matched to dates: a workout moved to another
  // day of the week still counts.
  final sessionsSoFar = weekSessions
      .where((s) => tracked(dayOfSession(s)))
      .length;
  final plannedDue = plannedSoFar
      .where((d) => d < today || days[d - monday].status == DayStatus.done)
      .length;

  return WeekInsights(
    monday: monday,
    days: days,
    workingSets: working,
    missedSets: missedSets,
    hardSets: hardSets,
    readiness: readiness,
    sleepMin: sleep,
    hrv: hrv,
    restingHr: rhr,
    mornings: Ratio(
      mornings.where((m) => trackedDates.contains(m.date)).length,
      trackedDates.length,
    ),
    evenings: Ratio(eveningsWeek.length, eveningDays),
    supplements: Ratio(supps.where((s) => s.taken).length, supps.length),
    proteinYes: Ratio(
      answered.where((e) => e.proteinTargetHit == 'yes').length,
      answered.length,
    ),
    sessionsDone: Ratio(sessionsSoFar, max(plannedDue, sessionsSoFar)),
  );
}
