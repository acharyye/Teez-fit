import 'package:drift/native.dart';
import 'package:flutter/foundation.dart' show Uint8List;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/shared/nav_bar.dart';
import 'package:gym_app/app/app.dart';
import 'package:gym_app/app/providers.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/health/renpho_csv.dart';
import 'package:gym_app/health/source.dart';
import 'package:gym_app/platform/platform.dart';

import '../health/fake_health.dart';
import '../health/renpho_csv_test.dart' show usCsv;
import 'today_flow_test.dart' show FakeReminders, phone;

class FakePlatform implements AppPlatform {
  final opened = <String>[];
  String? file;

  @override
  Future<bool> openApp(String package) async {
    opened.add(package);
    return true;
  }

  @override
  Future<String?> pickTextFile() async => file;

  /// The folder the picker returns (null = cancelled), whether it is still
  /// writable, and the files written into it.
  ({String uri, String name})? folder;
  bool writable = true;
  final written = <String, Uint8List>{};

  @override
  Future<({String uri, String name})?> pickFolder() async => folder;

  @override
  Future<bool> folderWritable(String uri) async => writable;

  @override
  Future<void> writeFile(String folderUri, String name, Uint8List bytes) async {
    written[name] = bytes;
  }
}

/// M4 done-when (spec 04 §8): weight, sleep, HRV, resting HR and steps
/// appear automatically.
void main() {
  late AppDatabase db;
  late FakeHealth hc;
  late FakePlatform platform;
  late DateTime now;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    hc = FakeHealth(points: sample());
    platform = FakePlatform();
    now = t(2, 7, 40); // Wednesday 2 Dec, after the weigh-in
  });

  Future<void> pumpApp(WidgetTester tester) async {
    phone(tester);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          clockProvider.overrideWithValue(() => now),
          reminderSchedulerProvider.overrideWithValue(FakeReminders()),
          healthSourceProvider.overrideWithValue(hc),
          platformProvider.overrideWithValue(platform),
        ],
        child: const GymApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> finishTest(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await db.close();
  }

  Finder key(String k) => find.byKey(ValueKey(k));
  String text(WidgetTester tester, String k) =>
      (tester.widget<Text>(key(k)).data ??
      tester.widget<Text>(key(k)).textSpan!.toPlainText());

  testWidgets('health data appears on Today and Body without any tap', (
    tester,
  ) async {
    await pumpApp(tester);
    // Morning card: the scale weight and Fitbit's sleep time.
    expect(text(tester, 'morningWeight'), '63.2 kg today (scale)');
    expect(
      find.descendant(
        of: key('morningCard'),
        matching: find.text('7 h 15 min'),
      ),
      findsOneWidget,
    );
    // Still one screen above the bottom bar on the A55.
    final navTop = tester.getTopLeft(find.byType(GymNavBar)).dy;
    expect(
      tester.getRect(key('morningDone')).bottom,
      lessThanOrEqualTo(navTop),
    );
    expect(key('dataStatusCard'), findsNothing);

    await tester.tap(find.text('BODY'));
    await tester.pumpAndSettle();
    expect(
      text(tester, 'hs-Sleep'),
      '7 h 15 min asleep, deep 1 h 30 min, REM 1 h 40 min (today)',
    );
    expect(text(tester, 'hs-HRV'), '50 ms (today)');
    expect(text(tester, 'hs-Resting HR'), '57 bpm (today)');
    // Today's 08:00 steps are still in the future at 07:40.
    expect(text(tester, 'hs-Steps'), '3000 (yesterday)');
    expect(text(tester, 'hs-Body fat'), '15.0 % (today)');
    await tester.scrollUntilVisible(find.text('SCALE'), 100);
    expect(find.text('SCALE'), findsOneWidget);
    await finishTest(tester);
  });

  testWidgets('not connected: the status card leads to the permissions', (
    tester,
  ) async {
    hc.granted = {};
    await pumpApp(tester);
    expect(key('statusConnect'), findsOneWidget);
    await tester.ensureVisible(find.text('Connect'));
    await tester.tap(find.text('Connect'));
    await tester.pumpAndSettle();
    expect(text(tester, 'hcStatus'), startsWith('Not connected'));
    // Each type says why it is read.
    expect(find.text('Weight (Renpho)'), findsOneWidget);

    hc.granted = HealthType.permissions.toSet(); // the user allows all
    await tester.tap(key('hcConnect'));
    await tester.pumpAndSettle();
    expect(hc.requests, 1);
    expect(text(tester, 'hcStatus'), startsWith('Connected.'));
    await tester.scrollUntilVisible(key('hcLastSync'), 200);
    expect(text(tester, 'hcLastSync'), contains('records'));
    expect(await db.select(db.healthRecords).get(), isNotEmpty);
    await tester.scrollUntilVisible(find.text(fitbit), 200);
    expect(find.text(fitbit), findsOneWidget, reason: 'sources listed');

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(key('dataStatusCard'), findsNothing);
    await finishTest(tester);
  });

  testWidgets('Fitbit gap and a due Renpho import are shown and fixed', (
    tester,
  ) async {
    now = t(3, 12); // 27.5 h after the last Fitbit data
    await db
        .into(db.keyValues)
        .insert(
          KeyValuesCompanion.insert(
            key: renphoLastImportKey,
            value: t(1, 8).subtract(const Duration(days: 31)).toIso8601String(),
          ),
        );
    platform.file = usCsv;
    await pumpApp(tester);
    expect(key('statusFitbit'), findsOneWidget);
    expect(find.text('No Fitbit data for 27 h.'), findsOneWidget);
    expect(key('statusRenpho'), findsNothing, reason: 'scale gets 48 h');

    await tester.ensureVisible(find.text('Open Fitbit'));
    await tester.tap(find.text('Open Fitbit'));
    await tester.pumpAndSettle();
    expect(platform.opened, [fitbit]);

    await tester.ensureVisible(find.text('Import'));
    await tester.tap(find.text('Import'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Renpho import: 3 new'), findsOneWidget);
    expect(await db.select(db.renphoMeasurements).get(), hasLength(3));
    expect(key('statusImport'), findsNothing);
    await finishTest(tester);
  });
}
