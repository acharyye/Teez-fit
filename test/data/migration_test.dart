import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/data/daily_repository.dart';
import 'package:gym_app/data/database.dart';

import '../generated_migrations/schema.dart';
import '../generated_migrations/schema_v1.dart' as v1;
import '../generated_migrations/schema_v2.dart' as v2;
import '../generated_migrations/schema_v3.dart' as v3;

/// Schema snapshots live in drift_schemas/. After changing lib/data/tables.dart
/// and bumping schemaVersion: dump the new version, then regenerate the
/// helpers (commands in HANDOFF.md).
void main() {
  final clock = DateTime(2026, 12, 1, 7, 40);
  group('migration', () {
    late SchemaVerifier verifier;
    setUpAll(() => verifier = SchemaVerifier(GeneratedHelper()));

    test('v1 → v2 adds the daily tables and keeps training data', () async {
      final schema = await verifier.schemaAt(1);
      final old = v1.DatabaseAtV1(schema.newConnection());
      await old
          .into(old.sessions)
          .insert(
            v1.SessionsCompanion.insert(
              id: 's1',
              plannedDay: 'push',
              startedAt:
                  DateTime(2026, 11, 20, 18).millisecondsSinceEpoch ~/ 1000,
              algorithmVersion: '1.2.1',
              mode: 'normal',
              trigger: 'totalReps',
              phase: 'dry_run',
            ),
          );
      await old.close();

      final migrated = AppDatabase(schema.newConnection());
      await verifier.migrateAndValidate(migrated, 2);
      final s = await migrated.select(migrated.sessions).getSingle();
      expect(s.id, 's1');
      await DailyRepository(migrated, clock: () => clock).logCaffeine();
      expect(
        await migrated.select(migrated.caffeineEvents).get(),
        hasLength(1),
      );
      await migrated.close();
    });

    test('v2 → v3 adds the health tables and keeps daily data', () async {
      final schema = await verifier.schemaAt(2);
      final old = v2.DatabaseAtV2(schema.newConnection());
      await old
          .into(old.bodyWeights)
          .insert(
            v2.BodyWeightsCompanion.insert(
              id: 'w1',
              date: '2026-11-20',
              measuredAt:
                  DateTime(2026, 11, 20, 7).millisecondsSinceEpoch ~/ 1000,
              kg: 63.1,
              phase: 'dry_run',
            ),
          );
      await old.close();

      final migrated = AppDatabase(schema.newConnection());
      await verifier.migrateAndValidate(migrated, 3);
      final w = await migrated.select(migrated.bodyWeights).getSingle();
      expect(w.kg, 63.1);
      expect(w.source, 'manual');
      expect(await migrated.select(migrated.healthRecords).get(), isEmpty);
      await migrated.close();
    });

    test('v1 → v3 in one step', () async {
      final schema = await verifier.schemaAt(1);
      final migrated = AppDatabase(schema.newConnection());
      await verifier.migrateAndValidate(migrated, 3);
      await migrated.close();
    });

    test('v3 → v4 adds the periodic tables and keeps health data', () async {
      final schema = await verifier.schemaAt(3);
      final old = v3.DatabaseAtV3(schema.newConnection());
      await old
          .into(old.healthRecords)
          .insert(
            v3.HealthRecordsCompanion.insert(
              id: 'r1|WEIGHT|0',
              type: 'WEIGHT',
              startAt: DateTime(2026, 11, 20, 7).millisecondsSinceEpoch ~/ 1000,
              endAt: DateTime(2026, 11, 20, 7).millisecondsSinceEpoch ~/ 1000,
              value: 64.5,
              unit: 'KILOGRAM',
              origin: 'com.renpho.health',
              date: '2026-11-20',
              phase: 'dry_run',
            ),
          );
      await old.close();

      final migrated = AppDatabase(schema.newConnection());
      await verifier.migrateAndValidate(migrated, 4);
      final r = await migrated.select(migrated.healthRecords).getSingle();
      expect(r.value, 64.5);
      expect(await migrated.select(migrated.measurements).get(), isEmpty);
      expect(await migrated.select(migrated.progressPhotos).get(), isEmpty);
      await migrated.close();
    });

    test('v1 → v4 in one step', () async {
      final schema = await verifier.schemaAt(1);
      final migrated = AppDatabase(schema.newConnection());
      await verifier.migrateAndValidate(migrated, 4);
      await migrated.close();
    });
  });
}
