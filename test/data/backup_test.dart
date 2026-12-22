import 'package:archive/archive.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/app/app.dart';
import 'package:gym_app/app/providers.dart';
import 'package:gym_app/data/backup.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/data/periodic_repository.dart';

import '../features/health_flow_test.dart' show FakePlatform;
import '../features/today_flow_test.dart' show FakeReminders, phone;

void main() {
  late AppDatabase db;
  late FakePlatform platform;
  late DateTime now;
  const folder = (uri: 'content://tree/primary%3ABackups', name: 'Backups');

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    platform = FakePlatform();
    now = DateTime(2026, 12, 6, 9);
  });

  group('repository', () {
    tearDown(() => db.close());
    BackupRepository repo() => BackupRepository(db, platform, clock: () => now);

    test('no folder: nothing is written', () async {
      expect(await repo().backUp(force: true), isNull);
      expect(platform.written, isEmpty);
    });

    test('choosing a folder backs up at once, then every 7 days', () async {
      platform.folder = folder;
      await PeriodicRepository(
        db,
        clock: () => now,
      ).addPhoto(pose: 'front', fileName: 'p.jpg');
      expect(await repo().chooseFolder(), isTrue);
      expect(platform.written.keys, ['gym_backup_2026-12-06_0900.zip']);
      final zip = ZipDecoder().decodeBytes(platform.written.values.single);
      final names = zip.files.map((f) => f.name).toSet();
      expect(
        names,
        containsAll(['sessions.csv', 'measurements.csv', 'settings.json']),
      );
      expect(
        names.where((n) => n.endsWith('.jpg')),
        isEmpty,
        reason: 'photos stay on the phone',
      );

      now = DateTime(2026, 12, 12, 20);
      expect(await repo().backUp(), isNull, reason: '6 days later');
      now = DateTime(2026, 12, 13, 9);
      expect(await repo().backUp(), 'gym_backup_2026-12-13_0900.zip');
      expect(platform.written, hasLength(2), reason: 'old backups are kept');
      final s = await repo().load();
      expect((s.folderName, s.lastAt, s.lastError), ('Backups', now, null));
    });

    test('a lost folder permission is reported and retried', () async {
      platform.folder = folder;
      await repo().chooseFolder();
      platform.writable = false;
      now = DateTime(2026, 12, 14, 9);
      expect(await repo().backUp(), isNull);
      var s = await repo().load();
      expect(s.lastError, contains('choose it again'));
      expect(s.lastAt, DateTime(2026, 12, 6, 9));
      platform.writable = true;
      expect(await repo().backUp(), isNotNull, reason: 'still due');
      s = await repo().load();
      expect(s.lastError, isNull);
    });

    test('cancelled picker changes nothing', () async {
      expect(await repo().chooseFolder(), isFalse);
      expect((await repo().load()).folderUri, isNull);
    });
  });

  group('app', () {
    Future<void> pumpApp(WidgetTester t) async {
      phone(t);
      await t.pumpWidget(
        ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(db),
            clockProvider.overrideWithValue(() => now),
            reminderSchedulerProvider.overrideWithValue(FakeReminders()),
            platformProvider.overrideWithValue(platform),
          ],
          child: const GymApp(),
        ),
      );
      await t.pumpAndSettle();
    }

    /// Async work that schedules no frame (the backup) needs explicit time.
    Future<void> idle(WidgetTester t) async {
      for (var i = 0; i < 10; i++) {
        await t.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> finish(WidgetTester t) async {
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 1));
      await db.close();
    }

    testWidgets('Settings: choose the folder, see the last backup', (t) async {
      platform.folder = folder;
      await pumpApp(t);
      await t.tap(find.byIcon(Icons.settings).first);
      await t.pumpAndSettle();
      final choose = find.byKey(const ValueKey('backupChoose'));
      await t.scrollUntilVisible(
        choose,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await t.pumpAndSettle();
      await t.tap(choose);
      await idle(t);
      expect(find.text('Folder: Backups'), findsOneWidget);
      expect(find.text('Last backup: 2026-12-06 09:00'), findsOneWidget);
      expect(platform.written, hasLength(1));
      await t.tap(find.byKey(const ValueKey('backupNow')));
      await t.pumpAndSettle();
      expect(platform.written, hasLength(1), reason: 'same minute, same name');
      await finish(t);
    });

    testWidgets('the app writes a due backup when it opens', (t) async {
      platform.folder = folder;
      await BackupRepository(db, platform, clock: () => now).chooseFolder();
      platform.written.clear();
      now = DateTime(2026, 12, 13, 9, 30); // 7 days and 30 min later
      await pumpApp(t);
      await idle(t);
      expect(platform.written.keys, ['gym_backup_2026-12-13_0930.zip']);
      await finish(t);
    });
  });
}
