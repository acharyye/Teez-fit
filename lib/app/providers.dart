import 'package:drift/drift.dart' show TableUpdateQuery;
import 'package:engine/engine.dart' show TrainingDay;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/backup.dart';
import '../data/daily_repository.dart';
import '../data/database.dart';
import '../data/engine_bridge.dart';
import '../data/periodic.dart';
import '../data/periodic_repository.dart';
import '../data/settings.dart';
import '../data/training_repository.dart';
import '../health/health_repository.dart';
import '../health/source.dart';
import '../health/summary.dart';
import '../health/sync.dart';
import '../notifications/planner.dart';
import '../notifications/reminders.dart';
import '../platform/platform.dart';

/// Overridden in main() and in tests.
final databaseProvider = Provider<AppDatabase>(
  (ref) => throw UnimplementedError('databaseProvider must be overridden'),
);

/// Overridable clock for tests.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

final repositoryProvider = Provider<TrainingRepository>(
  (ref) => TrainingRepository(
    ref.watch(databaseProvider),
    clock: ref.watch(clockProvider),
  ),
);

final settingsProvider = StreamProvider<Settings>(
  (ref) => ref.watch(databaseProvider).watchSettings(),
);

/// Ticks whenever data that feeds the engine changes.
final _engineInputsProvider = StreamProvider<int>((ref) {
  final db = ref.watch(databaseProvider);
  var tick = 0;
  return db
      .tableUpdates(
        TableUpdateQuery.onAllTables([
          db.sessions,
          db.setLogs,
          db.bodyWeights,
          db.exercises,
          db.carryCalibrations,
        ]),
      )
      .map((_) => ++tick);
});

/// The engine after replaying every finished session.
final replayProvider = FutureProvider<Replay>((ref) async {
  ref.watch(_engineInputsProvider);
  final settings = await ref.watch(settingsProvider.future);
  return replay(ref.watch(databaseProvider), settings);
});

final exercisesProvider = FutureProvider<List<Exercise>>((ref) {
  ref.watch(_engineInputsProvider);
  return ref.watch(repositoryProvider).exercises();
});

final activeSessionProvider = StreamProvider<Session?>(
  (ref) => ref.watch(repositoryProvider).watchActiveSession(),
);

final sessionSetsProvider = StreamProvider.family<List<SetLog>, String>(
  (ref, id) => ref.watch(repositoryProvider).watchSets(id),
);

final skippedProvider = StreamProvider.family<List<SkippedExercise>, String>(
  (ref, id) => ref.watch(repositoryProvider).watchSkipped(id),
);

/// The logger's card order of a session (empty = program order).
final sessionOrderProvider = StreamProvider.family<List<String>, String>(
  (ref, id) => ref.watch(repositoryProvider).watchOrder(id),
);

final substitutionsProvider = StreamProvider.family<List<Substitution>, String>(
  (ref, id) => ref.watch(repositoryProvider).watchSubstitutions(id),
);

// ---- daily records (M3) ------------------------------------------------------------

final dailyRepositoryProvider = Provider<DailyRepository>(
  (ref) => DailyRepository(
    ref.watch(databaseProvider),
    clock: ref.watch(clockProvider),
  ),
);

/// Emits once a minute so time-based cards (evening from 19:00, missed
/// session after 21:00) appear without user input. Widgets read the actual
/// time from [clockProvider].
final minuteTickProvider = StreamProvider<int>((ref) async* {
  var i = 0;
  yield i;
  yield* Stream.periodic(const Duration(minutes: 1), (_) => ++i);
});

final morningProvider = StreamProvider.family<MorningCheckin?, String>(
  (ref, date) => ref.watch(dailyRepositoryProvider).watchMorning(date),
);

final eveningProvider = StreamProvider.family<EveningCheckin?, String>(
  (ref, date) => ref.watch(dailyRepositoryProvider).watchEvening(date),
);

final caffeineProvider = StreamProvider.family<List<CaffeineEvent>, String>(
  (ref, date) => ref.watch(dailyRepositoryProvider).watchCaffeine(date),
);

final mealsProvider = StreamProvider.family<List<MealEvent>, String>(
  (ref, date) => ref.watch(dailyRepositoryProvider).watchMeals(date),
);

/// Missed-session records from a date on.
final missedSinceProvider = StreamProvider.family<List<MissedSession>, String>(
  (ref, date) => ref.watch(dailyRepositoryProvider).watchMissedSince(date),
);

/// Local dates with a started session, from a date on.
final sessionDatesSinceProvider = StreamProvider.family<Set<String>, String>(
  (ref, date) => ref
      .watch(dailyRepositoryProvider)
      .watchSessionDatesSince(DateTime.parse(date)),
);

/// The last finished session (any day).
final lastFinishedProvider = FutureProvider<Session?>((ref) {
  ref.watch(activeSessionProvider);
  return ref.watch(repositoryProvider).lastFinishedSession();
});

/// The workout of the last finished session started before the date
/// (yyyy-MM-dd): what the rotation continues from on that date (#45).
final lastWorkoutBeforeProvider = FutureProvider.family<TrainingDay?, String>((
  ref,
  date,
) async {
  ref.watch(activeSessionProvider);
  final s = await ref
      .watch(repositoryProvider)
      .lastFinishedSession(before: DateTime.parse(date));
  return s == null ? null : TrainingDay.values.byName(s.plannedDay);
});

final firstUseProvider = FutureProvider<String?>(
  (ref) => ref.watch(dailyRepositoryProvider).firstUseDate(),
);

/// Today's protein target in grams (spec 02 §7), or null without a 7-day
/// bodyweight average.
final proteinTargetProvider = Provider<int?>((ref) {
  ref.watch(minuteTickProvider);
  final settings = ref.watch(settingsProvider).value;
  final r = ref.watch(replayProvider).value;
  if (settings == null || r == null) return null;
  final now = ref.read(clockProvider)();
  return proteinTargetG(
    settings.proteinFactor,
    r.engine.bodyweightAverage(localDay(now)),
  );
});

// ---- reminders ---------------------------------------------------------------------

/// Overridden in main() with the real notifications.
final reminderSchedulerProvider = Provider<ReminderScheduler>(
  (ref) => const NoReminders(),
);

/// The reminder plan for the coming week, recomputed whenever today's
/// records, the settings or the bodyweight average change.
final reminderPlanProvider = Provider<ReminderPlan?>((ref) {
  ref.watch(minuteTickProvider);
  final now = ref.read(clockProvider)();
  final date = isoDate(now);
  final settings = ref.watch(settingsProvider);
  final morning = ref.watch(morningProvider(date));
  final evening = ref.watch(eveningProvider(date));
  final missed = ref.watch(missedSinceProvider(date));
  final sessions = ref.watch(sessionDatesSinceProvider(date));
  final last = ref.watch(lastFinishedProvider);
  // Health data only refines the plan, so it doesn't hold it back.
  final weighIn = ref.watch(firstWeighInProvider(date)).value;
  final seen = ref.watch(healthSeenProvider).value ?? const <OriginSeen>[];
  if (!settings.hasValue ||
      !morning.hasValue ||
      !evening.hasValue ||
      !missed.hasValue ||
      !sessions.hasValue ||
      !last.hasValue) {
    return null;
  }
  final lastSession = last.requireValue;
  return planReminders(
    settings: settings.requireValue,
    now: now,
    lastWorkout: lastSession == null
        ? null
        : TrainingDay.values.byName(lastSession.plannedDay),
    proteinTarget: ref.watch(proteinTargetProvider),
    wearableLastSeen: wearableLastSeen(seen),
    periodic: ref.watch(periodicStateProvider).value,
    today: DayStatus(
      morningDone: morning.requireValue != null,
      eveningDone: evening.requireValue != null,
      sessionStarted: sessions.requireValue.contains(date),
      missedRecorded: missed.requireValue.any((m) => m.date == date),
      weighIn: weighIn,
    ),
  );
});

// ---- Health Connect and Renpho (M4) ------------------------------------------------

/// Overridden in main() with Health Connect.
final healthSourceProvider = Provider<HealthSource>(
  (ref) => const NoHealthSource(),
);

/// The native channel (file picker, open another app). Tests override it.
final platformProvider = Provider<AppPlatform>(
  (ref) => const ChannelPlatform(),
);

final healthRepositoryProvider = Provider<HealthRepository>(
  (ref) => HealthRepository(ref.watch(databaseProvider)),
);

/// Availability and granted permissions; invalidated on resume and after
/// a permission request.
final healthAccessProvider = FutureProvider<HealthAccess>(
  (ref) => ref.watch(healthSourceProvider).access(),
);

final healthSeenProvider = StreamProvider<List<OriginSeen>>(
  (ref) => ref.watch(healthRepositoryProvider).watchSeen(),
);

/// Daily Health Connect rows from a date on (the night before included).
final healthRecordsSinceProvider =
    StreamProvider.family<List<HealthRecord>, String>(
      (ref, date) => ref.watch(healthRepositoryProvider).watchSince(date),
    );

final firstWeighInProvider = StreamProvider.family<DateTime?, String>(
  (ref, date) => ref.watch(healthRepositoryProvider).watchFirstWeighIn(date),
);

final lastSyncProvider = StreamProvider<SyncResult?>(
  (ref) => ref.watch(healthRepositoryProvider).watchLastSync(),
);

final lastRenphoImportProvider = StreamProvider<DateTime?>(
  (ref) => ref.watch(healthRepositoryProvider).watchLastRenphoImport(),
);

final healthSyncRunnerProvider = Provider<HealthSyncRunner>(
  (ref) => HealthSyncRunner(
    HealthSync(
      ref.watch(databaseProvider),
      ref.watch(healthSourceProvider),
      clock: ref.watch(clockProvider),
    ),
  ),
);

/// Sync on app open and resume (spec 04 §6), at most every 10 minutes
/// unless forced; concurrent calls share one run.
class HealthSyncRunner {
  HealthSyncRunner(this.sync);
  final HealthSync sync;

  static const minGap = Duration(minutes: 10);
  DateTime? _last;
  Future<SyncResult?>? _running;

  Future<SyncResult?> run({bool force = false, bool full = false}) {
    final running = _running;
    if (running != null) return running;
    final now = sync.clock();
    if (!force && _last != null && now.difference(_last!) < minGap) {
      return Future.value(null);
    }
    _last = now;
    return _running = sync.run(full: full).whenComplete(() => _running = null);
  }
}

// ---- periodic records (M5) ---------------------------------------------------------

final periodicRepositoryProvider = Provider<PeriodicRepository>(
  (ref) => PeriodicRepository(
    ref.watch(databaseProvider),
    clock: ref.watch(clockProvider),
  ),
);

/// Newest first.
final measurementsProvider = StreamProvider<List<Measurement>>(
  (ref) => ref.watch(periodicRepositoryProvider).watchMeasurements(),
);

/// Newest first.
final photosProvider = StreamProvider<List<ProgressPhoto>>(
  (ref) => ref.watch(periodicRepositoryProvider).watchPhotos(),
);

/// Ticks whenever data behind the periodic tasks changes.
final _periodicInputsProvider = StreamProvider<int>((ref) {
  final db = ref.watch(databaseProvider);
  var tick = 0;
  return db
      .tableUpdates(
        TableUpdateQuery.onAllTables([
          db.measurements,
          db.progressPhotos,
          db.carryCalibrations,
          db.keyValues,
          db.algoOutputs,
        ]),
      )
      .map((_) => ++tick);
});

/// What is needed to know which periodic tasks are due (spec 04 §4.1).
final periodicStateProvider = FutureProvider<PeriodicState>((ref) async {
  ref.watch(_periodicInputsProvider);
  final settings = await ref.watch(settingsProvider.future);
  return ref.read(periodicRepositoryProvider).loadState(settings);
});

/// AMRAP marks chosen in the logger, `session|exercise|set index` →
/// AMRAP or not; unset rows follow the AMRAP week (decision #34).
class AmrapMarks extends Notifier<Map<String, bool>> {
  @override
  Map<String, bool> build() => const {};

  void set(String key, bool on) => state = {...state, key: on};
}

final amrapMarksProvider = NotifierProvider<AmrapMarks, Map<String, bool>>(
  AmrapMarks.new,
);

/// Loads changed on sets not yet logged, keyed `session|exercise|set|side`,
/// kept outside the card like [AmrapMarks] (the session list is lazy).
class LoadDrafts extends Notifier<Map<String, double>> {
  @override
  Map<String, double> build() => const {};

  void setAll(Map<String, double> loads) => state = {...state, ...loads};
}

final loadDraftsProvider = NotifierProvider<LoadDrafts, Map<String, double>>(
  LoadDrafts.new,
);

// ---- weekly backup (M5) ------------------------------------------------------------

final backupRepositoryProvider = Provider<BackupRepository>(
  (ref) => BackupRepository(
    ref.watch(databaseProvider),
    ref.watch(platformProvider),
    clock: ref.watch(clockProvider),
  ),
);

final backupStateProvider = StreamProvider<BackupState>(
  (ref) => ref.watch(backupRepositoryProvider).watch(),
);
