import 'dart:convert';

import 'package:drift/drift.dart';

import '../data/database.dart';
import '../data/settings.dart';
import 'source.dart';

/// Result of one sync, stored under [HealthSync.lastKey] for the settings
/// screen.
class SyncResult {
  const SyncResult({required this.at, this.records = 0, this.error});

  final DateTime at;

  /// Rows written (new or updated).
  final int records;
  final String? error;

  bool get ok => error == null;

  Map<String, Object?> toJson() => {
    'at': at.toIso8601String(),
    'records': records,
    'error': ?error,
  };

  static SyncResult? fromJson(String? s) {
    if (s == null) return null;
    final j = jsonDecode(s) as Map<String, Object?>;
    return SyncResult(
      at: DateTime.parse(j['at']! as String),
      records: j['records'] as int? ?? 0,
      error: j['error'] as String?,
    );
  }
}

/// Copies new Health Connect records into [AppDatabase.healthRecords]
/// (spec 04 §6). Runs on app open and every 3 hours in the background.
///
/// Each type is read from its last sync time minus [lookback]: Fitbit
/// uploads records hours (or, if its app hasn't synced, days) after they
/// happen, with their original times, so a window that only moves forward
/// would miss them. A full sync re-reads 30 days. Rows are keyed by record
/// id, so reading a record twice updates it instead of adding a duplicate.
///
/// Nothing before the experiment start (`calibrationStart`) is read: the
/// dry run's data is deleted, and Health Connect still holds it (#49).
class HealthSync {
  HealthSync(this.db, this.source, {DateTime Function()? clock})
    : clock = clock ?? DateTime.now;

  final AppDatabase db;
  final HealthSource source;
  final DateTime Function() clock;

  static const lookback = Duration(days: 7);

  /// Health Connect gives at most 30 days before the permission grant.
  static const firstSync = Duration(days: 30);

  /// Heart rate is kept for workouts plus 30 minutes (spec 02 §4.5).
  static const hrAfterSession = Duration(minutes: 30);

  static const lastKey = 'hc.lastSync';
  static String typeKey(String type) => 'hc.sync.$type';

  /// The permission a type is read under.
  static String permissionOf(String type) =>
      HealthType.sleepStages.contains(type) ? HealthType.sleepSession : type;

  bool _full = false;

  /// Reads everything new ([full]: the last 30 days). In the background it
  /// only runs when Health Connect allows background reads.
  Future<SyncResult?> run({bool background = false, bool full = false}) async {
    _full = full;
    final access = await source.access();
    if (!access.connected) return null;
    if (background && !access.background) return null;
    final now = clock();
    final settings = await db.loadSettings();
    var n = 0;
    String? error;
    Future<void> guarded(String type, Future<int> Function() f) async {
      if (!access.granted.contains(permissionOf(type))) return;
      try {
        n += await f();
        await _setKey(typeKey(type), now.toIso8601String());
      } catch (e) {
        error = '$type: $e';
      }
    }

    _start = DateTime.parse(settings.phases.calibrationStart);
    for (final type in HealthType.windowed) {
      await guarded(type, () async {
        final from = await _from(type, now);
        final points = await source.read(type, from, now);
        return _store(points.where((p) => !p.start.isBefore(_start)), settings);
      });
    }
    await guarded(HealthType.steps, () => _syncSteps(now, settings));
    await guarded(HealthType.heartRate, () => _syncHeartRate(now, settings));

    final result = SyncResult(at: now, records: n, error: error);
    await _setKey(lastKey, jsonEncode(result.toJson()));
    return result;
  }

  /// Local midnight of the experiment start; set at the start of [run].
  late DateTime _start;

  Future<DateTime> _since(String type, DateTime now) async {
    final v = await _getKey(typeKey(type));
    if (v == null || _full) return now.subtract(firstSync).add(lookback);
    return DateTime.parse(v);
  }

  /// Start of the read window: last sync − [lookback], never before the
  /// experiment start.
  Future<DateTime> _from(String type, DateTime now) async {
    final from = (await _since(type, now)).subtract(lookback);
    return from.isBefore(_start) ? _start : from;
  }

  Future<int> _store(Iterable<HealthPoint> points, Settings settings) async {
    if (points.isEmpty) return 0;
    final now = clock();
    await db.batch((b) {
      for (final p in points) {
        final phase = settings.phases.phaseOn(p.start);
        b.insert(
          db.healthRecords,
          HealthRecordsCompanion.insert(
            id: p.key,
            type: p.type,
            startAt: p.start,
            endAt: p.end,
            value: p.value,
            unit: p.unit,
            origin: p.origin,
            date: isoDate(p.start),
            phase: phase,
            updatedAt: Value(now),
          ),
          // Only a changed record is rewritten, so updated_at says when
          // the value last changed (re-reads within the window are no-ops).
          onConflict: DoUpdate<$HealthRecordsTable, HealthRecord>(
            (_) => HealthRecordsCompanion(
              endAt: Value(p.end),
              value: Value(p.value),
              updatedAt: Value(now),
            ),
            where: (old) =>
                old.value.equals(p.value).not() | old.endAt.equals(p.end).not(),
          ),
        );
        // Weights also feed the engine and the protein target.
        if (p.type == HealthType.weight) {
          b.insert(
            db.bodyWeights,
            BodyWeightsCompanion.insert(
              id: 'hc:${p.key}',
              date: isoDate(p.start),
              measuredAt: p.start,
              kg: p.value,
              source: const Value('health_connect'),
              origin: Value(p.origin),
              phase: phase,
              updatedAt: Value(now),
            ),
            onConflict: DoUpdate<$BodyWeightsTable, BodyWeight>(
              (_) => BodyWeightsCompanion(
                kg: Value(p.value),
                updatedAt: Value(now),
              ),
              where: (old) => old.kg.equals(p.value).not(),
            ),
          );
        }
      }
    });
    return points.length;
  }

  /// Steps are stored as one total per day and data origin, from the start
  /// of the day to the end of its last interval (so the row also shows how
  /// fresh the data is). Whole days are re-read, so each total is complete.
  Future<int> _syncSteps(DateTime now, Settings settings) async {
    final since = await _from(HealthType.steps, now);
    final from = DateTime(since.year, since.month, since.day);
    final points = await source.read(HealthType.steps, from, now);
    final totals = <(String, String), double>{};
    final lastEnd = <(String, String), DateTime>{};
    for (final p in points) {
      if (p.start.isBefore(from)) continue;
      final k = (p.origin, isoDate(p.start));
      totals[k] = (totals[k] ?? 0) + p.value;
      final e = lastEnd[k];
      if (e == null || p.end.isAfter(e)) lastEnd[k] = p.end;
    }
    return _store([
      for (final MapEntry(key: k, :value) in totals.entries)
        HealthPoint(
          recordId: 'steps|${k.$1}|${k.$2}',
          type: HealthType.steps,
          start: DateTime.parse(k.$2),
          end: lastEnd[k]!,
          value: value,
          unit: 'COUNT',
          origin: k.$1,
        ),
    ], settings);
  }

  /// Heart rate only for workouts (started since the window) plus 30 min.
  Future<int> _syncHeartRate(DateTime now, Settings settings) async {
    final since = await _from(HealthType.heartRate, now);
    final sessions = await (db.select(
      db.sessions,
    )..where((s) => s.startedAt.isBiggerOrEqualValue(since))).get();
    var n = 0;
    for (final s in sessions) {
      final end = (s.endedAt ?? now).add(hrAfterSession);
      final points = await source.read(
        HealthType.heartRate,
        s.startedAt,
        end.isAfter(now) ? now : end,
      );
      n += await _store(points, settings);
    }
    return n;
  }

  Future<String?> _getKey(String key) async => (await (db.select(
    db.keyValues,
  )..where((k) => k.key.equals(key))).getSingleOrNull())?.value;

  Future<void> _setKey(String key, String value) => db
      .into(db.keyValues)
      .insertOnConflictUpdate(
        KeyValuesCompanion.insert(key: key, value: value),
      );
}
