import 'dart:ui' show DartPluginRegistrant;

import 'package:flutter/widgets.dart';
import 'package:workmanager/workmanager.dart';

import '../data/open_database.dart';
import '../notifications/plan_from_db.dart';
import '../notifications/reminders.dart';
import 'health_connect.dart';
import 'sync.dart';

const _syncTask = 'healthSync';

/// Every 3 hours (spec 04 §6). Android decides the exact time.
const backgroundSyncEvery = Duration(hours: 3);

/// Runs in a background isolate started by WorkManager, also when the app
/// is closed: Health Connect sync, then the reminder plan for the week
/// (decision #23).
@pragma('vm:entry-point')
void backgroundDispatcher() {
  Workmanager().executeTask((task, input) async {
    WidgetsFlutterBinding.ensureInitialized();
    DartPluginRegistrant.ensureInitialized();
    final db = openAppDatabase();
    try {
      final result = await HealthSync(
        db,
        HealthConnectSource(),
      ).run(background: true);
      debugPrint('Background sync: ${result?.toJson() ?? 'skipped'}');
      final reminders = LocalReminders.instance;
      await reminders.initBackground();
      await reminders.apply(await planFromDatabase(db, DateTime.now()));
    } catch (e, st) {
      debugPrint('Background task failed: $e\n$st');
    } finally {
      await db.close();
    }
    return true;
  });
}

/// Registers the periodic job; safe to call on every start.
Future<void> registerBackgroundSync() async {
  await Workmanager().initialize(backgroundDispatcher);
  await Workmanager().registerPeriodicTask(
    _syncTask,
    _syncTask,
    frequency: backgroundSyncEvery,
    existingWorkPolicy: ExistingPeriodicWorkPolicy.update,
  );
}
