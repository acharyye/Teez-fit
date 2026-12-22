/// Pure summaries of raw Health Connect rows for display, the data status
/// card and reminders. Nothing here is stored; the analysis recomputes its
/// own values from the exported raw rows (spec 02 §7).
library;

import '../data/database.dart';
import '../data/settings.dart' show isoDate;
import 'source.dart';

/// Fitbit (and its Google Health successor) writes the wearable data.
bool isWearableOrigin(String origin) => origin.toLowerCase().contains('fitbit');

/// The Renpho app writes the scale data. Its package name isn't pinned
/// here; QN is the maker of Renpho's scale module.
bool isScaleOrigin(String origin) {
  final o = origin.toLowerCase();
  return o.contains('renpho') || o.contains('qingniu');
}

/// Rows from the preferred origins, or all rows if none match (before the
/// devices are set up, or with test data on the emulator).
List<HealthRecord> _preferred(
  Iterable<HealthRecord> rows,
  bool Function(String) prefer,
) {
  final all = rows.toList();
  final p = all.where((r) => prefer(r.origin)).toList();
  return p.isEmpty ? all : p;
}

class SleepNight {
  const SleepNight({
    required this.start,
    required this.end,
    required this.asleepMin,
    required this.stages,
    required this.origin,
  });

  final DateTime start;
  final DateTime end;

  /// Session length minus awake stages (the session length without stages).
  final int asleepMin;

  /// Minutes per stage type (SLEEP_DEEP → 84, …).
  final Map<String, int> stages;
  final String origin;

  int get inBedMin => end.difference(start).inMinutes;
}

/// `sleep_prev_night` (spec 02 §7): the longest sleep session that ends on
/// [date], with its stages.
SleepNight? sleepEndingOn(String date, Iterable<HealthRecord> rows) {
  final sessions = _preferred(
    rows.where(
      (r) => r.type == HealthType.sleepSession && isoDate(r.endAt) == date,
    ),
    isWearableOrigin,
  );
  if (sessions.isEmpty) return null;
  sessions.sort(
    (a, b) =>
        b.endAt.difference(b.startAt).compareTo(a.endAt.difference(a.startAt)),
  );
  final s = sessions.first;
  final stages = <String, int>{};
  for (final r in rows) {
    if (!HealthType.sleepStages.contains(r.type) || r.origin != s.origin) {
      continue;
    }
    if (r.startAt.isBefore(s.startAt) || r.endAt.isAfter(s.endAt)) continue;
    stages[r.type] =
        (stages[r.type] ?? 0) + r.endAt.difference(r.startAt).inMinutes;
  }
  final total = s.endAt.difference(s.startAt).inMinutes;
  final awake = [for (final t in HealthType.awakeStages) stages[t] ?? 0]
      .fold(0, (a, b) => a + b);
  return SleepNight(
    start: s.startAt,
    end: s.endAt,
    asleepMin: stages.isEmpty ? total : total - awake,
    stages: stages,
    origin: s.origin,
  );
}

/// The latest value of [type] on [date] (resting HR, HRV, body fat…).
HealthRecord? latestOn(String type, String date, Iterable<HealthRecord> rows) {
  final prefer = type == HealthType.bodyFat || type == HealthType.leanMass
      ? isScaleOrigin
      : isWearableOrigin;
  final m = _preferred(
    rows.where((r) => r.type == type && r.date == date),
    prefer,
  );
  if (m.isEmpty) return null;
  m.sort((a, b) => b.startAt.compareTo(a.startAt));
  return m.first;
}

/// Steps on [date]: the wearable's total, else the largest total of any
/// origin (the phone also counts steps; totals are never added up).
int? stepsOn(String date, Iterable<HealthRecord> rows) {
  final m = rows
      .where((r) => r.type == HealthType.steps && r.date == date)
      .toList();
  if (m.isEmpty) return null;
  final w = m.where((r) => isWearableOrigin(r.origin)).toList();
  final pick = w.isNotEmpty ? w : m;
  return pick.map((r) => r.value).reduce((a, b) => a > b ? a : b).round();
}

/// "7 h 12 min"
String hoursMinutes(int minutes) {
  final h = minutes ~/ 60, m = minutes % 60;
  return h == 0 ? '$m min' : '$h h ${m.toString().padLeft(2, '0')} min';
}

/// The latest time each origin wrote each type (for the data status card
/// and the settings screen).
class OriginSeen {
  const OriginSeen(this.origin, this.type, this.first, this.last, this.count);
  final String origin;
  final String type;
  final DateTime first;
  final DateTime last;
  final int count;
}

/// The latest record time from the wearable, for the reminder text.
DateTime? wearableLastSeen(Iterable<OriginSeen> seen) => seen
    .where((s) => isWearableOrigin(s.origin))
    .map((s) => s.last)
    .fold<DateTime?>(null, (a, b) => a == null || b.isAfter(a) ? b : a);

/// The first scale record, for "Renpho import due".
DateTime? firstScaleRecord(Iterable<OriginSeen> seen) => seen
    .where((s) => isScaleOrigin(s.origin))
    .map((s) => s.first)
    .fold<DateTime?>(null, (a, b) => a == null || b.isBefore(a) ? b : a);

/// Gaps worth a warning (spec 02 §8: Health Connect gap > 24 h; no
/// imputation). Only for a source that has delivered data before, so
/// nothing warns before the Fitbit is bought.
class DataGaps {
  const DataGaps({this.wearableSince, this.scaleSince});

  /// Last wearable record if it is more than [wearableGap] old.
  final DateTime? wearableSince;

  /// Last scale weight if it is more than [scaleGap] old.
  final DateTime? scaleSince;

  bool get any => wearableSince != null || scaleSince != null;

  static const wearableGap = Duration(hours: 24);

  /// The scale is used once a day, so a day's gap is normal: warn after 48 h.
  static const scaleGap = Duration(hours: 48);
}

DataGaps dataGaps(Iterable<OriginSeen> seen, DateTime now) {
  DateTime? latest(bool Function(OriginSeen) f) => seen
      .where(f)
      .map((s) => s.last)
      .fold<DateTime?>(null, (a, b) => a == null || b.isAfter(a) ? b : a);
  final w = latest((s) => isWearableOrigin(s.origin));
  final sc = latest(
    (s) => isScaleOrigin(s.origin) && s.type == HealthType.weight,
  );
  return DataGaps(
    wearableSince: w != null && now.difference(w) > DataGaps.wearableGap
        ? w
        : null,
    scaleSince: sc != null && now.difference(sc) > DataGaps.scaleGap
        ? sc
        : null,
  );
}

/// The Renpho CSV is imported monthly (spec 02 §9).
const renphoImportEvery = Duration(days: 30);

/// Due when the last import is 30+ days old, or when there was none and
/// the scale has written data for 30+ days.
bool renphoImportDue({
  DateTime? lastImport,
  DateTime? firstScaleRecord,
  required DateTime now,
}) {
  if (lastImport != null) {
    return now.difference(lastImport) >= renphoImportEvery;
  }
  return firstScaleRecord != null &&
      now.difference(firstScaleRecord) >= renphoImportEvery;
}
