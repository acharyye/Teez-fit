import 'database.dart';

/// One weight per local date for the engine and the protein target
/// (spec 01 §11, 02 §4.4: Renpho through Health Connect, manual entry as
/// the fallback). On a day with a scale weight (Health Connect or the
/// Renpho CSV) the earliest one is used: the protocol is to weigh on
/// waking. Otherwise the manual entry of that day is used.
Map<String, BodyWeight> dailyWeights(Iterable<BodyWeight> rows) {
  final out = <String, BodyWeight>{};
  for (final w in rows) {
    final cur = out[w.date];
    if (cur == null || _better(w, cur)) out[w.date] = w;
  }
  return out;
}

bool _better(BodyWeight a, BodyWeight b) {
  final aScale = a.source != 'manual', bScale = b.source != 'manual';
  if (aScale != bScale) return aScale;
  // Scale: the first weigh-in of the day. Manual: the latest entry.
  return aScale
      ? a.measuredAt.isBefore(b.measuredAt)
      : a.measuredAt.isAfter(b.measuredAt);
}
