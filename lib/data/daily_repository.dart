import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import 'database.dart';
import 'settings.dart';

/// Answers of the morning check-in screen; null = not answered.
class MorningAnswers {
  const MorningAnswers({
    this.energy,
    this.mood,
    this.stress,
    this.sleepQuality,
    this.soreness,
    this.illness,
    this.alcohol,
  });

  final int? energy;
  final int? mood;
  final int? stress;
  final int? sleepQuality;
  final int? soreness;
  final String? illness;
  final int? alcohol;
}

/// Writes and reads of the daily records (spec 02 §4.1–4.3, §5.3).
class DailyRepository {
  DailyRepository(this.db, {DateTime Function()? clock})
    : _now = clock ?? DateTime.now;

  final AppDatabase db;
  final DateTime Function() _now;
  static const _uuid = Uuid();

  DateTime now() => _now();

  Future<String> _phase(DateTime t) async =>
      (await db.loadSettings()).phases.phaseOn(t);

  // ---- morning check-in --------------------------------------------------------

  /// Saves today's morning check-in. Tapping Done confirms the defaults for
  /// soreness (none), illness (none) and alcohol (0); energy, mood, stress and
  /// sleep have no default and stay null when unanswered (spec 04 §4.2).
  Future<void> saveMorning(MorningAnswers a) async {
    final t = now();
    await db
        .into(db.morningCheckins)
        .insert(
          MorningCheckinsCompanion.insert(
            id: _uuid.v4(),
            date: isoDate(t),
            energy: Value(a.energy),
            mood: Value(a.mood),
            stress: Value(a.stress),
            sleepQuality: Value(a.sleepQuality),
            soreness: Value(a.soreness ?? 0),
            illness: Value(a.illness ?? 'none'),
            alcoholPrevDayUnits: Value(a.alcohol ?? 0),
            checkinTime: t,
            checkinLate: Value(t.hour >= 12),
            phase: await _phase(t),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  // ---- editing check-ins (Insights → day) ---------------------------------------------

  Future<void> _audit(
    String table,
    String rowId,
    String field,
    Object? old,
    Object? value,
    DateTime t,
  ) => db
      .into(db.auditLog)
      .insert(
        AuditLogCompanion.insert(
          tableName_: table,
          rowId: rowId,
          field: field,
          oldValue: Value(old?.toString()),
          newValue: Value(value?.toString()),
          editedAt: t,
        ),
      );

  /// Adds or edits the morning check-in of [date]. A check-in added for a
  /// past day is flagged late. Changes to a day that has ended keep the old
  /// values in the audit log (spec 02 §8).
  Future<void> editMorning(String date, MorningAnswers a) async {
    final t = now();
    final before = await (db.select(
      db.morningCheckins,
    )..where((m) => m.date.equals(date))).getSingleOrNull();
    if (before == null) {
      await db
          .into(db.morningCheckins)
          .insert(
            MorningCheckinsCompanion.insert(
              id: _uuid.v4(),
              date: date,
              energy: Value(a.energy),
              mood: Value(a.mood),
              stress: Value(a.stress),
              sleepQuality: Value(a.sleepQuality),
              soreness: Value(a.soreness ?? 0),
              illness: Value(a.illness ?? 'none'),
              alcoholPrevDayUnits: Value(a.alcohol ?? 0),
              checkinTime: t,
              checkinLate: Value(date != isoDate(t) || t.hour >= 12),
              phase: await _phase(DateTime.parse(date)),
            ),
          );
      return;
    }
    final changed = <String, (Object?, Object?)>{
      'energy': (before.energy, a.energy),
      'mood': (before.mood, a.mood),
      'stress': (before.stress, a.stress),
      'sleep_quality': (before.sleepQuality, a.sleepQuality),
      'soreness': (before.soreness, a.soreness),
      'illness': (before.illness, a.illness),
      'alcohol_prev_day_units': (before.alcoholPrevDayUnits, a.alcohol),
    }..removeWhere((_, v) => v.$1 == v.$2);
    if (changed.isEmpty) return;
    await db.transaction(() async {
      if (date != isoDate(t)) {
        for (final e in changed.entries) {
          await _audit(
            'morning_checkins',
            before.id,
            e.key,
            e.value.$1,
            e.value.$2,
            t,
          );
        }
      }
      await (db.update(
        db.morningCheckins,
      )..where((m) => m.id.equals(before.id))).write(
        MorningCheckinsCompanion(
          energy: Value(a.energy),
          mood: Value(a.mood),
          stress: Value(a.stress),
          sleepQuality: Value(a.sleepQuality),
          soreness: Value(a.soreness),
          illness: Value(a.illness),
          alcoholPrevDayUnits: Value(a.alcohol),
          updatedAt: Value(t),
        ),
      );
    });
  }

  /// Adds or edits the evening check-in of [date]: the protein answer and
  /// which supplements were taken. Audited like [editMorning].
  Future<void> editEvening({
    required String date,
    required String? protein,
    required Set<String> notTaken,
    required Settings settings,
    required int? proteinTarget,
  }) async {
    final t = now();
    final before = await (db.select(
      db.eveningCheckins,
    )..where((e) => e.date.equals(date))).getSingleOrNull();
    if (before == null) {
      await saveEvening(
        date: date,
        protein: protein,
        settings: settings,
        proteinTarget: proteinTarget,
        notTaken: notTaken,
      );
      return;
    }
    final past = date != isoDate(t);
    final intakes = await (db.select(
      db.supplementIntakes,
    )..where((s) => s.eveningCheckinId.equals(before.id))).get();
    await db.transaction(() async {
      if (before.proteinTargetHit != protein) {
        if (past) {
          await _audit(
            'evening_checkins',
            before.id,
            'protein_target_hit',
            before.proteinTargetHit,
            protein,
            t,
          );
        }
        await (db.update(
          db.eveningCheckins,
        )..where((e) => e.id.equals(before.id))).write(
          EveningCheckinsCompanion(
            proteinTargetHit: Value(protein),
            updatedAt: Value(t),
          ),
        );
      }
      for (final s in intakes) {
        final taken = !notTaken.contains(s.supplementId);
        if (taken == s.taken) continue;
        if (past) {
          await _audit('supplement_intakes', s.id, 'taken', s.taken, taken, t);
        }
        await (db.update(
          db.supplementIntakes,
        )..where((x) => x.id.equals(s.id))).write(
          SupplementIntakesCompanion(taken: Value(taken), updatedAt: Value(t)),
        );
      }
    });
  }

  /// The supplement rows of an evening check-in.
  Stream<List<SupplementIntake>> watchIntakes(String date) => (db.select(
    db.supplementIntakes,
  )..where((s) => s.date.equals(date))).watch();

  /// Undo of a check-in just saved (same day, so no audit row is needed).
  Future<void> deleteMorning(String date) =>
      (db.delete(db.morningCheckins)..where((m) => m.date.equals(date))).go();

  Stream<MorningCheckin?> watchMorning(String date) => (db.select(
    db.morningCheckins,
  )..where((m) => m.date.equals(date))).watchSingleOrNull();

  // ---- caffeine and meals --------------------------------------------------------

  Future<String> logCaffeine({
    int cups = 1,
    String type = 'coffee',
    DateTime? at,
  }) async {
    final t = at ?? now();
    final id = _uuid.v4();
    await db
        .into(db.caffeineEvents)
        .insert(
          CaffeineEventsCompanion.insert(
            id: id,
            at: t,
            date: isoDate(t),
            amount: Value(cups),
            type: Value(type),
            phase: await _phase(t),
          ),
        );
    return id;
  }

  Future<void> deleteCaffeine(String id) =>
      (db.delete(db.caffeineEvents)..where((c) => c.id.equals(id))).go();

  Stream<List<CaffeineEvent>> watchCaffeine(String date) =>
      (db.select(db.caffeineEvents)
            ..where((c) => c.date.equals(date))
            ..orderBy([(c) => OrderingTerm.asc(c.at)]))
          .watch();

  Future<String> logMeal(String size, {DateTime? at}) async {
    final t = at ?? now();
    final id = _uuid.v4();
    await db
        .into(db.mealEvents)
        .insert(
          MealEventsCompanion.insert(
            id: id,
            at: t,
            date: isoDate(t),
            size: size,
            phase: await _phase(t),
          ),
        );
    return id;
  }

  /// Changes a coffee entry: its time (e.g. logged later than drunk), type
  /// or cups. The date follows the new time.
  Future<void> editCaffeine(
    String id, {
    required DateTime at,
    required int cups,
    required String type,
  }) async =>
      (db.update(db.caffeineEvents)..where((c) => c.id.equals(id))).write(
        CaffeineEventsCompanion(
          at: Value(at),
          date: Value(isoDate(at)),
          amount: Value(cups),
          type: Value(type),
          phase: Value(await _phase(at)),
          updatedAt: Value(now()),
        ),
      );

  /// Changes a meal entry's time or size. The date follows the new time.
  Future<void> editMeal(
    String id, {
    required DateTime at,
    required String size,
  }) async => (db.update(db.mealEvents)..where((m) => m.id.equals(id))).write(
    MealEventsCompanion(
      at: Value(at),
      date: Value(isoDate(at)),
      size: Value(size),
      phase: Value(await _phase(at)),
      updatedAt: Value(now()),
    ),
  );

  Future<void> deleteMeal(String id) =>
      (db.delete(db.mealEvents)..where((m) => m.id.equals(id))).go();

  Stream<List<MealEvent>> watchMeals(String date) =>
      (db.select(db.mealEvents)
            ..where((m) => m.date.equals(date))
            ..orderBy([(m) => OrderingTerm.asc(m.at)]))
          .watch();

  /// The latest meal event before [t], within the previous 12 hours.
  Future<MealEvent?> lastMealBefore(DateTime t) =>
      (db.select(db.mealEvents)
            ..where(
              (m) =>
                  m.at.isSmallerOrEqualValue(t) &
                  m.at.isBiggerThanValue(t.subtract(const Duration(hours: 12))),
            )
            ..orderBy([(m) => OrderingTerm.desc(m.at)])
            ..limit(1))
          .getSingleOrNull();

  // ---- evening check-in ------------------------------------------------------------

  /// Saves the evening check-in for [date] with one supplement row per
  /// supplement scheduled that day. Supplements not in [notTaken] are stored
  /// as taken: they are pre-ticked and Done confirms them (spec 04 §4.1).
  /// Returns false when the day already has an evening check-in.
  Future<bool> saveEvening({
    required String date,
    required String? protein,
    required Settings settings,
    required int? proteinTarget,
    Set<String> notTaken = const {},
    String? notes,
    String source = 'app',
  }) async {
    final t = now();
    final day = DateTime.parse(date);
    final phase = settings.phases.phaseOn(day);
    return db.transaction(() async {
      final existing = await (db.select(
        db.eveningCheckins,
      )..where((e) => e.date.equals(date))).getSingleOrNull();
      if (existing != null) return false;
      final id = _uuid.v4();
      await db
          .into(db.eveningCheckins)
          .insert(
            EveningCheckinsCompanion.insert(
              id: id,
              date: date,
              proteinTargetHit: Value(protein),
              proteinTargetG: Value(proteinTarget),
              notes: Value(notes),
              checkinTime: t,
              source: Value(source),
              phase: phase,
            ),
          );
      for (final s in settings.supplements.where((s) => s.scheduledOn(day))) {
        await db
            .into(db.supplementIntakes)
            .insert(
              SupplementIntakesCompanion.insert(
                id: _uuid.v4(),
                eveningCheckinId: id,
                date: date,
                supplementId: s.id,
                name: s.name,
                dose: Value(s.dose),
                unit: Value(s.unit),
                taken: !notTaken.contains(s.id),
                phase: phase,
              ),
            );
      }
      return true;
    });
  }

  Future<void> deleteEvening(String date) =>
      (db.delete(db.eveningCheckins)..where((e) => e.date.equals(date))).go();

  Stream<EveningCheckin?> watchEvening(String date) => (db.select(
    db.eveningCheckins,
  )..where((e) => e.date.equals(date))).watchSingleOrNull();

  // ---- missed sessions --------------------------------------------------------------

  Future<void> recordMissed({
    required String date,
    required String plannedDay,
    String? reason,
    String? note,
  }) async {
    await db
        .into(db.missedSessions)
        .insert(
          MissedSessionsCompanion.insert(
            id: _uuid.v4(),
            date: date,
            plannedDay: plannedDay,
            reason: Value(reason),
            note: Value(note),
            phase: await _phase(DateTime.parse(date)),
          ),
          mode: InsertMode.insertOrReplace,
        );
  }

  Future<void> deleteMissed(String date) =>
      (db.delete(db.missedSessions)..where((m) => m.date.equals(date))).go();

  Stream<List<MissedSession>> watchMissedSince(String date) => (db.select(
    db.missedSessions,
  )..where((m) => m.date.isBiggerOrEqualValue(date))).watch();

  /// Local dates (yyyy-MM-dd) on which a session was started, from [since].
  Stream<Set<String>> watchSessionDatesSince(DateTime since) =>
      (db.select(db.sessions)
            ..where((s) => s.startedAt.isBiggerOrEqualValue(since)))
          .watch()
          .map((l) => {for (final s in l) isoDate(s.startedAt.toLocal())});

  /// The local date the program was seeded (≈ first app start). Missed-session
  /// cards are never shown for days before it.
  Future<String?> firstUseDate() async {
    final q = db.selectOnly(db.exercises)
      ..addColumns([db.exercises.createdAt.min()]);
    final t = await q
        .map((r) => r.read(db.exercises.createdAt.min()))
        .getSingle();
    return t == null ? null : isoDate(t.toLocal());
  }
}

/// The moment a quick log picked as a clock time ([minutes] after midnight)
/// refers to: today, or yesterday when that time is still ahead of [now]
/// (a coffee at 23:30 logged at 00:20). Seconds are dropped.
DateTime pastTime(int minutes, DateTime now) {
  final t = DateTime(now.year, now.month, now.day, minutes ~/ 60, minutes % 60);
  return t.isAfter(now)
      ? DateTime(now.year, now.month, now.day - 1, minutes ~/ 60, minutes % 60)
      : t;
}

/// The start sheet's "Last meal?" bucket for a meal at [meal] (spec 02 §5.1).
String lastMealBucket(DateTime meal, DateTime start) {
  final m = start.difference(meal).inMinutes;
  if (m < 60) return '<1h';
  if (m < 120) return '1-2h';
  if (m < 180) return '2-3h';
  return '3h+';
}
