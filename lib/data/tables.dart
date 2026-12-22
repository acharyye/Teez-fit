/// Drift tables for the data dictionary (spec 02). M1 covers training,
/// bodyweight, settings, algorithm outputs and the audit log; M3 adds the
/// daily records (check-ins, caffeine and meal events, supplements, missed
/// sessions); M4 adds Health Connect records and the Renpho CSV import.
/// M5 adds the periodic records (tape measurements, progress photos, the
/// carry calibration test).
library;

import 'package:drift/drift.dart';

/// Every table carries created_at, updated_at and phase (spec 02 §9).
mixin Tracked on Table {
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  /// `dry_run`, `calibration` or `analysis` (spec 02 §2).
  TextColumn get phase => text()();
}

/// The program (spec 01 §3), seeded from the engine's default program.
class Exercises extends Table with Tracked {
  TextColumn get id => text()();
  TextColumn get name => text()();

  /// engine TrainingDay name: push, pull, legs, upper, lower (program v2);
  /// armsShoulders and chestBack for exercises that left the program.
  TextColumn get day => text()();
  IntColumn get position => integer()();
  IntColumn get workingSets => integer()();
  IntColumn get warmupSets => integer().withDefault(const Constant(0))();
  IntColumn get dropSets => integer().withDefault(const Constant(0))();

  /// engine ExerciseClass name: reps, unilateral, bodyweight, timed.
  TextColumn get cls => text()();
  RealColumn get incrementKg => real()();
  TextColumn get muscleGroup => text()();
  BoolColumn get isPrimary => boolean()();
  BoolColumn get iso => boolean()();
  RealColumn get startLoad => real().nullable()();

  /// JSON list of reps (seconds for timed) from the last known session.
  TextColumn get startReps => text().nullable()();

  /// False for exercises only used as substitutes.
  BoolColumn get inProgram => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

/// One workout (spec 02 §5.1).
class Sessions extends Table with Tracked {
  TextColumn get id => text()();
  TextColumn get plannedDay => text()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime().nullable()();
  BoolColumn get endedAuto => boolean().withDefault(const Constant(false))();
  TextColumn get gym => text().nullable()();

  /// fasted, <1h, 1-2h, 2-3h, 3h+
  TextColumn get lastMeal => text().nullable()();

  /// snack, meal
  TextColumn get lastMealSize => text().nullable()();
  IntColumn get sessionRpe => integer().nullable()();
  BoolColumn get isDeload => boolean().withDefault(const Constant(false))();
  TextColumn get algorithmVersion => text()();
  TextColumn get mode => text()();
  TextColumn get trigger => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// One set (spec 02 §5.2).
class SetLogs extends Table with Tracked {
  TextColumn get id => text()();
  TextColumn get sessionId =>
      text().references(Sessions, #id, onDelete: KeyAction.cascade)();
  TextColumn get exerciseId => text().references(Exercises, #id)();
  IntColumn get setIndex => integer()();

  /// warmup, working, drop, amrap
  TextColumn get setType => text()();

  /// both, left, right
  TextColumn get side => text().withDefault(const Constant('both'))();

  /// Per dumbbell / per hand / added load (class B, may be negative).
  RealColumn get loadKg => real()();
  RealColumn get bwUsedKg => real().nullable()();
  IntColumn get reps => integer().nullable()();
  IntColumn get rir => integer().nullable()();
  IntColumn get durationS => integer().nullable()();
  DateTimeColumn get completedAt => dateTime()();
  RealColumn get targetLoadKg => real().nullable()();
  IntColumn get targetReps => integer().nullable()();
  IntColumn get targetTimeS => integer().nullable()();
  IntColumn get pain => integer().nullable()();

  /// shoulder, elbow, wrist, lower_back, knee, hip, other
  TextColumn get painLocation => text().nullable()();
  TextColumn get note => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// spec 02 §5.3
class Substitutions extends Table with Tracked {
  TextColumn get id => text()();
  TextColumn get sessionId =>
      text().references(Sessions, #id, onDelete: KeyAction.cascade)();
  TextColumn get plannedExerciseId => text().references(Exercises, #id)();
  TextColumn get usedExerciseId => text().references(Exercises, #id)();

  /// equipment_busy, pain, time, other
  TextColumn get reason => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class SkippedExercises extends Table with Tracked {
  TextColumn get id => text()();
  TextColumn get sessionId =>
      text().references(Sessions, #id, onDelete: KeyAction.cascade)();
  TextColumn get exerciseId => text().references(Exercises, #id)();
  TextColumn get reason => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Morning weight (spec 01 §11, 02 §4.4). Manual rows, plus a copy of each
/// Health Connect weight (id `hc:<health record id>`) and of each Renpho CSV
/// weight that Health Connect didn't have (id `csv:<epoch seconds>`).
class BodyWeights extends Table with Tracked {
  TextColumn get id => text()();

  /// Local date, yyyy-MM-dd.
  TextColumn get date => text()();
  DateTimeColumn get measuredAt => dateTime()();
  RealColumn get kg => real()();

  /// manual, health_connect, renpho_csv
  TextColumn get source => text().withDefault(const Constant('manual'))();

  /// Health Connect data origin (package name), when synced.
  TextColumn get origin => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Engine outputs per exercise and session (spec 02 §5.4), recomputed from
/// raw data after every change; never typed.
class AlgoOutputs extends Table with Tracked {
  TextColumn get sessionId =>
      text().references(Sessions, #id, onDelete: KeyAction.cascade)();
  TextColumn get exerciseId => text().references(Exercises, #id)();
  RealColumn get e => real()();
  RealColumn get eHat => real()();
  RealColumn get slope => real().nullable()();
  RealColumn get rate => real()();
  RealColumn get sessionRate => real()();
  RealColumn get repLoss => real()();
  RealColumn get rho => real().nullable()();
  RealColumn get carryExponent => real().nullable()();

  /// JSON list of event names, e.g. ["increase(2)", "bridgeStart"].
  TextColumn get events => text()();
  TextColumn get nextLoads => text()();
  TextColumn get nextTargets => text()();
  BoolColumn get inBridge => boolean()();
  RealColumn get sessionRho => real().nullable()();

  /// Monday (yyyy-MM-dd) of a deload week this session triggered.
  TextColumn get deloadWeekDecided => text().nullable()();

  @override
  Set<Column> get primaryKey => {sessionId, exerciseId};
}

/// Edits made after the day of the record (spec 02 §8).
class AuditLog extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get tableName_ => text().named('table_name')();
  TextColumn get rowId => text()();
  TextColumn get field => text()();
  TextColumn get oldValue => text().nullable()();
  TextColumn get newValue => text().nullable()();
  DateTimeColumn get editedAt => dateTime()();
}

/// Settings as key → JSON value (exported as settings.json).
class KeyValues extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}

// ---- daily records (spec 02 §4.1–4.3, §5.3), schema version 2 ---------------

/// Morning check-in (spec 02 §4.1). One per local date. Unanswered fields
/// stay null; soreness, illness and alcohol get their defaults only when
/// Done is tapped (spec 04 §4.2).
class MorningCheckins extends Table with Tracked {
  TextColumn get id => text()();

  /// Local date, yyyy-MM-dd.
  TextColumn get date => text().unique()();

  /// low=1, good=2, high=3
  IntColumn get energy => integer().nullable()();

  /// low=1, good=2, high=3
  IntColumn get mood => integer().nullable()();

  /// low=1, medium=2, high=3
  IntColumn get stress => integer().nullable()();

  /// 1 (very poor) – 5 (excellent)
  IntColumn get sleepQuality => integer().nullable()();

  /// 0 none, 1 mild, 2 moderate, 3 severe
  IntColumn get soreness => integer().nullable()();

  /// none, mild, sick
  TextColumn get illness => text().nullable()();

  /// 0, 1, 2, 3, 4 (= 4+); 1 unit ≈ 10 g alcohol
  IntColumn get alcoholPrevDayUnits => integer().nullable()();
  DateTimeColumn get checkinTime => dateTime()();

  /// Done after 12:00 (spec 02 §8).
  BoolColumn get checkinLate => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

/// One caffeine intake (spec 02 §4.2).
class CaffeineEvents extends Table with Tracked {
  TextColumn get id => text()();
  DateTimeColumn get at => dateTime()();

  /// Local date of [at], yyyy-MM-dd.
  TextColumn get date => text()();

  /// Cups (default 1).
  IntColumn get amount => integer().withDefault(const Constant(1))();

  /// coffee, espresso, energy_drink, pre_workout, other
  TextColumn get type => text().withDefault(const Constant('coffee'))();

  @override
  Set<Column> get primaryKey => {id};
}

/// One meal or snack (spec 02 §4.2).
class MealEvents extends Table with Tracked {
  TextColumn get id => text()();
  DateTimeColumn get at => dateTime()();

  /// Local date of [at], yyyy-MM-dd.
  TextColumn get date => text()();

  /// snack, meal
  TextColumn get size => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Evening check-in (spec 02 §4.3). One per local date.
class EveningCheckins extends Table with Tracked {
  TextColumn get id => text()();

  /// The day the answers are about, yyyy-MM-dd.
  TextColumn get date => text().unique()();

  /// yes, partly, no
  TextColumn get proteinTargetHit => text().nullable()();

  /// The target shown when answering (factor × 7-day bodyweight, rounded to
  /// 5 g); null when there was no 7-day average.
  IntColumn get proteinTargetG => integer().nullable()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get checkinTime => dateTime()();

  /// app, notification
  TextColumn get source => text().withDefault(const Constant('app'))();

  @override
  Set<Column> get primaryKey => {id};
}

/// One scheduled supplement on one day (spec 02 §4.3 supplements_taken[]).
/// Name, dose and unit are copied from settings so later edits to the stack
/// don't rewrite history.
class SupplementIntakes extends Table with Tracked {
  TextColumn get id => text()();
  TextColumn get eveningCheckinId =>
      text().references(EveningCheckins, #id, onDelete: KeyAction.cascade)();
  TextColumn get date => text()();
  TextColumn get supplementId => text()();
  TextColumn get name => text()();
  RealColumn get dose => real().nullable()();
  TextColumn get unit => text().nullable()();
  BoolColumn get taken => boolean()();

  @override
  Set<Column> get primaryKey => {id};
}

/// A planned training day without a session (spec 02 §5.3).
class MissedSessions extends Table with Tracked {
  TextColumn get id => text()();

  /// The training day that was missed, yyyy-MM-dd.
  TextColumn get date => text().unique()();

  /// engine TrainingDay name
  TextColumn get plannedDay => text()();

  /// tired, no_time_work, travel, injury_pain, illness, social_event,
  /// low_motivation, gym_closed_crowded, planned_rest, other
  TextColumn get reason => text().nullable()();
  TextColumn get note => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// ---- Health Connect and Renpho (spec 02 §4.4–4.5, §9), schema version 3 ------

/// Raw values read from Health Connect, one row per record, kept forever
/// (spec 02 §1). A heart-rate record gives one row per sample and a sleep
/// session one row per stage; steps are stored as one daily total per data
/// origin. Re-reading a record updates its row instead of adding one.
@TableIndex(name: 'health_records_type_start', columns: {#type, #startAt})
class HealthRecords extends Table with Tracked {
  /// `<record id>|<type>|<start in ms>`; for steps `steps|<origin>|<date>`.
  TextColumn get id => text()();

  /// `health` package type name: WEIGHT, BODY_FAT_PERCENTAGE, LEAN_BODY_MASS,
  /// SLEEP_SESSION, SLEEP_AWAKE/LIGHT/DEEP/REM/…, RESTING_HEART_RATE,
  /// HEART_RATE_VARIABILITY_RMSSD, HEART_RATE, STEPS.
  TextColumn get type => text()();
  DateTimeColumn get startAt => dateTime()();
  DateTimeColumn get endAt => dateTime()();
  RealColumn get value => real()();

  /// KILOGRAM, PERCENT, MINUTE, BEATS_PER_MINUTE, MILLISECOND, COUNT
  TextColumn get unit => text()();

  /// Data origin: the package name of the app that wrote the record, so
  /// Renpho and Fitbit values are never mixed (spec 04 §6).
  TextColumn get origin => text()();

  /// Local date of [startAt], yyyy-MM-dd.
  TextColumn get date => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// One measurement from the Renpho CSV export (spec 02 §4.4, CSV-R). Rows
/// are merged by timestamp: importing the same file twice changes nothing.
class RenphoMeasurements extends Table with Tracked {
  DateTimeColumn get measuredAt => dateTime()();

  /// Local date of [measuredAt], yyyy-MM-dd.
  TextColumn get date => text()();
  RealColumn get weightKg => real().nullable()();
  RealColumn get bmi => real().nullable()();
  RealColumn get bodyFatPct => real().nullable()();
  RealColumn get fatFreeMassKg => real().nullable()();
  RealColumn get subcutaneousFatPct => real().nullable()();
  RealColumn get visceralFat => real().nullable()();
  RealColumn get bodyWaterPct => real().nullable()();
  RealColumn get skeletalMusclePct => real().nullable()();
  RealColumn get muscleMassKg => real().nullable()();
  RealColumn get boneMassKg => real().nullable()();
  RealColumn get proteinPct => real().nullable()();
  RealColumn get bmrKcal => real().nullable()();
  RealColumn get metabolicAge => real().nullable()();

  /// The original row as JSON (header → cell), so columns the importer
  /// doesn't know are kept too.
  TextColumn get raw => text()();

  @override
  Set<Column> get primaryKey => {measuredAt};
}

// ---- periodic records (spec 02 §6), schema version 4 -------------------------

/// Tape measurements, every 2 weeks (spec 02 §6). Unmeasured fields stay
/// null.
class Measurements extends Table with Tracked {
  TextColumn get id => text()();

  /// Local date, yyyy-MM-dd.
  TextColumn get date => text()();
  DateTimeColumn get measuredAt => dateTime()();

  /// Waist at the navel.
  RealColumn get waistCm => real().nullable()();
  RealColumn get chestCm => real().nullable()();

  /// Right upper arm, flexed.
  RealColumn get armCm => real().nullable()();

  /// Right mid-thigh.
  RealColumn get thighCm => real().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// One progress photo (spec 02 §6, optional tier). The image itself lives in
/// app-private storage only and is never exported or backed up (owner,
/// 19 Nov); this row records that it exists.
class ProgressPhotos extends Table with Tracked {
  TextColumn get id => text()();

  /// Local date, yyyy-MM-dd.
  TextColumn get date => text()();
  DateTimeColumn get takenAt => dateTime()();

  /// front, side, back
  TextColumn get pose => text()();

  /// File name inside the app's private photo folder.
  TextColumn get fileName => text()();

  @override
  Set<Column> get primaryKey => {id};
}

/// The carry calibration test (spec 01 §10.3, 02 §6): two loads to grip
/// failure in one session. The exponent b is derived from the latest row,
/// never stored.
class CarryCalibrations extends Table with Tracked {
  TextColumn get id => text()();

  /// Local date, yyyy-MM-dd.
  TextColumn get date => text()();
  DateTimeColumn get testedAt => dateTime()();
  RealColumn get load1Kg => real()();
  IntColumn get time1S => integer()();
  RealColumn get load2Kg => real()();
  IntColumn get time2S => integer()();

  @override
  Set<Column> get primaryKey => {id};
}
