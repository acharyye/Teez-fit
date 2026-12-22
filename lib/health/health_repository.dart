import 'package:drift/drift.dart';

import '../data/database.dart';
import 'renpho_csv.dart' show renphoLastImportKey;
import 'source.dart';
import 'summary.dart';
import 'sync.dart';

/// Reads for the Health Connect and Renpho data.
class HealthRepository {
  HealthRepository(this.db);
  final AppDatabase db;

  /// Per data origin and type: first and last record time and the count.
  Stream<List<OriginSeen>> watchSeen() => _seenQuery().watch().map(_seen);

  Future<List<OriginSeen>> seen() async => _seen(await _seenQuery().get());

  JoinedSelectStatement<HealthRecords, HealthRecord> _seenQuery() {
    final h = db.healthRecords;
    return db.selectOnly(h)
      ..addColumns([
        h.origin,
        h.type,
        h.startAt.min(),
        h.endAt.max(),
        h.id.count(),
      ])
      ..groupBy([h.origin, h.type]);
  }

  List<OriginSeen> _seen(List<TypedResult> rows) {
    final h = db.healthRecords;
    return [
      for (final r in rows)
        OriginSeen(
          r.read(h.origin)!,
          r.read(h.type)!,
          r.read(h.startAt.min())!,
          r.read(h.endAt.max())!,
          r.read(h.id.count())!,
        ),
    ];
  }

  /// Daily records from [date] on (heart-rate samples left out). Sleep is
  /// matched by its end date, so the night before [date] is included.
  Stream<List<HealthRecord>> watchSince(String date) {
    final from = DateTime.parse(date).subtract(const Duration(days: 1));
    return (db.select(db.healthRecords)..where(
          (r) =>
              r.startAt.isBiggerOrEqualValue(from) &
              r.type.equals(HealthType.heartRate).not(),
        ))
        .watch();
  }

  /// The first scale weigh-in on [date] (Health Connect or CSV).
  Future<DateTime?> firstWeighIn(String date) async =>
      (await _firstWeighInQuery(date).getSingleOrNull())?.measuredAt;

  Stream<DateTime?> watchFirstWeighIn(String date) =>
      _firstWeighInQuery(date).watchSingleOrNull().map((w) => w?.measuredAt);

  SimpleSelectStatement<BodyWeights, BodyWeight> _firstWeighInQuery(
    String date,
  ) => db.select(db.bodyWeights)
    ..where((b) => b.date.equals(date) & b.source.equals('manual').not())
    ..orderBy([(b) => OrderingTerm.asc(b.measuredAt)])
    ..limit(1);

  Stream<SyncResult?> watchLastSync() =>
      _key(HealthSync.lastKey)
          .watchSingleOrNull()
          .map((k) => SyncResult.fromJson(k?.value));

  Stream<DateTime?> watchLastRenphoImport() =>
      _key(renphoLastImportKey)
          .watchSingleOrNull()
          .map((k) => k == null ? null : DateTime.parse(k.value));

  SimpleSelectStatement<KeyValues, KeyValue> _key(String key) =>
      db.select(db.keyValues)..where((k) => k.key.equals(key));
}
