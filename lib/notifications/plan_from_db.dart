import 'package:drift/drift.dart';
import 'package:engine/engine.dart' show TrainingDay;

import '../data/database.dart';
import '../data/engine_bridge.dart';
import '../data/periodic_repository.dart';
import '../data/settings.dart';
import '../health/health_repository.dart';
import '../health/summary.dart';
import 'planner.dart';

/// The same plan as the app's reminderPlanProvider, read straight from the
/// database, for the background sync job (no Riverpod there).
Future<ReminderPlan> planFromDatabase(AppDatabase db, DateTime now) async {
  final date = isoDate(now);
  final settings = await db.loadSettings();
  final health = HealthRepository(db);
  final morning = await (db.select(
    db.morningCheckins,
  )..where((m) => m.date.equals(date))).getSingleOrNull();
  final evening = await (db.select(
    db.eveningCheckins,
  )..where((m) => m.date.equals(date))).getSingleOrNull();
  final missed = await (db.select(
    db.missedSessions,
  )..where((m) => m.date.equals(date))).getSingleOrNull();
  final dayStart = DateTime(now.year, now.month, now.day);
  final started =
      await (db.select(db.sessions)..where(
            (s) =>
                s.startedAt.isBiggerOrEqualValue(dayStart) &
                s.startedAt.isSmallerThanValue(
                  dayStart.add(const Duration(days: 1)),
                ),
          ))
          .get();
  final r = await replay(db, settings);
  final last =
      await (db.select(db.sessions)
            ..where((s) => s.endedAt.isNotNull())
            ..orderBy([(s) => OrderingTerm.desc(s.startedAt)])
            ..limit(1))
          .getSingleOrNull();
  return planReminders(
    settings: settings,
    now: now,
    lastWorkout: last == null
        ? null
        : TrainingDay.values.byName(last.plannedDay),
    proteinTarget: proteinTargetG(
      settings.proteinFactor,
      r.engine.bodyweightAverage(localDay(now)),
    ),
    wearableLastSeen: wearableLastSeen(await health.seen()),
    periodic: await PeriodicRepository(
      db,
      clock: () => now,
    ).loadState(settings),
    today: DayStatus(
      morningDone: morning != null,
      eveningDone: evening != null,
      sessionStarted: started.isNotEmpty,
      missedRecorded: missed != null,
      weighIn: await health.firstWeighIn(date),
    ),
  );
}
