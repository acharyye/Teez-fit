import 'package:engine/engine.dart' show Day, dayOf, ExerciseResult;

import '../../data/database.dart';
import '../../data/weights.dart';
import '../../health/source.dart';

/// Pure series for the Body charts (spec 04 §4.4). x is an engine [Day].
typedef DayValue = ({Day day, double v});

/// The 7-day mean line (spec 02 §7 `bw_7d`): for every calendar day from the
/// first to the last entry, the mean of the entries in the 7 days ending
/// that day, when there are at least [minEntries]; otherwise null (a gap in
/// the line). BIA values use the same rule (spec 02 §4.4: 7-day averages).
List<({Day day, double? v})> rollingMean(
  Map<Day, double> daily, {
  int window = 7,
  int minEntries = 3,
}) {
  if (daily.isEmpty) return const [];
  final days = daily.keys.toList()..sort();
  final out = <({Day day, double? v})>[];
  for (var d = days.first; d <= days.last; d++) {
    var n = 0;
    var sum = 0.0;
    for (var k = d - window + 1; k <= d; k++) {
      final v = daily[k];
      if (v != null) {
        n++;
        sum += v;
      }
    }
    out.add((day: d, v: n >= minEntries ? sum / n : null));
  }
  return out;
}

Day _day(String isoDate) => dayOf(DateTime.parse(isoDate));

/// One weight per day, as the engine sees it (first scale weigh-in, else the
/// manual entry).
Map<Day, double> weightByDay(Iterable<BodyWeight> rows) => {
  for (final w in dailyWeights(rows).values) _day(w.date): w.kg,
};

/// Body fat % and lean mass per day (spec 02 §4.4). Each value is the day's
/// first Health Connect record, else the Renpho CSV. Renpho writes only
/// weight and body fat to Health Connect (checked 18 Nov), so lean mass
/// without a measured value is derived as weight × (1 − fat %) and its day
/// is listed in [leanDerived] (decision #33).
({Map<Day, double> fat, Map<Day, double> lean, Set<Day> leanDerived})
composition({
  required Iterable<HealthRecord> health,
  required Iterable<RenphoMeasurement> csv,
  required Map<Day, double> weights,
}) {
  Map<Day, double> firstOf(String type) {
    final best = <Day, HealthRecord>{};
    for (final r in health) {
      if (r.type != type) continue;
      final d = _day(r.date);
      final cur = best[d];
      if (cur == null || r.startAt.isBefore(cur.startAt)) best[d] = r;
    }
    return {for (final e in best.entries) e.key: e.value.value};
  }

  final fat = firstOf(HealthType.bodyFat);
  final lean = firstOf(HealthType.leanMass);
  final csvSorted = csv.toList()
    ..sort((a, b) => a.measuredAt.compareTo(b.measuredAt));
  for (final m in csvSorted) {
    final d = _day(m.date);
    if (m.bodyFatPct != null) fat.putIfAbsent(d, () => m.bodyFatPct!);
    if (m.fatFreeMassKg != null) lean.putIfAbsent(d, () => m.fatFreeMassKg!);
  }
  final derived = <Day>{};
  for (final e in fat.entries) {
    final w = weights[e.key];
    if (lean.containsKey(e.key) || w == null) continue;
    lean[e.key] = w * (1 - e.value / 100);
    derived.add(e.key);
  }
  return (fat: fat, lean: lean, leanDerived: derived);
}

/// Session e1RM E (dots) and its trend Ê (line) of one exercise, from the
/// engine replay, in session order.
List<({Day day, double e, double eHat})> e1rmSeries(
  Iterable<Iterable<ExerciseResult>> sessions,
  String exerciseId,
) => [
  for (final s in sessions)
    for (final r in s)
      if (r.exerciseId == exerciseId) (day: r.day, e: r.e, eHat: r.eHat),
]..sort((a, b) => a.day.compareTo(b.day));

/// Chart ranges (spec 04 §4.4).
enum ChartRange { weeks4, months3, all }

/// First day shown for [range] when today is [today]; null = from the first
/// entry.
Day? rangeStart(ChartRange range, Day today) => switch (range) {
  ChartRange.weeks4 => today - 27,
  ChartRange.months3 => today - 90,
  ChartRange.all => null,
};
